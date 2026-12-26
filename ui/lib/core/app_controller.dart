// The app's state: settings (saved on every change), the akhara binary, the running
// tournament.

import 'dart:io';

import 'package:flutter/foundation.dart';

import 'akhara_process.dart';
import 'live_tournament.dart';
import 'protocol.dart';
import 'settings.dart';

/// Why a tournament cannot start (the UI words them in the user's language).
enum SetupProblem {
  noAkhara('akhara binary not found: set its path in Settings'),
  tooFewEngines('select at least two engines'),
  sameName('two selected engines have the same name'),
  mixedProtocols('every engine must speak the same protocol (all UCI or all xboard)'),
  sprtNeedsTwo('SPRT needs exactly two engines');

  final String message;
  const SetupProblem(this.message);
}

class AppController extends ChangeNotifier {
  final File settingsFile;
  AppSettings settings;
  LiveTournament? live;
  TournamentRun? _run;

  AppController(this.settingsFile, this.settings);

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
    return probeEngine(path, engine);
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
    return null;
  }

  Future<void> start() async {
    if (_run != null) return;
    final problem = checkSetup();
    if (problem != null) throw AkharaException(problem.message);
    final engines = settings.selectedEngines();
    final tournament = LiveTournament([for (final e in engines) e.displayName]);
    final run = await TournamentRun.start(
      akhara!,
      settings.tournament.arguments(engines),
    );
    live = tournament;
    _run = run;
    _paused = false;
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
        tournament.ended();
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
    super.dispose();
  }
}
