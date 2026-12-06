// Visual tests: every screen in each of its states, then each state again in every
// app theme, every language, every window size, and the board screens in every board
// theme. Each picture fails the test on a layout error (an overflow, an exception)
// wherever it runs, and on a Mac with the system fonts is compared pixel for pixel with
// its baseline in test/goldens/ (kept on this machine, not committed).
//
//   flutter test test/visual_test.dart                   compare (a missing baseline is written)
//   flutter test test/visual_test.dart --update-goldens  accept what the screens look like now
//   flutter test test/visual_test.dart --name languages  one group
//   flutter test test/visual_test.dart --name lab        the lab's real games
//
// Group "lab" replays every recording of ../lab (real Maharajah and Fairy-Stockfish
// games through akhara: every army, every way a game ends, engine faults, whole
// tournaments) into the live screen: halfway through the first game, after each game,
// at the end. Recorded again with `bash lab/lab run all`.
//
// A failed comparison leaves the picture, the baseline and their difference in
// test/failures/.
//
// Tagged "visual": it takes long (CI runs `flutter test --exclude-tags visual`).
@Tags(['visual'])
library;

import 'dart:io';

import 'package:akhara_ui/core/live_tournament.dart';
import 'package:akhara_ui/core/settings.dart';
import 'package:akhara_ui/l10n/app_localizations.dart';
import 'package:akhara_ui/main.dart';
import 'package:akhara_ui/views/components/chess_view/chess_view_history_controls.dart';
import 'package:akhara_ui/views/engines_view.dart';
import 'package:akhara_ui/views/live_view.dart';
import 'package:akhara_ui/views/main_menu_view.dart';
import 'package:akhara_ui/views/settings_view.dart';
import 'package:akhara_ui/views/tournament_game_view.dart';
import 'package:akhara_ui/views/tournament_view.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:maharajah_shared_ui/model/app_languages.dart';
import 'package:maharajah_shared_ui/model/app_themes.dart';
import 'package:maharajah_shared_ui/model/board_themes.dart';
import 'package:maharajah_shared_ui/views/components/shared/selectable_card.dart';
import 'package:material_ui/material_ui.dart' show Theme, ThemeData;

import 'support/clipped_text.dart';
import 'support/harness.dart';

/// One state of one screen: its settings, its tournament, what is tapped to get there.
class Scenario {
  const Scenario(
    this.name,
    this.home, {
    this.settings = _withEngines,
    this.live,
    this.act,
    this.akhara = true,
    this.board = false,
  });

  final String name;
  final Widget Function() home;
  final AppSettings Function() settings;
  final LiveTournament Function()? live;
  final Future<void> Function(WidgetTester tester, AppLocalizations l10n)? act;

  /// whether the akhara binary is found
  final bool akhara;

  /// whether a board is on the screen (pictured in every board theme)
  final bool board;
}

AppSettings _withEngines() => AppSettings(engines: sampleEngines())..tournament.selected = ['Fairy-Stockfish'];

AppSettings _empty() => AppSettings();

/// Two engines playing, every tournament option set.
AppSettings _fullSetup() => AppSettings(
  engines: sampleEngines(),
  tournament: TournamentSetup(
    format: TournamentFormat.gauntlet,
    rounds: 4,
    tc: '60+0.6',
    timeMarginMs: 50,
    concurrency: 2,
    openingsPath: '/Users/me/openings/akhara_base.epd',
    randomOpenings: true,
    seed: '12345',
    event: 'Akhara Gauntlet',
    pgnPath: '/Users/me/games/gauntlet.pgn',
    drawMoveNumber: 40,
    drawMoveCount: 8,
    drawScore: 10,
    resignMoveCount: 3,
    resignScore: 900,
    maxMoves: 200,
    sprt: true,
    selected: ['Fairy-Stockfish', 'Maharajah'],
  ),
);

Future<void> _tapText(WidgetTester tester, String text) async {
  await tester.tap(find.text(text).first);
  await settle(tester);
}

/// Every list on the screen scrolled to its end.
Future<void> _scrollToEnd(WidgetTester tester, AppLocalizations _) async {
  for (final state in tester.stateList<ScrollableState>(find.byType(Scrollable))) {
    final position = state.position;
    if (position.axis == Axis.vertical) position.jumpTo(position.maxScrollExtent);
  }
  await settle(tester);
}

