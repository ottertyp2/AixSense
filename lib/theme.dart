import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AixSenseTheme {
  static const Color background = Color(0xFF24293E);
  static const Color accent = Color(0xFF8EBBFF);
  static const Color text = Color(0xFFF4F5FC);
  static const Color secondary = Color(0xFFCCCCCC);
  static const Color cardBackground = Color(0xFF2D334C);
  static const Color alertCoral = Color(0xFFFF5A5F);

  static final ThemeData darkTheme = ThemeData(
    primaryColor: accent,
    scaffoldBackgroundColor: background,
    brightness: Brightness.dark,
    colorScheme: const ColorScheme.dark(
      primary: accent,
      secondary: secondary,
      surface: cardBackground,
      background: background,
      error: alertCoral,
      onPrimary: background,
      onSecondary: background,
      onSurface: text,
      onBackground: text,
      onError: text,
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: background,
      elevation: 0,
      iconTheme: const IconThemeData(color: text),
      titleTextStyle: GoogleFonts.sora(
        color: text,
        fontSize: 22,
        fontWeight: FontWeight.bold,
      ),
    ),
    textTheme: TextTheme(
      displayLarge: GoogleFonts.sora(fontSize: 34, fontWeight: FontWeight.bold, color: text),
      displayMedium: GoogleFonts.sora(fontSize: 28, fontWeight: FontWeight.bold, color: text),
      headlineMedium: GoogleFonts.sora(fontSize: 24, fontWeight: FontWeight.w600, color: text),
      headlineSmall: GoogleFonts.sora(fontSize: 22, fontWeight: FontWeight.w600, color: text),
      titleLarge: GoogleFonts.sora(fontSize: 20, fontWeight: FontWeight.w600, color: text),
      titleMedium: GoogleFonts.sora(fontSize: 16, fontWeight: FontWeight.w600, color: text),
      bodyLarge: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.normal, color: text),
      bodyMedium: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.normal, color: text.withOpacity(0.8)),
      bodySmall: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.normal, color: text.withOpacity(0.7)),
      labelLarge: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: background),
      labelSmall: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w500, color: text),
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: cardBackground,
      selectedItemColor: accent,
      unselectedItemColor: secondary,
      type: BottomNavigationBarType.fixed,
      elevation: 2.0,
      selectedLabelStyle: GoogleFonts.inter(fontWeight: FontWeight.w600),
      unselectedLabelStyle: GoogleFonts.inter(),
    ),
    cardTheme: CardThemeData(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.0),
      ),
      color: cardBackground,
    ),
    chipTheme: ChipThemeData(
      backgroundColor: accent.withOpacity(0.1),
      labelStyle: GoogleFonts.inter(color: accent, fontWeight: FontWeight.w600),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      side: BorderSide.none,
    ),
    useMaterial3: true,
  );
}