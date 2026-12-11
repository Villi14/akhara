// The lab's recordings (../lab/recordings, real engines through akhara) read by the UI:
// every line an event the UI knows, every game it saw start ends or is cancelled, and
// the live tournament after the last event agrees with akhara's standings.

import 'package:akhara_ui/core/protocol.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/harness.dart';

const _terminations = {
  'checkmate',
  'stalemate',
  'repetition',
  'fifty_moves',
  'insufficient_material',
  'adjudicated_draw',
  'adjudicated_resign',
  'max_moves',
  'illegal_move',
  'time_forfeit',
  'engine_failure',
  'resignation',
  'false_claim',
  'variant_rule',
};

void main() {
  final recordings = labRecordings();

  test('the lab has recordings', () {
    expect(recordings, isNotEmpty, reason: 'run bash lab/lab run all');
  });

  for (final recording in recordings) {
    test(recording.name, () {
      for (final line in recording.lines) {
        final event = AkharaEvent.parse(line);
        expect(event, isNotNull, reason: line);
        expect(event, isNot(isA<UnknownEvent>()), reason: line);
      }
      final events = recording.events;
      for (final f in events.whereType<GameFinished>()) {
        expect(_terminations, contains(f.termination));
        expect(f.reason, isNotEmpty);
        expect(f.pgn, contains('[Result "${f.result}"]'));
      }
      final live = recording.replay();
      expect(live.done, isTrue);
      expect(live.running, isEmpty);
      expect(live.finished.length, events.whereType<GameFinished>().length);
      final started = events.whereType<GameStarted>().map((g) => g.game).toSet();
      final ended = {
        ...events.whereType<GameFinished>().map((g) => g.game),
        ...events.whereType<GameCancelled>().map((g) => g.game),
      };
      expect(ended, started);
      if (events.whereType<TournamentFinished>().lastOrNull case final end?) {
        expect(live.standings.map((s) => s.name), recording.engines);
        expect(live.standings.map((s) => s.points), end.standings.map((s) => s.points));
      } else {
        expect(live.error, isNotNull);
      }
    });
  }
}