final scenarios = <Scenario>[
  Scenario('main_menu', () => const MainMenuView()),
  Scenario('main_menu_running', () => const MainMenuView(), live: runningTournament),
  Scenario('settings', () => const SettingsView(), board: true),
  Scenario('settings_no_akhara', () => const SettingsView(), akhara: false),
  Scenario(
    'settings_board_tab',
    () => const SettingsView(),
    board: true,
    act: (t, l10n) => _tapText(t, l10n.boardSection),
  ),
  Scenario('settings_language_dialog', () => const SettingsView(), act: (t, l10n) => _tapText(t, l10n.language)),
  Scenario('settings_reset_dialog', () => const SettingsView(), act: (t, l10n) => _tapText(t, l10n.resetAllSettings)),
  Scenario('engines_empty', () => const EnginesView(), settings: _empty),
  Scenario('engines', () => const EnginesView()),
  Scenario('engines_selected', () => const EnginesView(), act: (t, _) => _tapText(t, 'Fairy-Stockfish (no NNUE)')),
  Scenario(
    'engines_selected_end',
    () => const EnginesView(),
    act: (t, l10n) async {
      await _tapText(t, 'Fairy-Stockfish (no NNUE)');
      await _scrollToEnd(t, l10n);
    },
  ),
  Scenario('engines_no_command', () => const EnginesView(), act: (t, _) => _tapText(t, 'Engine 3')),
  Scenario(
    'engines_remove_dialog',
    () => const EnginesView(),
    act: (t, _) async {
      await t.tap(find.byType(CardActionButton).at(1));
      await settle(t);
    },
  ),
  Scenario('tournament_empty', () => const TournamentView(), settings: _empty),
  Scenario('tournament', () => const TournamentView()),
  Scenario('tournament_full', () => const TournamentView(), settings: _fullSetup),
  Scenario(
    'tournament_engine_settings',
    () => const TournamentView(),
    settings: _fullSetup,
    act: (t, _) async {
      // the first engine plays first: no arrow, the gear comes first
      await t.tap(find.byType(CardActionButton).first);
      await settle(t);
    },
  ),
  Scenario('tournament_game', () => const TournamentGameView()),
  Scenario('tournament_game_end', () => const TournamentGameView(), act: _scrollToEnd),
  Scenario('tournament_game_no_akhara', () => const TournamentGameView(), akhara: false),
  Scenario('tournament_game_full', () => const TournamentGameView(), settings: _fullSetup),
  Scenario('tournament_game_full_end', () => const TournamentGameView(), settings: _fullSetup, act: _scrollToEnd),
  Scenario('live_empty', () => const LiveView()),
  Scenario('live', () => const LiveView(), live: runningTournament, board: true),
  Scenario('live_end', () => const LiveView(), live: runningTournament, act: _scrollToEnd),
  Scenario('live_base', () => const LiveView(), live: runningTournament, board: true, act: (t, _) => _tapText(t, '#2')),
  Scenario(
    'live_browsing',
    () => const LiveView(),
    live: runningTournament,
    act: (t, _) async {
      await t.tap(find.byType(PlaybackTile).at(1));
      await settle(t);
    },
  ),
  Scenario('live_finished', () => const LiveView(), live: finishedTournament, board: true),
  Scenario('live_finished_end', () => const LiveView(), live: finishedTournament, act: _scrollToEnd),
];

/// The states pictured again in every theme, language and size: one or two per screen.
const _main = [
  'main_menu',
  'settings',
  'settings_language_dialog',
  'engines_selected',
  'tournament_full',
  'tournament_engine_settings',
  'tournament_game_full',
  'tournament_game_full_end',
  'live',
  'live_finished',
];

const defaultSize = Size(1024, 768); // Maharajah_ui's window, the smallest
const sizes = {
  '1024x768': defaultSize,
  '1280x720': Size(1280, 720),
  '1440x900': Size(1440, 900),
  '1920x1200': Size(1920, 1200),
  '2560x1080': Size(2560, 1080),
};

var _systemFonts = false;

