// The letter about a problem (lib/core/problem_report.dart): its mailto: link, and the
// app version it names.

import 'dart:io';

import 'package:akhara_ui/core/problem_report.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('the version is the one of pubspec.yaml', () {
    final pubspec = File('pubspec.yaml').readAsStringSync();
    final version = RegExp(
      r'^version: *([^+\s]+)',
      multiLine: true,
    ).firstMatch(pubspec)!.group(1);
    expect(appVersion, version);
  });

  test(
    'a report is a mailto: link with the subject and the body to fill in',
    () {
      final report = problemReport(
        template: 'What I did:\n\nWhat happened:',
        system: 'Akhara 0.1.0, linux',
      );
      final link = report.uri.toString();
      expect(link, startsWith('mailto:chess.maharajah@gmail.com?subject='));
      expect(report.pgnIncluded, isTrue);
      // spaces as %20 and new lines as CRLF: mail apps show a query's '+' as it is
      expect(link, isNot(contains('+')));
      expect(link, contains('What%20I%20did%3A%0D%0A%0D%0AWhat%20happened'));
      expect(
        Uri.decodeComponent(link.split('subject=')[1].split('&')[0]),
        'Akhara $appVersion: problem report',
      );
      expect(
        Uri.decodeComponent(link.split('body=')[1]),
        contains('Akhara 0.1.0, linux'),
      );
    },
  );

  test('a short PGN goes into the letter', () {
    const pgn =
        '[Event "Akhara"]\n[Result "1-0"]\n\n1. e4 e5 2. Qh5 Nc6 3. Bc4 Nf6 4. Qxf7# 1-0\n';
    final report = problemReport(template: 'T', system: 'S', pgn: pgn);
    expect(report.pgnIncluded, isTrue);
    expect(
      Uri.decodeComponent(report.uri.toString().split('body=')[1]),
      contains('PGN:\r\n[Event "Akhara"]'),
    );
  });

  test('a PGN too long for a link is left out, to paste', () {
    final pgn = '[Event "Akhara"]\n\n${List.filled(400, 'Nf3').join(' ')}\n';
    final report = problemReport(template: 'T', system: 'S', pgn: pgn);
    expect(report.pgnIncluded, isFalse);
    expect(report.uri.toString().length, lessThanOrEqualTo(maxMailtoLength));
    final body = Uri.decodeComponent(report.uri.toString().split('body=')[1]);
    expect(body, endsWith('PGN:\r\n\r\n'));
    expect(body, isNot(contains('Nf3')));
  });
}
