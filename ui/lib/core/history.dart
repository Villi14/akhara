// The tournaments played so far, kept beside the settings: a folder for each, with
// tournament.json (what was played and how it stands) and games.pgn. Both are written while
// the tournament runs, so nothing but the games on the boards is lost with the app.

import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';

import 'live_tournament.dart';
import 'protocol.dart';
import 'settings.dart';

enum TournamentStatus {
  running,
  finished,
  stopped,
  failed,

  /// The app was closed, or died, before the tournament ended.
  interrupted,
}

class TournamentRecord {
  /// The name of its folder.
  final String id;
  final DateTime started;
  final TournamentStatus status;

  /// Each engine's name, and its own time control or ''.
  final List<({String name, String tc})> engines;
  final int games, totalGames;
  final TournamentFormat format;
  final String tc, variant;

  /// What `--openings` got: a path, `builtin:NAME`, or '' for the start position.
  final String openings;
  final int? seed;
  final List<Standing> standings;
  final SprtUpdated? sprt;
  final String error;

  const TournamentRecord({
    required this.id,
    required this.started,
    required this.status,
    required this.engines,
    required this.games,
    required this.totalGames,
    required this.format,
    required this.tc,
    this.variant = '',
    this.openings = '',
    this.seed,
    this.standings = const [],
    this.sprt,
    this.error = '',
  });

