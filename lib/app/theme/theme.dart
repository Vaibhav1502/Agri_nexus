import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // 🎨 SHARED PALETTE
  static const Color deepGreen = Color(0xFF1A4D2E);   // Brand Dark
  static const Color vibrantGreen = Color(0xFF4CAF50); // Brand Primary
  static const Color harvestGold = Color(0xFFFFC107); // Accents

  // ☀️ LIGHT PALETTE
  static const Color lightBg = Color(0xFFF4F7F5);
  static const Color lightSurface = Color(0xFFFFFFFF);

  // 🌙 DARK PALETTE "Midnight Forest"
  static const Color darkBg = Color(0xFF121914);      // Very deep green-black
  static const Color darkSurface = Color(0xFF1E2822); // Slightly lighter charcoal-green
  static const Color darkText = Color(0xFFECF2F0);    // "Moonlight" White (Soft)
  static const Color darkAccent = Color(0xFF81C784);  // Lighter Green for dark mode contrast

  // ===========================================================================
  // ☀️ LIGHT THEME
  // ===========================================================================
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    
    colorScheme: ColorScheme.fromSeed(
      seedColor: deepGreen,
      primary: deepGreen,
      secondary: vibrantGreen,
      tertiary: harvestGold,
      background: lightBg,
      surface: lightSurface,
      brightness: Brightness.light,
    ),

    scaffoldBackgroundColor: lightBg,

    textTheme: GoogleFonts.poppinsTextTheme().copyWith(
      displayLarge: GoogleFonts.poppins(color: deepGreen, fontWeight: FontWeight.bold),
      titleLarge: GoogleFonts.poppins(color: deepGreen, fontWeight: FontWeight.w600),
      bodyLarge: GoogleFonts.poppins(color: Colors.blueGrey.shade900),
      bodyMedium: GoogleFonts.poppins(color: Colors.blueGrey.shade700),
    ),

    appBarTheme: AppBarTheme(
      backgroundColor: lightBg,
      foregroundColor: deepGreen,
      elevation: 0,
      centerTitle: true,
      iconTheme: const IconThemeData(color: deepGreen),
      titleTextStyle: GoogleFonts.poppins(
        fontWeight: FontWeight.bold,
        fontSize: 22,
        color: deepGreen,
      ),
    ),

    cardTheme: CardThemeData(
      color: lightSurface,
      shadowColor: deepGreen.withOpacity(0.1),
      elevation: 6,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
    ),

    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: lightSurface,
      contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(30), borderSide: BorderSide.none),
      enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(30), borderSide: BorderSide(color: Colors.grey.shade200)),
      focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(30), borderSide: const BorderSide(color: vibrantGreen, width: 1.5)),
      labelStyle: const TextStyle(color: Colors.grey),
      prefixIconColor: deepGreen,
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: deepGreen, 
        foregroundColor: Colors.white, 
        minimumSize: const Size(double.infinity, 56), 
        elevation: 10, 
        shadowColor: vibrantGreen.withOpacity(0.5), 
        padding: const EdgeInsets.symmetric(vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        textStyle: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w600, letterSpacing: 1.2),
      ),
    ),

    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: vibrantGreen,
      foregroundColor: Colors.white,
      elevation: 10,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),
    
    listTileTheme: ListTileThemeData(
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      tileColor: lightSurface,
      textColor: Colors.blueGrey.shade800,
      iconColor: vibrantGreen,
    ),
  );

  // ===========================================================================
  // 🌙 DARK THEME
  // ===========================================================================
  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,

    colorScheme: ColorScheme.fromSeed(
      seedColor: deepGreen,
      primary: darkAccent, // Lighter green for visibility
      secondary: vibrantGreen,
      tertiary: harvestGold,
      background: darkBg,
      surface: darkSurface,
      brightness: Brightness.dark,
    ),

    scaffoldBackgroundColor: darkBg,

    // ✍️ TYPOGRAPHY (Adjusted for Dark Mode)
    textTheme: GoogleFonts.poppinsTextTheme(ThemeData.dark().textTheme).copyWith(
      displayLarge: GoogleFonts.poppins(color: darkText, fontWeight: FontWeight.bold),
      titleLarge: GoogleFonts.poppins(color: darkText, fontWeight: FontWeight.w600),
      // Lighter text for readability on dark backgrounds
      bodyLarge: GoogleFonts.poppins(color: Colors.grey.shade300),
      bodyMedium: GoogleFonts.poppins(color: Colors.grey.shade400),
    ),

    // 📱 APP BAR
    appBarTheme: AppBarTheme(
      backgroundColor: darkBg,
      foregroundColor: darkText, // Light text
      elevation: 0,
      centerTitle: true,
      iconTheme: const IconThemeData(color: darkAccent), // Pastel green icons
      titleTextStyle: GoogleFonts.poppins(
        fontWeight: FontWeight.bold,
        fontSize: 22,
        color: darkText,
      ),
    ),

    // 📦 CARDS
    cardTheme: CardThemeData(
      color: darkSurface, // Dark Charcoal-Green
      shadowColor: Colors.black.withOpacity(0.4), // Darker shadows
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
    ),

    // 📝 INPUT FIELDS
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: darkSurface,
      contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(30), borderSide: BorderSide.none),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(30), 
        borderSide: BorderSide(color: Colors.white.withOpacity(0.1)), // Subtle border
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(30), 
        borderSide: const BorderSide(color: darkAccent, width: 1.5), // Glow effect
      ),
      labelStyle: TextStyle(color: Colors.grey.shade500),
      hintStyle: TextStyle(color: Colors.grey.shade600),
      prefixIconColor: darkAccent,
    ),

    // 🔘 BUTTONS (Pop against the dark)
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        // Using Vibrant Green instead of Deep Green so it's visible
        backgroundColor: vibrantGreen, 
        foregroundColor: Colors.white,
        minimumSize: const Size(double.infinity, 56),
        elevation: 4,
        shadowColor: vibrantGreen.withOpacity(0.3), // Glowing effect
        padding: const EdgeInsets.symmetric(vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        textStyle: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w600, letterSpacing: 1.2),
      ),
    ),

    // ⏺️ FLOATING ACTION BUTTON
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: darkAccent, // Pastel Green
      foregroundColor: deepGreen, // Dark Icon
      elevation: 8,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),

    // 📋 LIST TILES
    listTileTheme: ListTileThemeData(
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      tileColor: darkSurface,
      textColor: darkText,
      iconColor: darkAccent,
    ),
    
    // 🎨 ICON THEME
    iconTheme: const IconThemeData(color: darkAccent),
  );
}