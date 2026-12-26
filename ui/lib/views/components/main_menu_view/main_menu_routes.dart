import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:maharajah_shared_ui/views/components/shared/status_overlay.dart';
import 'package:provider/provider.dart';

import '../../../model/app_model.dart';
import '../../about_view.dart';
import '../../engines_view.dart';
import '../../history_view.dart';
import '../../live_view.dart';
import '../../settings_view.dart';
import '../../tournament_view.dart';

/// The main menu's routes, pushed as Maharajah_ui pushes its screens.
class MainMenuRoutes {
  MainMenuRoutes._();

  static void openTournament(BuildContext context) => Navigator.push(
    context,
    CupertinoPageRoute(builder: (context) => const TournamentView()),
  );

  /// "Try it": Akhara Sparring plays itself, its games on the live page.
  static Future<void> tryIt(BuildContext context) async {
    try {
      await context.read<AppModel>().startTrial();
      if (context.mounted) openLive(context);
    } catch (e) {
      if (context.mounted) showStatusOverlay(context, '$e');
    }
  }

  static void openEngines(BuildContext context) => Navigator.push(
    context,
    CupertinoPageRoute(builder: (context) => const EnginesView()),
  );

  static void openLive(BuildContext context) => Navigator.push(
    context,
    CupertinoPageRoute(builder: (context) => const LiveView()),
  );

  static void openHistory(BuildContext context) => Navigator.push(
    context,
    CupertinoPageRoute(builder: (context) => const HistoryView()),
  );

  static void openSettings(BuildContext context) => Navigator.push(
    context,
    CupertinoPageRoute(builder: (context) => const SettingsView()),
  );

  static void openAbout(BuildContext context) => Navigator.push(
    context,
    CupertinoPageRoute(builder: (context) => const AboutView()),
  );
}
