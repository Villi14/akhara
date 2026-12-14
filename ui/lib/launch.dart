// What a script may ask of the app when it opens it. Environment variables, not
// arguments: the macOS runner does not pass arguments on to Dart.

/// The settings file to use instead of the app's own, so that a script can set up
/// a tournament without touching the user's engines.
String? launchSettings(Map<String, String> environment) {
  final path = environment['AKHARA_SETTINGS'];
  return path == null || path.isEmpty ? null : path;
}

/// Whether to start the settings' tournament at once and show its games.
bool launchStart(Map<String, String> environment) =>
    environment['AKHARA_START'] == '1';
