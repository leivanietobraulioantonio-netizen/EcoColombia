import 'package:flutter/material.dart';

/// ============================================================
/// ARCHIVO: lib/theme/app_theme.dart
/// QUÉ HACE: Centraliza los colores, tipografías y estilos de
/// toda la aplicación para mantener consistencia visual.
/// CÓMO SE CONECTA: Se importa en main.dart y se asigna al
/// MaterialApp mediante `theme: AppTheme.lightTheme`.
/// ============================================================
class AppTheme {
  // Paleta inspirada en la naturaleza colombiana:
  // verde selva, azul río/cielo y amarillo tierra cafetera.
  static const Color primaryGreen = Color(0xFF1B7A43);
  static const Color darkGreen = Color(0xFF0F4C2C);
  static const Color lightGreen = Color(0xFFE7F5EC);
  static const Color skyBlue = Color(0xFF1E88E5);
  static const Color earthYellow = Color(0xFFF2A93B);
  static const Color alertRed = Color(0xFFE53935);
  static const Color backgroundGray = Color(0xFFF6F8F7);
  static const Color textDark = Color(0xFF1C1C1C);

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: backgroundGray,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryGreen,
        primary: primaryGreen,
        secondary: skyBlue,
        tertiary: earthYellow,
        error: alertRed,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: primaryGreen,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
      cardTheme: CardThemeData(
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryGreen,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          textStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        selectedItemColor: primaryGreen,
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        elevation: 10,
      ),
      textTheme: const TextTheme(
        headlineSmall: TextStyle(fontWeight: FontWeight.bold, color: textDark),
        titleMedium: TextStyle(fontWeight: FontWeight.w600, color: textDark),
        bodyMedium: TextStyle(color: textDark),
      ),
    );
  }
}
