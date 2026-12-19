// The model the views read through provider, as Maharajah_ui's AppModel is: the
// shared widgets (maharajah_shared_ui) read it as an AppearanceModel (theme,
// board theme, piece set, language), over Akhara's own state (AppController: engines,
// tournament, the akhara run).

import 'dart:io';
import 'dart:ui' show Locale;

import 'package:maharajah_shared_ui/model/app_languages.dart';
import 'package:maharajah_shared_ui/model/app_themes.dart';
import 'package:maharajah_shared_ui/model/appearance_model.dart';
import 'package:maharajah_shared_ui/model/board_themes.dart';
import 'package:maharajah_shared_ui/model/piece_themes.dart';

import '../core/app_controller.dart';
import '../core/settings.dart';

class AppModel extends AppController implements AppearanceModel {
  AppModel(super.settingsFile, super.settings);

  static Future<AppModel> load(File file) async =>
      AppModel(file, await AppSettings.load(file));

  @override
  AppTheme get theme => themeList[themeIndex];

  @override
  int get themeIndex {
    final idx = themeList.indexWhere((t) => t.name == settings.themeName);
    return idx >= 0 ? idx : 0;
  }

  @override
  void setTheme(int index) {
    if (index < 0 || index >= themeList.length) return;
    settings.themeName = themeList[index].name;
    save();
  }

  @override
  BoardTheme get boardTheme => boardThemeList[boardThemeIndex];

  @override
  int get boardThemeIndex {
    final idx = boardThemeList.indexWhere((t) => t.name == settings.boardTheme);
    return idx >= 0 ? idx : 0;
  }

  @override
  void setBoardTheme(int index) {
    if (index < 0 || index >= boardThemeList.length) return;
    settings.boardTheme = boardThemeList[index].name;
    save();
  }

  @override
  String get pieceTheme => pieceThemes[pieceThemeIndex];

  @override
  int get pieceThemeIndex {
    final idx = pieceThemes.indexOf(settings.pieceTheme);
    return idx >= 0 ? idx : 0;
  }

  @override
  void setPieceTheme(int index) {
    if (index < 0 || index >= pieceThemes.length) return;
    settings.pieceTheme = pieceThemes[index];
    save();
  }

  /// The language picked in Settings, or empty to follow the system.
  @override
  String get languageCode => settings.languageCode;

  /// The locale to force on the app, or null to follow the system (also for a
  /// code this build does not offer).
  Locale? get locale => appLanguageCodes.contains(settings.languageCode)
      ? Locale(settings.languageCode)
      : null;

  @override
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

  /// Theme, board, pieces and language back to Maharajah_ui's defaults; engines, the
  /// tournament setup and the akhara path stay.
  Future<void> resetSettingsToDefaults() async {
    settings.themeName = defaultThemeName;
    settings.boardTheme = defaultBoardThemeName;
    settings.pieceTheme = defaultPieceTheme;
    settings.languageCode = '';
    await save();
  }
}
