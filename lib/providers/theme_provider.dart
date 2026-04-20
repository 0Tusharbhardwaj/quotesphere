import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ThemeProvider extends ChangeNotifier {
  bool _isDarkMode = true; // Default dark
  
  // Mix 1: Deep Space
  final Color primaryDark = const Color(0xFF261C2C);
  final Color secondaryDark = const Color(0xFF3E2C41);
  final Color accentDark = const Color(0xFF6E85B2);
  final Color textDark = const Color(0xFFEEEEEE);

  // Mix 2: Atmosphere (Light Variant)
  final Color primaryLight = const Color(0xFFF9FAFB);
  final Color secondaryLight = const Color(0xFF7AA5D2);
  final Color textLight = const Color(0xFF303841);

  bool get isDarkMode => _isDarkMode;

  void toggleTheme() {
    _isDarkMode = !_isDarkMode;
    notifyListeners();
  }

  ThemeData get themeData {
    final colorScheme = _isDarkMode
        ? ColorScheme.dark(
            primary: accentDark,
            secondary: const Color(0xFF5C527F),
            surface: primaryDark,
            background: primaryDark,
            onSurface: textDark,
          )
        : ColorScheme.light(
            primary: secondaryLight,
            secondary: const Color(0xFF47555E),
            surface: primaryLight,
            background: primaryLight,
            onSurface: textLight,
          );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      brightness: _isDarkMode ? Brightness.dark : Brightness.light,
      primaryColor: colorScheme.primary,
      scaffoldBackgroundColor: colorScheme.background,
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        iconTheme: IconThemeData(color: colorScheme.onSurface),
        titleTextStyle: GoogleFonts.poppins(
          color: colorScheme.onSurface,
          fontSize: 20,
          fontWeight: FontWeight.w600,
        ),
      ),
      textTheme: TextTheme(
        displayLarge: GoogleFonts.playfairDisplay(fontSize: 34, fontWeight: FontWeight.bold),
        titleLarge: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.w600),
        bodyLarge: GoogleFonts.playfairDisplay(fontSize: 28, fontStyle: FontStyle.italic, height: 1.4),
        bodyMedium: GoogleFonts.poppins(fontSize: 16),
        labelMedium: GoogleFonts.poppins(fontSize: 14),
      ),
    );
  }
}
