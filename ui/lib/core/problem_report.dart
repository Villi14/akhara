// A letter about a problem, written in the user's own mail app: a mailto: link with the
// subject, a body to fill in and, when it fits, the games' PGN. A mailto: link cannot carry
// an attachment, so a PGN too long for the link goes to the clipboard instead.

import 'dart:io';

/// The app's version, as ui/pubspec.yaml has it (test/problem_report_test.dart checks).
const appVersion = '0.1.0';

/// Where problem reports go.
const problemReportAddress = 'chess.maharajah@gmail.com';

/// The longest mailto: link sent: some mail apps (Outlook among them) cut links of
/// about 2000 characters.
const maxMailtoLength = 1800;

class ProblemReport {
  const ProblemReport(this.uri, {required this.pgnIncluded});

  final Uri uri;

  /// false when a PGN was given but did not fit: the body says to paste it
  final bool pgnIncluded;
}

/// The mailto: link of a report. [template] is the body to fill in (the user's language),
/// [system] names the app and the system it runs on; [pgn], if not empty, goes into the body
/// when the link stays within [maxMailtoLength].
ProblemReport problemReport({
  required String template,
  required String system,
  String pgn = '',
}) {
  // %20 for spaces, CRLF for new lines: mail apps show the '+' of a query as it is
  String link(String body) =>
      'mailto:$problemReportAddress'
      '?subject=${Uri.encodeComponent('Akhara $appVersion: problem report')}'
      '&body=${Uri.encodeComponent(body.replaceAll('\r\n', '\n').replaceAll('\n', '\r\n'))}';
  final base = '$template\n\n$system\n';
  if (pgn.isEmpty) {
    return ProblemReport(Uri.parse(link(base)), pgnIncluded: true);
  }
  final full = link('$base\nPGN:\n${pgn.trim()}\n');
  if (full.length <= maxMailtoLength) {
    return ProblemReport(Uri.parse(full), pgnIncluded: true);
  }
  return ProblemReport(Uri.parse(link('$base\nPGN:\n\n')), pgnIncluded: false);
}

/// The app and the system, for the report.
String systemDescription() =>
    'Akhara $appVersion, ${Platform.operatingSystem} ${Platform.operatingSystemVersion}';

/// Opens [uri] with the system's handler (the mail app for mailto:); false when none did.
Future<bool> openExternal(Uri uri) async {
  final link = uri.toString();
  final (command, arguments) = Platform.isMacOS
      ? ('open', [link])
      : Platform.isWindows
      ? ('rundll32', ['url.dll,FileProtocolHandler', link])
      : ('xdg-open', [link]);
  try {
    final result = await Process.run(command, arguments);
    return result.exitCode == 0;
  } on ProcessException {
    return false;
  }
}
