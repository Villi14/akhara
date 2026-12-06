import 'package:cupertino_ui/cupertino_ui.dart'
    show GlobalCupertinoLocalizations, LocalizationsDelegate;
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:maharajah_shared_ui/l10n/shared_localizations.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;

import 'app_localizations.dart';

/// The app's localization delegates. Use this, not the generated
/// `AppLocalizations.localizationsDelegates`: Flutter 3.50 gen-l10n still
/// lists the flutter_localizations Material/Cupertino delegates, which the
/// material_ui / cupertino_ui widgets no longer look up.
const List<LocalizationsDelegate<dynamic>> appLocalizationsDelegates = [
  AppLocalizations.delegate,
  SharedLocalizations.delegate,
  GlobalMaterialLocalizations.delegate,
  GlobalCupertinoLocalizations.delegate,
  GlobalWidgetsLocalizations.delegate,
];