Future<void> picture(
  WidgetTester tester,
  Scenario scenario,
  String golden, {
  String? theme,
  String? board,
  String language = 'en',
  Size size = defaultSize,
}) async {
  debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
  try {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final settings = scenario.settings()
      ..themeName = theme ?? defaultThemeName
      ..boardTheme = board ?? defaultBoardThemeName
      ..languageCode = language;
    final app = TestModel(settings, scenario.akhara ? '/Applications/Akhara.app/Contents/Resources/akhara' : null);
    app.live = scenario.live?.call();
    debugFontFamilyFallback = fallbackFor(language);
    // Dialogs take Material's default text theme (on macOS the system font): the
    // same theme, with the fallback fonts on its styles too.
    await tester.pumpWidget(
      Theme(
        data: ThemeData(fontFamilyFallback: debugFontFamilyFallback),
        child: AppProviders(app, home: scenario.home()),
      ),
    );
    await settle(tester);
    expect(tester.takeException(), isNull, reason: 'before acting');
    final act = scenario.act;
    if (act != null) {
      final screen = find.byType(scenario.home().runtimeType);
      await act(tester, AppLocalizations.of(tester.element(screen))!);
    }
    expect(tester.takeException(), isNull);
    expectNoClippedText(tester);
    if (_systemFonts) {
      await expectLater(find.byType(Akhara), matchesGoldenFile('goldens/$golden.png'));
    }
    // AppProviders disposes the model; unmount before the next test's view reset
    await tester.pumpWidget(const SizedBox.shrink());
  } finally {
    debugDefaultTargetPlatformOverride = null;
    debugFontFamilyFallback = null;
  }
}

void main() {
  setUpAll(() async {
    await loadFonts();
    _systemFonts = await loadSystemFonts();
    if (!_systemFonts) {
      // ignore: avoid_print
      print('visual_test: no macOS system fonts here; checking layout only, no pictures compared');
    }
    final base = goldenFileComparator as LocalFileComparator;
    goldenFileComparator = _BaselineComparator(base.basedir.resolve('visual_test.dart'));
  });

  Scenario s(String name) => scenarios.firstWhere((x) => x.name == name);

  group('states', () {
    for (final scenario in scenarios) {
      testWidgets(scenario.name, (t) => picture(t, scenario, 'states/${scenario.name}'));
    }
  });

  group('themes', () {
    for (final theme in themeList) {
      if (theme.name == defaultThemeName) continue;
      for (final name in _main) {
        testWidgets('${theme.name} $name', (t) => picture(t, s(name), 'themes/${theme.name}/$name', theme: theme.name));
      }
    }
  });

  group('boards', () {
    for (final board in boardThemeList) {
      if (board.name == defaultBoardThemeName) continue;
      for (final scenario in scenarios.where((x) => x.board)) {
        testWidgets(
          '${board.name} ${scenario.name}',
          (t) => picture(t, scenario, 'boards/${board.name}/${scenario.name}', board: board.name),
        );
      }
    }
  });

  group('languages', () {
    for (final language in appLanguages) {
      if (language.code == 'en') continue;
      for (final scenario in scenarios) {
        testWidgets(
          '${language.code} ${scenario.name}',
          (t) => picture(t, scenario, 'languages/${language.code}/${scenario.name}', language: language.code),
        );
      }
    }
  });

  group('lab', () {
    for (final recording in labRecordings()) {
      for (final MapEntry(key: moment, value: count) in recording.moments().entries) {
        final scenario = Scenario(
          '${recording.name}/$moment',
          () => const LiveView(),
          live: () => recording.replay(count),
        );
        testWidgets(scenario.name, (t) => picture(t, scenario, 'lab/${scenario.name}'));
      }
    }
  });

  group('sizes', () {
    for (final MapEntry(key: label, value: size) in sizes.entries) {
      if (size == defaultSize) continue;
      for (final name in _main) {
        testWidgets('$label $name', (t) => picture(t, s(name), 'sizes/$label/$name', size: size));
      }
    }
  });

  // the largest text: every language on a full 1920x1200 screen
  group('full screen languages', () {
    const size = Size(1920, 1200);
    for (final language in appLanguages) {
      for (final name in _main) {
        testWidgets(
          '${language.code} $name',
          (t) => picture(t, s(name), 'full_screen/${language.code}/$name', language: language.code, size: size),
        );
      }
    }
  });
}

/// Compares with the baseline as Flutter's own comparator does, but writes a missing
/// baseline instead of failing (the first run on a machine, a new state).
class _BaselineComparator extends LocalFileComparator {
  _BaselineComparator(super.testFile);

  @override
  Future<bool> compare(Uint8List imageBytes, Uri golden) async {
    if (!File.fromUri(basedir.resolveUri(golden)).existsSync()) {
      await update(golden, imageBytes);
      // ignore: avoid_print
      print('visual_test: new baseline ${golden.path}');
      return true;
    }
    return super.compare(imageBytes, golden);
  }
}
