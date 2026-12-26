// The app's state: settings (saved on every change), the akhara binary, the running
// tournament.

import 'dart:io';

import 'package:flutter/foundation.dart';

import 'akhara_process.dart';
import 'history.dart';
import 'live_tournament.dart';
import 'protocol.dart';
import 'settings.dart';

/// Why a tournament cannot start (the UI words them in the user's language).
enum SetupProblem {
  noAkhara('akhara binary not found: set its path in Settings'),
  tooFewEngines('select at least two engines'),
  sameName('two selected engines have the same name'),
  mixedProtocols('every engine must speak the same protocol (all UCI or all xboard)'),
  sprtNeedsTwo('SPRT needs exactly two engines'),
  engineTimeControl('an engine has a bad time control of its own (expected e.g. 10+0.1)'),
  timeControl('bad time control (expected seconds + increment, e.g. 10+0.1)'),
  nodesNeedUci('nodes per move need UCI engines'),
  seed('the seed must be a whole number of at most 19 digits'),
  openingsFile('the openings file is missing'),
  sprtBounds('SPRT needs elo0 < elo1, and alpha and beta between 0 and 0.5');

  final String message;
  const SetupProblem(this.message);
}

class AppController extends ChangeNotifier {
  final File settingsFile;
  AppSettings settings;
  LiveTournament? live;
  TournamentRun? _run;

  AppController(this.settingsFile, this.settings);

  /// The tournaments played, in a folder beside the settings.
  late final TournamentHistory history = TournamentHistory(
    Directory('${settingsFile.parent.path}/history'),
  );

  static Future<AppController> load(File file) async =>
      AppController(file, await AppSettings.load(file));

  String? get akhara => findAkhara(settings.akharaPath);
  bool get running => _run != null;

  /// Whether the running tournament is held (pause / resume).
  bool get paused => _paused;
  bool _paused = false;

  /// The last save; the next one waits for it, so two saves never write the
  /// same temporary file at once (a theme picker scrolled fast saves on every item).
  Future<void> _saving = Future.value();

  Future<void> save() {
    notifyListeners();
    final next = _saving
        .catchError((_) {})
        .then((_) => settings.save(settingsFile));
    _saving = next;
    return next;
  }

  /// The variants the tournament's Game may name, as akhara lists them for the current
  /// variants file (loaded by [loadVariants]); null until then.
  VariantsList? variants;
  String? variantsError;
  String? _variantsFile;

  /// Asks akhara for its variants once per variants file.
  Future<void> loadVariants() async {
    final path = akhara;
    final file = settings.tournament.variantFile;
    if (path == null || (variants != null && _variantsFile == file)) return;
    _variantsFile = file;
    try {
      variants = await listVariants(path, variantFile: file);
      variantsError = null;
    } on AkharaException catch (e) {
      variants = null;
      variantsError = e.message;
    }
    notifyListeners();
  }

  Future<EngineInfo> probe(EngineEntry engine) {
    final path = akhara;
    if (path == null) {
      throw AkharaException('akhara binary not found: set its path in Settings');
    }
    return probeEngine(path, _launchable(engine));
  }

  /// [engine] as akhara can start it: Akhara Sparring's command is its name only.
  EngineEntry _launchable(EngineEntry engine) {
    final path = engine.builtIn ? findSparring(akhara) : null;
    if (path == null) return engine;
    return engine.copy()
      ..command =
          quoteCommandWord(path) +
          engine.command.substring(sparringCommand.length);
  }

  final Set<EngineEntry> _reading = {};

  /// Whether [readEngine] is asking this engine now.
  bool isReading(EngineEntry engine) => _reading.contains(engine);

  /// Asks the engine for its options, and with [identify] for its protocol first. Options
  /// it does not have are dropped; its own name replaces [placeholder], if that is still
  /// the engine's name.
  Future<void> readEngine(
    EngineEntry engine, {
    bool identify = false,
    String? placeholder,
  }) async {
    if (!_reading.add(engine)) return;
    notifyListeners();
    try {
      final EngineInfo info;
      final path = akhara;
      if (identify && path != null) {
        final String protocol;
        (protocol, info) = await identifyEngine(path, _launchable(engine));
        engine.protocol = protocol;
      } else {
        info = await probe(engine);
      }
      engine.advertised = info.options;
      engine.options.removeWhere(
        (name, _) => !info.options.any((o) => o.name == name),
      );
      if (info.name.isNotEmpty && engine.name == placeholder) {
        settings.renameEngine(engine, settings.uniqueEngineName(info.name));
      }
    } finally {
      _reading.remove(engine);
      await save();
    }
  }

