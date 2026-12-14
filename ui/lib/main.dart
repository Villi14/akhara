// Akhara desktop UI: engines, tournament setup, live games over the akhara
// binary (docs/PROTOCOL.md). Dart is only the UI; rules and tournaments run in
// akhara. The app shell is Maharajah_ui's (main.dart: AppProviders + Chess).

import 'dart:io';
import 'dart:math' as math;

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter/services.dart';
import 'package:maharajah_shared_ui/logic/platform_support.dart';
import 'package:maharajah_shared_ui/model/app_constants.dart';
import 'package:maharajah_shared_ui/model/app_themes.dart';
import 'package:maharajah_shared_ui/model/appearance_model.dart';
import 'package:maharajah_shared_ui/shared_ui_host.dart';
import 'package:maharajah_shared_ui/views/components/shared/status_overlay.dart';
import 'package:maharajah_shared_ui/views/components/shared/compact_layout.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';

import 'l10n/app_localizations.dart';
import 'l10n/app_localizations_delegates.dart';
import 'launch.dart';
import 'model/app_model.dart';
import 'views/components/settings_view/board_preview.dart';
import 'views/live_view.dart';
import 'views/main_menu_view.dart';
import 'views/onboarding_view.dart';
import 'views/settings_view.dart';

final GlobalKey<NavigatorState> appNavigatorKey = GlobalKey<NavigatorState>();

/// Font families for glyphs Montserrat and the system font lack (Devanagari,
/// Arabic, CJK...). Null in the app, where the platform falls back on its own;
/// the visual tests have no platform fallback and name the fonts they load.
@visibleForTesting
List<String>? debugFontFamilyFallback;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final environment = Platform.environment;
  final settings =
      launchSettings(environment) ??
      '${(await getApplicationSupportDirectory()).path}/settings.json';
  final app = await AppModel.load(File(settings));
  runApp(AppProviders(app));
  if (launchStart(environment)) {
    WidgetsBinding.instance.addPostFrameCallback((_) => _startTournament(app));
  }
}

/// Starts the tournament and opens its games, as the Start button does.
Future<void> _startTournament(AppModel app) async {
  try {
    await app.start();
    appNavigatorKey.currentState?.push(
      CupertinoPageRoute(builder: (context) => const LiveView()),
    );
  } catch (e) {
    final context = appNavigatorKey.currentState?.overlay?.context;
    if (context != null && context.mounted) showStatusOverlay(context, '$e');
  }
}

class AppProviders extends StatefulWidget {
  const AppProviders(this.appModel, {super.key, this.home});

  final AppModel appModel;

  /// The first screen; null is the docs on the first run, else the main menu
  /// (tests pass another).
  final Widget? home;

  @override
  State<AppProviders> createState() => _AppProvidersState();
}

class _AppProvidersState extends State<AppProviders> {
  @override
  void dispose() {
    widget.appModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<AppModel>.value(value: widget.appModel),
        ChangeNotifierProvider<AppearanceModel>.value(value: widget.appModel),
        Provider<SharedUiHost>.value(value: sharedUiHost),
      ],
      child: Consumer<AppModel>(
        builder: (context, appModel, child) => Akhara(
          home:
              widget.home ??
              (appModel.hasSeenOnboarding
                  ? const MainMenuView()
                  : const OnboardingView()),
          locale: appModel.locale,
          theme: appModel.theme,
        ),
      ),
    );
  }
}

/// Akhara's pages and board preview for the shared widgets (maharajah_shared_ui).
final sharedUiHost = SharedUiHost(
  settingsPage: (context) => const SettingsView(),
  docsPage: (context) => const OnboardingView(),
  boardPreview: (context) => const BoardPreview(),
);

/// The largest text scale a big desktop window gives (1.0 at 1024x768).
const maxDesktopTextScale = 1.2;

/// Maharajah_ui's `Chess` app widget.
class Akhara extends StatelessWidget {
  const Akhara({
    required this.home,
    this.locale,
    this.theme = defaultAppTheme,
    super.key,
  });

  final Widget home;

  /// The language chosen in Settings, or null to follow the system locale.
  final Locale? locale;

  /// The screen theme, which sets the brightness and the default text colour.
  final AppTheme theme;

  @override
  Widget build(BuildContext context) {
    final overlayStyle = theme.isLight
        ? SystemUiOverlayStyle.dark
        : SystemUiOverlayStyle.light;
    return CupertinoApp(
      navigatorKey: appNavigatorKey,
      debugShowCheckedModeBanner: false,
      onGenerateTitle: (context) => 'Akhara',
      localizationsDelegates: appLocalizationsDelegates,
      locale: locale,
      supportedLocales: AppLocalizations.supportedLocales,
      theme: CupertinoThemeData(
        brightness: theme.brightness,
        textTheme: _withFallback(
          CupertinoTextThemeData(
            textStyle: TextStyle(
              color: theme.foregroundStrong,
              fontFamily: 'Montserrat',
              fontSize: AppConstants.appThemeFontSize,
            ),
            pickerTextStyle: TextStyle(
              color: theme.foregroundStrong,
              fontFamily: 'Montserrat',
            ),
          ),
        ),
      ),
      builder: (context, child) {
        // Maharajah_ui's window scale, at most [maxDesktopTextScale]: Akhara's
        // labels are longer, and at a full screen's scale (1.56 on 1920x1200)
        // they no longer fit their buttons
        final scale = isDesktopPlatform()
            ? math.min(
                maxDesktopTextScale,
                math.max(
                  1.0,
                  math.min(
                    MediaQuery.sizeOf(context).width / 1024,
                    MediaQuery.sizeOf(context).height / 768,
                  ),
                ),
              )
            : compactScaleForViewport(context);

        final mediaQuery = MediaQuery.of(context);
        return AnnotatedRegion<SystemUiOverlayStyle>(
          value: overlayStyle,
          child: MediaQuery(
            data: mediaQuery.copyWith(textScaler: TextScaler.linear(scale)),
            child: child ?? const SizedBox.shrink(),
          ),
        );
      },
      home: home,
    );
  }
}

/// [text] with [debugFontFamilyFallback] on every style; [text] itself in the app.
CupertinoTextThemeData _withFallback(CupertinoTextThemeData text) {
  final fallback = debugFontFamilyFallback;
  if (fallback == null) return text;
  TextStyle f(TextStyle s) => s.copyWith(fontFamilyFallback: fallback);
  return CupertinoTextThemeData(
    textStyle: f(text.textStyle),
    actionTextStyle: f(text.actionTextStyle),
    actionSmallTextStyle: f(text.actionSmallTextStyle),
    tabLabelTextStyle: f(text.tabLabelTextStyle),
    navTitleTextStyle: f(text.navTitleTextStyle),
    navLargeTitleTextStyle: f(text.navLargeTitleTextStyle),
    navActionTextStyle: f(text.navActionTextStyle),
    pickerTextStyle: f(text.pickerTextStyle),
    dateTimePickerTextStyle: f(text.dateTimePickerTextStyle),
  );
}
