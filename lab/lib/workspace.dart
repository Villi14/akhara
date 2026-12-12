import 'dart:io';

/// Where the lab finds akhara and the engines. Defaults assume the layout of the
/// owner's machine: Akhara next to MaharajahCXX and the Maharajah monorepo.
///
///   AKHARA_LAB_DIR        this package (default: found from the working directory)
///   AKHARA_BIN            akhara binary        (referee/build/akhara)
///   AKHARA_FAKE_ENGINE    scriptable engine    (referee/build/akhara_fake_engine)
///   AKHARA_LAB_MAHARAJAH  Maharajah UCI engine (../MaharajahCXX/build/sources/Maharajah)
///   AKHARA_LAB_SPARRING   Akhara Sparring      (referee/build/akhara_sparring)
///   AKHARA_LAB_ENGINES    other engines' sources, each built in place (../engines):
///   AKHARA_LAB_FSF        Fairy-Stockfish      (engines/fairy-stockfish/src/stockfish; Akhara's
///                         fork, referee/third_party/fairy-stockfish, built with largeboards=yes all=yes)
///   AKHARA_LAB_FAIRYMAX   Fairy-Max, xboard    (engines/fairymax/fairymax; reads fmax.ini beside it
///                         in data/, or AKHARA_LAB_FAIRYMAX_INI)
///   AKHARA_LAB_SJAAK      Sjaak II, xboard     (engines/sjaakii/SjaakII/build/sjaakii)
///   AKHARA_LAB_MICROCHESS MicroChess, xboard 1 (engines/microchess/MicroChess)
///   AKHARA_LAB_PIKAFISH   Pikafish, xiangqi    (engines/pikafish/src/pikafish, pikafish.nnue beside it)
///   AKHARA_LAB_STOCKFISH  Stockfish, chess     (engines/stockfish/stockfish)
class Workspace {
  Workspace({
    required this.lab,
    required this.akhara,
    required this.fake,
    required this.maharajah,
    required this.fsf,
    required this.sparring,
    required this.engines,
    required this.fairymax,
    required this.fairymaxIni,
    required this.sjaak,
    required this.microchess,
    required this.pikafish,
    required this.stockfish,
  });

  final Directory lab;
  final String akhara, fake, maharajah, fsf, sparring, engines, fairymax, fairymaxIni, sjaak, microchess, pikafish, stockfish;

  /// The executable of each engine kind that runs one (see lab_suite.dart's engineKinds),
  /// with the environment variable that moves it.
  Map<String, (String, String)> get executables => {
    'maharajah': (maharajah, 'AKHARA_LAB_MAHARAJAH'),
    'fsf': (fsf, 'AKHARA_LAB_FSF'),
    'fsf-variant': (fsf, 'AKHARA_LAB_FSF'),
    'fsf-maharajah': (fsf, 'AKHARA_LAB_FSF'),
    'fsf-17sides': (fsf, 'AKHARA_LAB_FSF'),
    'sparring': (sparring, 'AKHARA_LAB_SPARRING (cmake --build referee/build)'),
    'fairymax': (fairymax, 'AKHARA_LAB_FAIRYMAX'),
    'sjaak': (sjaak, 'AKHARA_LAB_SJAAK'),
    'microchess': (microchess, 'AKHARA_LAB_MICROCHESS'),
    'pikafish': (pikafish, 'AKHARA_LAB_PIKAFISH'),
    'stockfish': (stockfish, 'AKHARA_LAB_STOCKFISH'),
    'fake': (fake, 'AKHARA_FAKE_ENGINE (cmake --build referee/build)'),
  };

  Directory get repo => lab.parent;
  Directory get recordings => Directory('${lab.path}/recordings');
  Directory get reports => Directory('${lab.path}/build/reports');
  Directory get failed => Directory('${lab.path}/build/failed');

