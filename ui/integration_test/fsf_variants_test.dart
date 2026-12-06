// Fairy-Stockfish variants in the real app window: two Fairy-Stockfish play xiangqi
// (9 x 10), shogi (9 x 9, drops), capablanca (10 x 8) and Maharajah (referee/fsf/
// maharajah.ini) under akhara's Fairy-Stockfish referee. For each: the Game row shows the
// variant, the live board takes the variant's size, the moves come, no Flutter error; a
// screenshot of the window goes to ui/build/live_screens/variant_<name>.png.
//
// Needs a Fairy-Stockfish built from Akhara's fork with large boards (the monorepo's has
// neither): in a copy of referee/third_party/fairy-stockfish/src,
//   make build ARCH=apple-silicon largeboards=yes nnue=no
// then
//   cd ui && flutter test integration_test/fsf_variants_test.dart -d macos \
//     --dart-define=FSF_VARIANTS=/path/to/that/stockfish

import 'dart:io';
import 'dart:ui' show Locale;

import 'package:akhara_ui/core/settings.dart';
import 'package:akhara_ui/l10n/app_localizations.dart';
import 'package:akhara_ui/views/components/board/fen_board.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:maharajah_shared_ui/views/components/shared/rounded_button.dart';

import 'support/live_app.dart';

const _fsf = String.fromEnvironment('FSF_VARIANTS');

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;
  final engines = Engines.find();
  final l10n = lookupAppLocalizations(const Locale('en'));

  for (final (variant, style, files, ranks, file) in [
    ('xiangqi', 'xiangqi', 9, 10, ''),
    ('shogi', 'shogi', 9, 9, ''),
    ('capablanca', 'fairy', 10, 8, ''),
    ('maharajah', 'fairy', 8, 8, '${engines.repo}/referee/fsf/maharajah.ini'),
  ]) {
    testWidgets(
      variant,
      (tester) async {
        final errors = collectFlutterErrors();
        final app = await openApp(
          tester,
          engines,
          (_) => AppSettings(
            akharaPath: engines.akhara,
            languageCode: 'en',
            engines: [
              EngineEntry(name: 'FSF A', command: quoteCommandWord(_fsf)),
              EngineEntry(name: 'FSF B', command: quoteCommandWord(_fsf)),
            ],
            tournament: TournamentSetup(
              rounds: 1,
              tc: '3+0.05',
              maxMoves: 40,
              variant: variant,
              variantFile: file,
              selected: ['FSF A', 'FSF B'],
            ),
          ),
        );
        // menu → Tournament → Next: the Game row names the variant
        await tester.tap(find.widgetWithText(RoundedButton, l10n.tournament));
        await tester.pumpAndSettle();
        await tester.tap(find.widgetWithText(RoundedButton, l10n.next));
        await waitFor(tester, () => app.variants != null, 'the variant list');
        await tester.pumpAndSettle();
        expect(find.text(variant), findsWidgets);
        await tester.tap(
          find.widgetWithText(RoundedButton, l10n.startTournament),
        );

        final live = await (() async {
          await waitFor(tester, () => app.live != null, 'the tournament');
          return app.live!;
        })();
        await waitFor(
          tester,
          () =>
              live.running.values.any((g) => g.moves.length >= 16) ||
              live.finished.isNotEmpty,
          'sixteen moves',
        );
        await tester.pump();
        expect(live.error, isNull);
        expect(
          (
            live.game.variant,
            live.game.boardStyle,
            live.game.files,
            live.game.ranks,
          ),
          (variant, style, files, ranks),
        );
        final board = tester.widget<FenBoard>(find.byType(FenBoard));
        expect(board.game.files, files);
        expect(
          [
            ...live.running.values,
            ...live.finished,
          ].every((g) => g.finished?.termination != 'illegal_move'),
          isTrue,
        );
        final shot = await screenshot(tester, engines, 'variant_$variant');
        // ignore: avoid_print
        print('screenshot: ${shot.path}');
        await app.stop();
        await waitFor(tester, () => !app.running, 'akhara to stop');
        expect(errors, isEmpty, reason: errors.take(3).join('\n'));
      },
      skip: _fsf.isEmpty || !File(_fsf).existsSync(),
      timeout: const Timeout(Duration(minutes: 5)),
    );
  }
}