  /// A new engine from the program at [path], named after the file until [readEngine]
  /// learns its name.
  EngineEntry addEngine(String path) {
    final file = path.split(RegExp(r'[/\\]')).last;
    final dot = file.toLowerCase().endsWith('.exe') ? file.length - 4 : file.length;
    final engine = EngineEntry(
      name: settings.uniqueEngineName(file.substring(0, dot)),
      command: quoteCommandWord(path),
      directory: path.substring(0, path.length - file.length - 1),
    );
    settings.engines.add(engine);
    save();
    return engine;
  }

  /// A problem with the selected engines (the tournament's first step), or null.
  SetupProblem? checkEngines() {
    final engines = settings.selectedEngines();
    if (engines.length < 2) return SetupProblem.tooFewEngines;
    final names = engines.map((e) => e.displayName).toSet();
    if (names.length != engines.length) return SetupProblem.sameName;
    // the referee plays UCI against UCI or xboard against xboard, never mixed
    if (engines.map((e) => e.xboard).toSet().length > 1) {
      return SetupProblem.mixedProtocols;
    }
    if (engines.any((e) => e.badTimeControl)) return SetupProblem.engineTimeControl;
    return null;
  }

  /// A problem that keeps the tournament from starting, or null.
  SetupProblem? checkSetup() {
    if (akhara == null) return SetupProblem.noAkhara;
    final problem = checkEngines();
    if (problem != null) return problem;
    if (settings.tournament.sprt && settings.selectedEngines().length != 2) {
      return SetupProblem.sprtNeedsTwo;
    }
    final t = settings.tournament;
    if (parseTimeControl(t.tc) == null) return SetupProblem.timeControl;
    if (t.nodesNeedUci(settings.selectedEngines())) return SetupProblem.nodesNeedUci;
    if (t.noOpeningsFile) return SetupProblem.openingsFile;
    if (t.badSeed) return SetupProblem.seed;
    if (t.badSprt) return SetupProblem.sprtBounds;
    return null;
  }

  Future<void> start() async {
    if (running || _starting) return;
    final problem = checkSetup();
    if (problem != null) throw AkharaException(problem.message);
    await _start(settings.tournament, settings.selectedEngines());
  }

  /// Whether the user has no engine but Akhara Sparring yet: "Try it" is offered.
  bool get onlyBuiltIn => settings.engines.every((e) => e.builtIn);

  /// "Try it": a short tournament of Akhara Sparring; the user's own setup stays as it is.
  Future<void> startTrial() async {
    if (running || _starting) return;
    if (akhara == null) throw AkharaException(SetupProblem.noAkhara.message);
    await _start(
      TournamentSetup(
        tc: '5+0.1',
        openings: OpeningsChoice.book,
        randomOpenings: true,
        resignMoveCount: 3,
        resignScore: 1000,
        maxMoves: 100,
      ),
      sparringEngines(),
    );
  }

  /// A start under way: a second tap must not run a second tournament.
  bool _starting = false;

  Future<void> _start(TournamentSetup setup, List<EngineEntry> engines) async {
    final tournament = LiveTournament([for (final e in engines) e.displayName]);
    final TournamentRun run;
    _starting = true;
    try {
      run = await TournamentRun.start(
        akhara!,
        setup.arguments([for (final e in engines) _launchable(e)]),
      );
    } finally {
      _starting = false;
    }
    live = tournament;
    _run = run;
    _paused = false;
    final ended = history.follow(tournament, setup, engines);
    notifyListeners();
    run.events.listen(
      (event) {
        tournament.apply(event);
        // akhara held the tournament itself; resume or stop is the user's answer
        if (event is EngineWarning && event.held && !run.stopRequested) {
          _paused = true;
          notifyListeners();
        }
      },
      onDone: () {
        tournament.ended(stopped: run.stopRequested);
        ended(stopped: run.stopRequested);
        _run = null;
        _paused = false;
        notifyListeners();
      },
    );
  }

  Future<void> stop() async => _run?.stop();

  /// Holds the running tournament until [resume]; time on hold is on nobody's clock.
  Future<void> pause() async {
    final run = _run;
    if (run == null || _paused || run.stopRequested) return;
    _paused = true;
    notifyListeners();
    await run.pause();
  }

  Future<void> resume() async {
    final run = _run;
    if (run == null || !_paused) return;
    _paused = false;
    live?.clearWarnings();
    notifyListeners();
    await run.resume();
  }

  @override
  void dispose() {
    _run?.stop(grace: const Duration(seconds: 2));
    history.dispose();
    super.dispose();
  }
}
