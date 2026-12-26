// What the live integration tests share: the engines where the lab finds them, the
// app on a fresh settings file, the user's way to a tournament, waiting in real
// time, and screenshots of the window.

import 'dart:io';
import 'dart:ui' as ui;

import 'package:akhara_ui/core/settings.dart';
import 'package:akhara_ui/l10n/app_localizations.dart';
import 'package:akhara_ui/main.dart';
import 'package:akhara_ui/model/app_model.dart';
import 'package:akhara_ui/views/live_view.dart';
import 'package:flutter/foundation.dart' show FlutterError;
import 'package:flutter/rendering.dart' show OffsetLayer;
import 'package:flutter/widgets.dart' show Offset, Scrollable;
import 'package:flutter_test/flutter_test.dart';
import 'package:maharajah_shared_ui/views/components/shared/rounded_button.dart';

/// akhara and the engines, where the lab finds them (lab/lib/workspace.dart):
/// MaharajahCXX and the Maharajah monorepo next to Akhara, or AKHARA_BIN,
/// AKHARA_LAB_MAHARAJAH, AKHARA_LAB_FSF.
class Engines {
  Engines(this.repo, this.akhara, this.maharajah, this.fsf);

  final String repo, akhara, maharajah, fsf;

  /// Fairy-Stockfish's variant file: the referee's akhara17, or the lab's
  /// akhara_lab, which may also promote to A, C, M (lab/fsf/akhara_lab.ini).
  String fsfVariants({bool lab = false}) =>
      lab ? '$repo/lab/fsf/akhara_lab.ini' : '$repo/referee/fsf/akhara17.ini';
  String fsfVariant({bool lab = false}) => lab ? 'akhara_lab' : 'akhara17';

  List<String> get missing => [
    for (final path in [akhara, maharajah, fsf, fsfVariants(), fsfVariants(lab: true)])
      if (!File(path).existsSync()) path,
  ];

  EngineEntry maharajahEntry({String name = 'Maharajah'}) =>
      EngineEntry(name: name, command: quoteCommandWord(maharajah));

  EngineEntry fsfEntry({String name = 'Fairy-Stockfish', bool lab = false}) => EngineEntry(
    name: name,
    command: quoteCommandWord(fsf),
    options: {'VariantPath': fsfVariants(lab: lab), 'UCI_Variant': fsfVariant(lab: lab)},
  );

  /// The repository is above the test app (ui/build/macos/...) or the working directory.
  static Engines find() {
    final env = Platform.environment;
    String? repo;
    for (final start in [File(Platform.resolvedExecutable).parent, Directory.current.absolute]) {
      for (var dir = start; dir.parent.path != dir.path; dir = dir.parent) {
        if (Directory('${dir.path}/referee').existsSync() && Directory('${dir.path}/lab').existsSync()) {
          repo = dir.path;
          break;
        }
      }
      if (repo != null) break;
    }
    repo ??= Directory.current.path;
    final projects = Directory(repo).parent.path;
    String pick(String key, String fallback) {
      final v = env[key];
      return v != null && v.isNotEmpty ? v : fallback;
    }

    return Engines(
      repo,
      pick('AKHARA_BIN', '$repo/referee/build/akhara'),
      pick('AKHARA_LAB_MAHARAJAH', '$projects/MaharajahCXX/build/sources/Maharajah'),
      pick('AKHARA_LAB_FSF', '$projects/engines/fairy-stockfish/src/stockfish'),
    );
  }
}

/// The app on a fresh settings file made from [settings]; [openingsFen], when
/// given, is written to an openings file the tournament starts from.
Future<AppModel> openApp(
  WidgetTester tester,
  Engines engines,
  AppSettings Function(String openingsPath) settings, {
  String openingsFen = '',
}) async {
  final missing = engines.missing;
  if (missing.isNotEmpty) fail('missing:\n${missing.join('\n')}');
  final dir = Directory.systemTemp.createTempSync('akhara_live_');
  addTearDown(() => _delete(dir));
  final openings = File('${dir.path}/start.fen');
  if (openingsFen.isNotEmpty) openings.writeAsStringSync('$openingsFen\n');
  final app = AppModel(
    File('${dir.path}/settings.json'),
    settings(openingsFen.isNotEmpty ? openings.path : ''),
  );
  // akhara must be stopped before the next test's app starts
  addTearDown(() => app.stop());
  app.settings.hasSeenOnboarding = true; // the main menu, not the docs
  await tester.pumpWidget(AppProviders(app));
  await tester.pumpAndSettle();
  return app;
}

