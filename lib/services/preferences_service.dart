import 'package:shared_preferences/shared_preferences.dart';

/// Central place for saved settings. Keys stay in one file so nothing overlaps.
class PreferencesService {
  PreferencesService(this._prefs);

  final SharedPreferences _prefs;

  /// Set once from [main] before [runApp]. Splash/onboarding use this so they
  /// never rely on [Provider] lookup (avoids null on some iOS route builds).
  static PreferencesService? _instance;

  static void register(PreferencesService service) {
    _instance = service;
  }

  static PreferencesService get instance {
    final s = _instance;
    if (s == null) {
      throw StateError(
        'PreferencesService not registered. Call PreferencesService.register() from main().',
      );
    }
    return s;
  }

  static const String keyLocale = 'app_locale';
  static const String keyOnboardingComplete = 'onboarding_complete';

  String? get localeCode => _prefs.getString(keyLocale);

  Future<void> setLocaleCode(String code) => _prefs.setString(keyLocale, code);

  Future<void> clearLocale() => _prefs.remove(keyLocale);

  bool get onboardingComplete => _prefs.getBool(keyOnboardingComplete) ?? false;

  Future<void> setOnboardingComplete() =>
      _prefs.setBool(keyOnboardingComplete, true);
}
