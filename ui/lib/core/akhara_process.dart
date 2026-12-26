// Runs the akhara binary: --probe for an engine's options, --json for a tournament.

import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'protocol.dart';
import 'settings.dart';

/// akhara passes on what engines write (names, stderr), and old engines write Latin-1: a
/// byte that is not UTF-8 is shown as U+FFFD instead of ending the stream.
const _utf8 = Utf8Codec(allowMalformed: true);

class AkharaException implements Exception {
  final String message;
  AkharaException(this.message);
  @override
  String toString() => message;
}

/// Where the akhara binary is: the configured path, $AKHARA_BIN, the one bundled with the
/// app (bin/ beside the executable on Windows and Linux, Resources on macOS), next to the
/// executable, or a development build in referee/build above the working directory or
/// the executable.
String? findAkhara(String configured) => _findProgram('akhara', [
  if (configured.isNotEmpty) configured,
  ?Platform.environment['AKHARA_BIN'],
]);

/// Akhara Sparring, the engine that comes with the app: beside [akhara], or where
/// [findAkhara] looks.
String? findSparring(String? akhara) => _findProgram(sparringCommand, [
  if (akhara != null)
    '${File(akhara).parent.path}/$sparringCommand${Platform.isWindows ? '.exe' : ''}',
]);

String? _findProgram(String name, List<String> first) {
  final exe = Platform.isWindows ? '$name.exe' : name;
  final candidates = [...first];
  final appDir = File(Platform.resolvedExecutable).parent;
  candidates.add('${appDir.path}/bin/$exe');
  if (Platform.isMacOS) candidates.add('${appDir.parent.path}/Resources/$exe');
  candidates.add('${appDir.path}/$exe');
  // development: the repository above the working directory or the app's build folder
  for (final start in [Directory.current.absolute, appDir]) {
    var dir = start;
    for (var i = 0; i < 12 && dir.parent.path != dir.path; ++i) {
      candidates.add('${dir.path}/referee/build/$exe');
      dir = dir.parent;
    }
  }
  for (final path in candidates) {
    if (File(path).existsSync() && !isAppItself(path)) return path;
  }
  return null;
}

/// Whether [path] is this app's own executable: on macOS's case-insensitive disk
/// Akhara.app/Contents/MacOS/akhara is the app (Akhara), which started as "akhara"
/// would open another window instead of a tournament.
bool isAppItself(String path, {String? executable}) {
  try {
    return FileSystemEntity.identicalSync(
      path,
      executable ?? Platform.resolvedExecutable,
    );
  } on FileSystemException {
    return false;
  }
}

/// `akhara --probe ... --json`: the engine's id and options.
Future<EngineInfo> probeEngine(
  String akhara,
  EngineEntry engine, {
  Duration timeout = const Duration(seconds: 20),
}) async {
  // only the options that change what the engine advertises matter here (VariantPath)
  final ProcessResult result;
  try {
    result = await Process.run(
      akhara,
      [
        '--probe',
        ...engine
            .engineFields(withName: false)
            .where((f) => !f.startsWith('tc=') && !f.startsWith('restart=')),
        '--json',
      ],
      stdoutEncoding: _utf8,
      stderrEncoding: _utf8,
    ).timeout(timeout);
  } on ProcessException catch (e) {
    throw AkharaException('cannot run $akhara: ${e.message}');
  } on TimeoutException {
    throw AkharaException(
      'the engine did not answer within ${timeout.inSeconds} s',
    );
  }
  for (final line in const LineSplitter().convert(result.stdout as String)) {
    switch (AkharaEvent.parse(line)) {
      case EngineInfo info:
        return info;
      case ErrorEvent error:
        throw AkharaException(error.message);
      default:
    }
  }
  final stderr = (result.stderr as String).trim();
  throw AkharaException(
    stderr.isNotEmpty ? stderr : 'akhara exited with code ${result.exitCode}',
  );
}

/// What the program of [engine] speaks, and its answer: asked over both protocols at once,
/// so an xboard engine does not wait for the UCI timeout. UCI wins when it speaks both.
/// Throws UCI's error when it speaks neither.
Future<(String protocol, EngineInfo info)> identifyEngine(
  String akhara,
  EngineEntry engine,
) {
  final answer = Completer<(String, EngineInfo)>();
  Object? uciError;
  EngineInfo? xboard;
  var xboardFailed = false;
  void settle() {
    if (answer.isCompleted || uciError == null) return;
    if (xboard != null) answer.complete(('xboard', xboard!));
    if (xboardFailed) answer.completeError(uciError!);
  }

  Future<EngineInfo> ask(String protocol) =>
      probeEngine(akhara, engine.copy()..protocol = protocol);
  ask('uci').then(
    (info) {
      if (!answer.isCompleted) answer.complete(('uci', info));
    },
    onError: (Object e) {
      uciError = e;
      settle();
    },
  );
  ask('xboard').then(
    (info) {
      xboard = info;
      settle();
      // A named engine does speak xboard: only a moment more for UCI. Without a name it
      // may be a slow UCI engine that has not answered yet (akhara takes silence for
      // protocol version 1): wait for UCI's verdict.
      if (info.name.isEmpty) return;
      Future<void>.delayed(const Duration(seconds: 2), () {
        if (!answer.isCompleted) answer.complete(('xboard', info));
      });
    },
    onError: (Object _) {
      xboardFailed = true;
      settle();
    },
  );
  return answer.future;
}