  /// [labDir] when the environment gives none (the app's integration test, run from ui/).
  static Workspace detect({String? labDir}) {
    final env = Platform.environment;
    final lab = _findLab(env['AKHARA_LAB_DIR'] ?? labDir);
    final repo = lab.parent.path;
    final projects = lab.parent.parent.path;
    String pick(String key, String fallback) {
      final v = env[key];
      return v != null && v.isNotEmpty ? File(v).absolute.path : fallback;
    }

    final engines = pick('AKHARA_LAB_ENGINES', '$projects/engines');
    final fairymax = pick('AKHARA_LAB_FAIRYMAX', '$engines/fairymax/fairymax');
    return Workspace(
      lab: lab,
      akhara: pick('AKHARA_BIN', '$repo/referee/build/akhara'),
      fake: pick('AKHARA_FAKE_ENGINE', '$repo/referee/build/akhara_fake_engine'),
      maharajah: pick('AKHARA_LAB_MAHARAJAH', '$projects/MaharajahCXX/build/sources/Maharajah'),
      fsf: pick('AKHARA_LAB_FSF', '$engines/fairy-stockfish/src/stockfish'),
      sparring: pick('AKHARA_LAB_SPARRING', '$repo/referee/build/akhara_sparring'),
      engines: engines,
      fairymax: fairymax,
      fairymaxIni: pick('AKHARA_LAB_FAIRYMAX_INI', '${File(fairymax).parent.path}/data/fmax.ini'),
      sjaak: pick('AKHARA_LAB_SJAAK', '$engines/sjaakii/SjaakII/build/sjaakii'),
      microchess: pick('AKHARA_LAB_MICROCHESS', '$engines/microchess/MicroChess'),
      pikafish: pick('AKHARA_LAB_PIKAFISH', '$engines/pikafish/src/pikafish'),
      stockfish: pick('AKHARA_LAB_STOCKFISH', '$engines/stockfish/stockfish'),
    );
  }

  static Directory _findLab(String? given) {
    if (given != null && given.isNotEmpty) return Directory(given).absolute;
    for (var dir = Directory.current.absolute; ; dir = dir.parent) {
      if (File('${dir.path}/lab/pubspec.yaml').existsSync()) return Directory('${dir.path}/lab');
      if (File('${dir.path}/pubspec.yaml').existsSync() && Directory('${dir.path}/suites').existsSync()) {
        return dir;
      }
      if (dir.parent.path == dir.path) {
        throw StateError('lab not found above ${Directory.current.path}; set AKHARA_LAB_DIR');
      }
    }
  }

  /// The machine's paths in [text] as placeholders, so recordings carry no local paths.
  String anonymize(String text) {
    final pairs = [
      (maharajah, r'$MAHARAJAH'),
      (fsf, r'$FSF'),
      (sparring, r'$SPARRING'),
      (fairymaxIni, r'$FAIRYMAX_INI'),
      (fairymax, r'$FAIRYMAX'),
      (sjaak, r'$SJAAK'),
      (microchess, r'$MICROCHESS'),
      (pikafish, r'$PIKAFISH'),
      (stockfish, r'$STOCKFISH'),
      (engines, r'$ENGINES'),
      (fake, r'$FAKE_ENGINE'),
      (akhara, r'$AKHARA'),
      (lab.path, r'$LAB'),
      (repo.path, r'$REPO'),
    ];
    for (final (path, name) in pairs) {
      text = text.replaceAll(path, name);
    }
    return text;
  }

  /// What is missing to run engines of these kinds, empty when all is there.
  List<String> missing(Set<String> kinds) => [
    if (!File(akhara).existsSync()) 'akhara: $akhara (cmake --build referee/build)',
    for (final kind in kinds)
      if (executables[kind] case (final path, final variable) when !File(path).existsSync()) '$kind: $path ($variable)',
    if (kinds.contains('fairymax') && !File(fairymaxIni).existsSync()) 'fairymax: $fairymaxIni (AKHARA_LAB_FAIRYMAX_INI)',
  ];
}