/// The history may still be writing its last summary when a test ends, and Windows
/// does not delete an open file: try again for a while.
Future<void> _delete(Directory dir) async {
  for (var i = 0; ; ++i) {
    try {
      dir.deleteSync(recursive: true);
      return;
    } on FileSystemException {
      if (i == 50) rethrow;
      await Future<void>.delayed(const Duration(milliseconds: 100));
    }
  }
}

/// Main menu → Tournament → Next → Start, then the live screen.
Future<void> startFromMenu(WidgetTester tester, AppLocalizations l10n) async {
  await tester.tap(find.widgetWithText(RoundedButton, l10n.tournament));
  await tester.pumpAndSettle();
  expect(button(tester, l10n.next).onPressed, isNotNull, reason: 'two engines are selected');
  await tester.tap(find.widgetWithText(RoundedButton, l10n.next));
  await tester.pumpAndSettle();
  expect(button(tester, l10n.startTournament).onPressed, isNotNull, reason: 'the setup is complete');
  await tester.tap(find.widgetWithText(RoundedButton, l10n.startTournament));
  await waitFor(tester, () => find.byType(LiveView).evaluate().isNotEmpty, 'the live screen');
}

/// The live screen's status line: "Running · 3 / 10 games".
Finder statusLine(String status, AppLocalizations l10n, int finished, int total) =>
    find.text('$status · ${l10n.gamesProgress(finished, '$total')}');

/// Scrolls the live screen's panel (the first scrollable: the move list comes later)
/// until the button [label] shows, as a user would.
Future<void> scrollTo(WidgetTester tester, String label) async {
  await tester.scrollUntilVisible(
    find.widgetWithText(RoundedButton, label),
    200,
    scrollable: find.byType(Scrollable).first,
  );
  await tester.pump();
}

RoundedButton button(WidgetTester tester, String label) =>
    tester.widget<RoundedButton>(find.widgetWithText(RoundedButton, label));

/// Pumps frames in real time until [done], failing after [minutes].
Future<void> waitFor(WidgetTester tester, bool Function() done, String what, {int minutes = 2}) async {
  final limit = DateTime.now().add(Duration(minutes: minutes));
  while (!done()) {
    if (DateTime.now().isAfter(limit)) fail('no $what within $minutes min');
    await Future<void>.delayed(const Duration(milliseconds: 50));
    await tester.pump();
  }
}

/// The last screen stays a moment, to be seen.
Future<void> linger(WidgetTester tester, {int seconds = 2}) async {
  await Future<void>.delayed(Duration(seconds: seconds));
  await tester.pump();
}

/// Flutter's errors while the test runs (layout overflows, exceptions in build):
/// the test fails on them at its end, with the first ones.
List<String> collectFlutterErrors() {
  final errors = <String>[];
  final previous = FlutterError.onError;
  FlutterError.onError = (details) {
    errors.add(details.exceptionAsString());
    previous?.call(details);
  };
  addTearDown(() => FlutterError.onError = previous);
  return errors;
}

/// The window as it is now, to ui/build/live_screens/[name].png.
Future<File> screenshot(WidgetTester tester, Engines engines, String name) async {
  await tester.pump();
  final view = tester.binding.renderViews.first;
  final layer = view.debugLayer! as OffsetLayer;
  final image = await layer.toImage(Offset.zero & view.size);
  final png = await image.toByteData(format: ui.ImageByteFormat.png);
  image.dispose();
  final file = File('${engines.repo}/ui/build/live_screens/$name.png');
  file.parent.createSync(recursive: true);
  file.writeAsBytesSync(png!.buffer.asUint8List());
  return file;
}
