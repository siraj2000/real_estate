import 'package:flutter/material.dart';

import '../services/preferences_service.dart';

class LocaleProvider extends ChangeNotifier {
  LocaleProvider(this._preferences) {
    final code = _preferences.localeCode;
    if (code == 'en') {
      locale = const Locale('en');
    } else if (code == 'ar') {
      locale = const Locale('ar');
    }
  }

  final PreferencesService _preferences;
  Locale? locale;

  Future<void> setEnglish() async {
    locale = const Locale('en');
    notifyListeners();
    await _preferences.setLocaleCode('en');
  }

  Future<void> setArabic() async {
    locale = const Locale('ar');
    notifyListeners();
    await _preferences.setLocaleCode('ar');
  }

  Future<void> setLocale(Locale? value) async {
    locale = value;
    notifyListeners();
    if (value == null) {
      await _preferences.clearLocale();
    } else {
      await _preferences.setLocaleCode(value.languageCode);
    }
  }
}
