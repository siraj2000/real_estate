import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app/app.dart';
import 'services/preferences_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final prefs = await SharedPreferences.getInstance();
  final preferences = PreferencesService(prefs);
  PreferencesService.register(preferences);

  // First cold start: Poppins loads in the background and text can "jump".
  // Warm start: fonts are cached. Preload here so the first frame matches your theme.
  final baseTheme = ThemeData(useMaterial3: true);
  GoogleFonts.poppinsTextTheme(baseTheme.textTheme);
  try {
    await GoogleFonts.pendingFonts().timeout(const Duration(seconds: 15));
  } catch (_) {
    // Offline or slow network: continue with fallback font for this session.
  }

  runApp(RealEstateApp(preferences: preferences));
}
