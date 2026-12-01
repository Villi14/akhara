import 'dart:io';

/// Where the lab finds akhara and the engines. Defaults assume the layout of the
/// owner's machine: Akhara next to MaharajahCXX and the Maharajah monorepo.
///
///   AKHARA_LAB_DIR        this package (default: found from the working directory)
///   AKHARA_BIN            akhara binary        (referee/build/akhara)
///   AKHARA_FAKE_ENGINE    scriptable engine    (referee/build/akhara_fake_engine)
///   AKHARA_LAB_MAHARAJAH  Maharajah UCI engine (../MaharajahCXX/build/sources/Maharajah)
///   AKHARA_LAB_FSF        Fairy-Stockfish      (../Maharajah/third_party/fairy-stockfish/src/stockfish)
class Workspace {
  Workspace({
    required this.lab,
    required this.akhara,
    required this.fake,
    required this.maharajah,
    required this.fsf,
  });

  final Directory lab;
  final String akhara, fake, maharajah, fsf;

  Directory get repo => lab.parent;
  Directory get recordings => Directory('${lab.path}/recordings');
  Directory get reports => Directory('${lab.path}/build/reports');
  Directory get failed => Directory('${lab.path}/build/failed');

  static Workspace detect() {
    final env = Platform.environment;
    final lab = _findLab(env['AKHARA_LAB_DIR']);
    final repo = lab.parent.path;
    final projects = lab.parent.parent.path;
    String pick(String key, String fallback) {
      final v = env[key];
      return v != null && v.isNotEmpty ? File(v).absolute.path : fallback;
    }

    return Workspace(
      lab: lab,
      akhara: pick('AKHARA_BIN', '$repo/referee/build/akhara'),
      fake: pick('AKHARA_FAKE_ENGINE', '$repo/referee/build/akhara_fake_engine'),
      maharajah: pick('AKHARA_LAB_MAHARAJAH', '$projects/MaharajahCXX/build/sources/Maharajah'),
      fsf: pick('AKHARA_LAB_FSF', '$projects/Maharajah/third_party/fairy-stockfish/src/stockfish'),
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

  /// What is missing to run engines, empty when all is there.
  List<String> missing({required bool needsMaharajah, required bool needsFsf, required bool needsFake}) => [
    if (!File(akhara).existsSync()) 'akhara: $akhara (cmake --build referee/build)',
    if (needsFake && !File(fake).existsSync()) 'fake engine: $fake (cmake --build referee/build)',
    if (needsMaharajah && !File(maharajah).existsSync()) 'Maharajah: $maharajah (AKHARA_LAB_MAHARAJAH)',
    if (needsFsf && !File(fsf).existsSync()) 'Fairy-Stockfish: $fsf (AKHARA_LAB_FSF)',
  ];
}
