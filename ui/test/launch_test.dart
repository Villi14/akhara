import 'package:akhara_ui/launch.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('a script names the settings file and asks to start', () {
    expect(launchSettings({'AKHARA_SETTINGS': '/kit/a.json'}), '/kit/a.json');
    expect(launchStart({'AKHARA_START': '1'}), isTrue);
  });

  test('without the variables the app opens as usual', () {
    expect(launchSettings({}), isNull);
    expect(launchSettings({'AKHARA_SETTINGS': ''}), isNull);
    expect(launchStart({}), isFalse);
    expect(launchStart({'AKHARA_START': '0'}), isFalse);
  });
}