  /// Throws on anything that is not a record (the folder is then left out).
  factory TournamentRecord.fromJson(String id, Map<String, dynamic> j) {
    final status = TournamentStatus.values.byName(j['status'] as String);
    final sprt = j['sprt'] as Map<String, dynamic>?;
    return TournamentRecord(
      id: id,
      started: DateTime.parse(j['started'] as String),
      // nobody writes this record any more: its tournament never ended
      status: status == TournamentStatus.running
          ? TournamentStatus.interrupted
          : status,
      engines: [
        for (final e in j['engines'] as List)
          (
            name: (e as Map<String, dynamic>)['name'] as String,
            tc: e['tc'] as String? ?? '',
          ),
      ],
      games: j['games'] as int,
      totalGames: j['totalGames'] as int,
      format: TournamentFormat.values.byName(j['format'] as String),
      tc: j['tc'] as String,
      variant: j['variant'] as String? ?? '',
      openings: j['openings'] as String? ?? '',
      seed: j['seed'] as int?,
      standings: [
        for (final s in j['standings'] as List)
          Standing.fromJson(s as Map<String, dynamic>),
      ],
      sprt: sprt == null ? null : SprtUpdated.fromJson(sprt),
      error: j['error'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
    'started': started.toIso8601String(),
    'status': status.name,
    'engines': [
      for (final e in engines)
        {'name': e.name, if (e.tc.isNotEmpty) 'tc': e.tc},
    ],
    'games': games,
    'totalGames': totalGames,
    'format': format.name,
    'tc': tc,
    'variant': variant,
    'openings': openings,
    'seed': ?seed,
    'standings': [for (final s in standings) s.toJson()],
    'sprt': ?sprt?.toJson(),
    if (error.isNotEmpty) 'error': error,
  };
}

class TournamentHistory extends ChangeNotifier {
  final Directory directory;

  /// Newest first; [load] fills it.
  List<TournamentRecord> records = [];

  /// Why the running (or last) tournament could not be kept, or null.
  String? error;

  _Recording? _recording;
  bool _disposed = false;

  TournamentHistory(this.directory);

  File _summary(String id) => File('${directory.path}/$id/tournament.json');

  /// The games of [record], in the order they finished.
  File pgn(TournamentRecord record) =>
      File('${directory.path}/${record.id}/games.pgn');

  /// Whether [record] is still being written.
  bool isRunning(TournamentRecord record) => record.id == _recording?.id;

  Future<void> load() async {
    final found = <TournamentRecord>[];
    if (await directory.exists()) {
      await for (final entry in directory.list()) {
        if (entry is! Directory) continue;
        final id = entry.uri.pathSegments.lastWhere((s) => s.isNotEmpty);
        if (id == _recording?.id) continue;
        try {
          found.add(
            TournamentRecord.fromJson(
              id,
              jsonDecode(await _summary(id).readAsString())
                  as Map<String, dynamic>,
            ),
          );
        } catch (_) {
          // not a tournament, or one of a newer version
        }
      }
    }
    // one that ran, or ended, while the folder was read is newer in memory
    final read = {for (final r in found) r.id};
    final gone = _removed;
    records = [
      for (final r in found)
        if (!gone.contains(r.id)) r,
      for (final r in records)
        if (!read.contains(r.id)) r,
    ];
    _sort();
    _changed();
  }

  final Set<String> _removed = {};

  void _sort() => records.sort((a, b) {
    final order = b.started.compareTo(a.started);
    return order != 0 ? order : b.id.compareTo(a.id);
  });

  void _changed() {
    if (!_disposed) notifyListeners();
  }

  void _put(TournamentRecord record) {
    records = [
      record,
      for (final r in records)
        if (r.id != record.id) r,
    ];
    _sort();
    _changed();
  }

  /// Follows [live] from its first finished game on; one without a game leaves nothing.
  /// [ended] is to be called with whether the user stopped it.
  Future<void> Function({required bool stopped}) follow(
    LiveTournament live,
    TournamentSetup setup,
    List<EngineEntry> engines,
  ) {
    error = null;
    final recording = _recording = _Recording(this, live, setup, engines);
    return recording.end;
  }

  /// Removes the record and its games; nothing else that lies in its folder.
  Future<void> remove(TournamentRecord record) async {
    if (isRunning(record)) return;
    for (final file in [_summary(record.id), pgn(record)]) {
      if (await file.exists()) await file.delete();
    }
    try {
      await Directory('${directory.path}/${record.id}').delete();
    } on FileSystemException {
      // someone keeps a file of their own there
    }
    _removed.add(record.id);
    records = [
      for (final r in records)
        if (r.id != record.id) r,
    ];
    _changed();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}

/// Writes one tournament as it goes on.
class _Recording {
  final TournamentHistory history;
  final LiveTournament live;
  final TournamentSetup setup;
  final List<EngineEntry> engines;
  final DateTime started;
  String? id;
  var _games = 0;
  var _status = TournamentStatus.running;
  var _summaryAhead = false;
  Future<void> _work = Future.value();

  // the setup and the engines are read now: the user may change them meanwhile
  _Recording(
    this.history,
    this.live,
    TournamentSetup setup,
    List<EngineEntry> engines,
  ) : setup = TournamentSetup.fromJson(setup.toJson()),
      engines = [for (final e in engines) EngineEntry.fromJson(e.toJson())],
      started = live.clock() {
    live.addListener(_follow);
  }

  void _follow() {
    if (live.finished.length > _games) {
      final pgn = live.finished.skip(_games).map((g) => g.finished!.pgn).join();
      _games = live.finished.length;
      _then(() async {
        await _open();
        await history
            .pgn(_record())
            .writeAsString(pgn, mode: FileMode.append, flush: true);
      });
    }
    if (_games > 0) _summarize();
  }

  /// One write behind the work under way is enough: it takes the state of that moment.
  void _summarize() {
    if (_summaryAhead) return;
    _summaryAhead = true;
    _then(() async {
      _summaryAhead = false;
      final record = _record();
      final file = history._summary(record.id);
      // whole or not at all, whenever the app dies
      final next = File('${file.path}.tmp');
      await next.writeAsString(jsonEncode(record.toJson()), flush: true);
      await next.rename(file.path);
      history._put(record);
    });
  }

  void _then(Future<void> Function() step) =>
      _work = _work.then((_) => step()).catchError((Object e) {
        history.error ??= '$e';
        history._changed();
      });

  Future<void> _open() async {
    if (id != null) return;
    String two(int n) => '$n'.padLeft(2, '0');
    final t = started;
    final base =
        '${t.year}${two(t.month)}${two(t.day)}-${two(t.hour)}${two(t.minute)}${two(t.second)}';
    var name = base;
    for (
      var n = 2;
      await Directory('${history.directory.path}/$name').exists();
      n++
    ) {
      name = '$base-$n';
    }
    await Directory('${history.directory.path}/$name').create(recursive: true);
    id = name;
  }

  TournamentRecord _record() => TournamentRecord(
    id: id ?? (throw const FileSystemException('no history folder')),
    started: started,
    status: _status,
    engines: [for (final e in engines) (name: e.displayName, tc: e.tc)],
    games: live.finished.length,
    totalGames: live.totalGames,
    format: setup.format,
    tc: setup.tc,
    variant: setup.variant,
    openings: setup.openingsArgument ?? '',
    seed: setup.randomOpenings ? live.seed : null,
    standings: live.standings,
    sprt: live.sprt,
    error: live.error ?? '',
  );

  Future<void> end({required bool stopped}) async {
    live.removeListener(_follow);
    _status = stopped || live.cancelled
        ? TournamentStatus.stopped
        : live.error != null
        ? TournamentStatus.failed
        : TournamentStatus.finished;
    if (_games > 0) _summarize();
    await _work;
    if (identical(history._recording, this)) history._recording = null;
    history._changed();
  }
}
