// The model the views read through provider, as Maharajah_ui's AppModel is: the
// same names for what the copied components use (theme, board theme, language),
// over Akhara's own state (AppController: engines, tournament, the akhara run).

import 'dart:io';
import 'dart:ui' show Locale;

import '../core/app_controller.dart';
import '../core/settings.dart';
import 'app_languages.dart';
import 'app_themes.dart';
import 'board_themes.dart';

class AppModel extends AppController {
  AppModel(super.settingsFile, super.settings);

  static Future<AppModel> load(File file) async =>
      AppModel(file, await AppSettings.load(file));

  AppTheme get theme => themeList[themeIndex];

  int get themeIndex {
    final idx = themeList.indexWhere((t) => t.name == settings.themeName);
    return idx >= 0 ? idx : 0;
  }

  void setTheme(int index) {
    if (index < 0 || index >= themeList.length) return;
    settings.themeName = themeList[index].name;
    save();
  }

  BoardTheme get boardTheme => boardThemeList[boardThemeIndex];

  int get boardThemeIndex {
    final idx = boardThemeList.indexWhere((t) => t.name == settings.boardTheme);
    return idx >= 0 ? idx : 0;
  }

  void setBoardTheme(int index) {
    if (index < 0 || index >= boardThemeList.length) return;
    settings.boardTheme = boardThemeList[index].name;
    save();
  }

  /// The language picked in Settings, or empty to follow the system.
  String get languageCode => settings.languageCode;

  /// The locale to force on the app, or null to follow the system (also for a
  /// code this build does not offer).
  Locale? get locale => appLanguageCodes.contains(settings.languageCode)
      ? Locale(settings.languageCode)
      : null;

  Future<void> setLanguageCode(String code) async {
    settings.languageCode = code;
    await save();
  }

  /// Maharajah_ui's first-run flag: until it is set the app opens on the docs.
  bool get hasSeenOnboarding => settings.hasSeenOnboarding;

  Future<void> setHasSeenOnboarding(bool seen) async {
    settings.hasSeenOnboarding = seen;
    await save();
  }

  /// Theme, board and language back to Maharajah_ui's defaults; engines, the
  /// tournament setup and the akhara path stay.
  Future<void> resetSettingsToDefaults() async {
    settings.themeName = defaultThemeName;
    settings.boardTheme = defaultBoardThemeName;
    settings.languageCode = '';
    await save();
  }
}