/// `akhara --variants --json`: the variants --variant takes, those of [variantFile] too.
Future<VariantsList> listVariants(
  String akhara, {
  String variantFile = '',
  Duration timeout = const Duration(seconds: 20),
}) async {
  final ProcessResult result;
  try {
    result = await Process.run(akhara, [
      '--variants',
      if (variantFile.isNotEmpty) ...['--variant-file', variantFile],
      '--json',
    ], stdoutEncoding: _utf8, stderrEncoding: _utf8).timeout(timeout);
  } on ProcessException catch (e) {
    throw AkharaException('cannot run $akhara: ${e.message}');
  } on TimeoutException {
    throw AkharaException('akhara did not answer within ${timeout.inSeconds} s');
  }
  for (final line in const LineSplitter().convert(result.stdout as String)) {
    switch (AkharaEvent.parse(line)) {
      case VariantsList list:
        return list;
      case ErrorEvent error:
        throw AkharaException(error.message);
      default:
    }
  }
  final stderr = (result.stderr as String).trim();
  throw AkharaException(
    stderr.isNotEmpty ? stderr : 'akhara exited with code ${result.exitCode}',
  );
}

/// A running `akhara --json` tournament. [events] ends after the process exits; a
/// non-zero exit without an error event becomes an ErrorEvent. After [stop] no error comes:
/// however akhara ends then, the user ended it.
class TournamentRun {
  final Process _process;
  final _events = StreamController<AkharaEvent>();
  final _stderr = StringBuffer();
  bool _sawError = false;
  bool _stopRequested = false;

  TournamentRun._(this._process) {
    // a write after akhara exited must not surface as an unhandled error
    _process.stdin.done.catchError((Object _) {});
    final out = _process.stdout
        .transform(_utf8.decoder)
        .transform(const LineSplitter())
        .listen((line) {
          final event = AkharaEvent.parse(line);
          if (event == null) return;
          if (event is ErrorEvent) {
            if (_stopRequested) return;
            _sawError = true;
          }
          _events.add(event);
        })
        .asFuture<void>();
    final err = _process.stderr
        .transform(_utf8.decoder)
        .listen(_stderr.write)
        .asFuture<void>();
    // whatever happens to the output, the events end with the process: the UI waits for it
    Future.wait([
      out.catchError(_outputFailed),
      err.catchError(_outputFailed),
    ]).then((_) => _process.exitCode).then((code) {
      if (code != 0 && !_sawError && !_stopRequested) {
        final text = _stderr.toString().trim();
        _events.add(
          ErrorEvent(text.isNotEmpty ? text : 'akhara exited with code $code'),
        );
      }
      _events.close();
    });
  }

  void _outputFailed(Object error) {
    _sawError = true;
    if (!_stopRequested) _events.add(ErrorEvent('$error'));
  }

  static Future<TournamentRun> start(
    String akhara,
    List<String> arguments,
  ) async {
    try {
      return TournamentRun._(await Process.start(akhara, arguments));
    } on ProcessException catch (e) {
      throw AkharaException('cannot run $akhara: ${e.message}');
    }
  }

  Stream<AkharaEvent> get events => _events.stream;
  Future<int> get exitCode => _process.exitCode;
  bool get stopRequested => _stopRequested;

  /// Holds the tournament: no new games, running games wait before their next
  /// move (the engine on move finishes its search first). Ignored once stopping.
  Future<void> pause() => _send('pause');

  /// Lets a paused tournament go on.
  Future<void> resume() => _send('resume');

  Future<void> _send(String line) async {
    if (_stopRequested) return;
    try {
      _process.stdin.writeln(line);
      await _process.stdin.flush();
    } on Object {
      // already gone
    }
  }

  /// Asks akhara to stop: no new games, and the engines that think are told to move at once.
  /// If it has not exited after [grace], it is told to end (SIGTERM: it kills its engines
  /// first), and killed 2 s later.
  Future<void> stop({Duration grace = const Duration(seconds: 30)}) async {
    if (_stopRequested) return;
    _stopRequested = true;
    try {
      _process.stdin.writeln('stop');
      await _process.stdin.flush();
      await _process.stdin.close();
    } on Object {
      // already gone
    }
    await _process.exitCode.timeout(
      grace,
      onTimeout: () {
        _process.kill();
        return _process.exitCode.timeout(
          const Duration(seconds: 2),
          onTimeout: () {
            _process.kill(ProcessSignal.sigkill);
            return -1;
          },
        );
      },
    );
  }
}
