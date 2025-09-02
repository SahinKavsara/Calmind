// lib/app/theme/app_theme.dart
import 'package:flutter/material.dart';

class AppTheme {
  // Renk paleti (senin verdiğin renkler)
  static const Color peach     = Color(0xFFFCD8CD);
  static const Color blushPink = Color(0xFFFEEBF6);
  static const Color lavender  = Color(0xFFEBD6FB);
  static const Color indigo    = Color(0xFF687FE5);
  static const Color lemon     = Color(0xFFFFFACA);
  static const Color sky       = Color(0xFFE7F6FF);

  // Nötr tonlar
  static const Color white     = Color(0xFFFFFFFF);
  static const Color newBlack  = Color(0xFF333333); // yeni siyah
  static const Color black     = Color(0xFF000000);
  static const Color darkBg    = Color(0xFF121212); // background
  static const Color darkSf    = Color(0xFF1E1E1E); // surface
  static const Color dividerLt = Color(0x1F000000); // 12% black
  static const Color dividerDk = Color(0x1FFFFFFF); // 12% white

  // Light ColorScheme (renkler korunur, semantik alanlara yerleştirildi)
  static const ColorScheme lightScheme = ColorScheme(
    brightness: Brightness.light,
    primary: indigo,           // ana vurgu
    onPrimary: white,
    secondary: peach,          // ikincil vurgu
    onSecondary: Color(0xFF3A2E2A),
    tertiary: lavender,        // ek vurgu
    onTertiary: Color(0xFF2D2840),
    error: Color(0xFFE53935),
    onError: white,
    background: white,
    onBackground: Color(0xFF232323),
    surface: white,
    onSurface: Color(0xFF232323),
    surfaceVariant: sky,       // kart/list arka planı için yumuşak alan
    onSurfaceVariant: Color(0xFF424242),
    outline: Color(0xFFBDBDBD),
    inverseSurface: Color(0xFF2E2E2E),
    onInverseSurface: white,
    inversePrimary: Color(0xFF4456B2),
    shadow: Color(0x33000000),
    scrim: Color(0x66000000),
  );

  // Dark ColorScheme (kontrast ve uyum artırılmış; aynı paletten türetildi)
  static const ColorScheme darkScheme = ColorScheme(
    brightness: Brightness.dark,
    primary: indigo,
    onPrimary: white,
    secondary: peach,
    onSecondary: Color(0xFF2B201D),
    tertiary: lavender,
    onTertiary: Color(0xFF1E1A2C),
    error: Color(0xFFE57373),
    onError: black,
    background: darkBg,
    onBackground: white,
    surface: darkSf,
    onSurface: white,
    surfaceVariant: Color(0xFF24262A), // sky'ın koyu karşılığı
    onSurfaceVariant: Color(0xFFCECFD2),
    outline: Color(0xFF666A70),
    inverseSurface: white,
    onInverseSurface: Color(0xFF141414),
    inversePrimary: Color(0xFF9DA9F2),
    shadow: Color(0xB3000000),
    scrim: Color(0x99000000),
  );



  // Ortak bileşen temaları
  static AppBarTheme _appBar(ColorScheme s) => AppBarTheme(
    backgroundColor: s.surface,
    foregroundColor: s.onSurface,
    elevation: 0,
    centerTitle: true,
    iconTheme: IconThemeData(color: s.onSurface, size: 24),
    titleTextStyle: TextStyle(
      color: s.onSurface,
      fontWeight: FontWeight.w600,
      fontSize: 18,
    ),
  );

  static CardTheme _card(ColorScheme s) => CardTheme(
    color: s.surface,
    elevation: 0,
    surfaceTintColor: Colors.transparent,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16),
    ),
    margin: const EdgeInsets.all(8),
  );

  static DividerThemeData _divider(ColorScheme s, {required bool dark}) =>
      DividerThemeData(
        thickness: 1,
        space: 1,
        color: dark ? dividerDk : dividerLt,
      );

  static InputDecorationTheme _input(ColorScheme s) => InputDecorationTheme(
    filled: true,
    fillColor: s.surfaceVariant,
    hintStyle: TextStyle(color: s.onSurfaceVariant),
    labelStyle: TextStyle(color: s.onSurfaceVariant),
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    border: OutlineInputBorder(
      borderSide: BorderSide(color: s.outline),
      borderRadius: BorderRadius.circular(14),
    ),
    enabledBorder: OutlineInputBorder(
      borderSide: BorderSide(color: s.outline),
      borderRadius: BorderRadius.circular(14),
    ),
    focusedBorder: OutlineInputBorder(
      borderSide: BorderSide(color: s.primary, width: 1.4),
      borderRadius: BorderRadius.circular(14),
    ),
    errorBorder: OutlineInputBorder(
      borderSide: BorderSide(color: s.error),
      borderRadius: BorderRadius.circular(14),
    ),
  );

  static ElevatedButtonThemeData _elevated(ColorScheme s) =>
      ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: s.primary,
          foregroundColor: s.onPrimary,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          textStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
        ),
      );

  static OutlinedButtonThemeData _outlined(ColorScheme s) =>
      OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: s.primary,
          side: BorderSide(color: s.primary),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          textStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
        ),
      );

  static TextButtonThemeData _textBtn(ColorScheme s) => TextButtonThemeData(
    style: TextButton.styleFrom(
      foregroundColor: s.primary,
      textStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
    ),
  );

  static BottomNavigationBarThemeData _bottomNav(ColorScheme s) =>
      BottomNavigationBarThemeData(
        backgroundColor: s.surface,
        selectedItemColor: s.primary,
        unselectedItemColor: s.onSurface.withOpacity(0.6),
        type: BottomNavigationBarType.fixed,
        elevation: 0,
        selectedIconTheme: const IconThemeData(size: 26),
        unselectedIconTheme: const IconThemeData(size: 24),
      );

  static ChipThemeData _chip(ColorScheme s) => ChipThemeData(
    backgroundColor: s.surfaceVariant,
    selectedColor: s.primary.withOpacity(0.12),
    labelStyle: TextStyle(color: s.onSurface),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    side: BorderSide(color: s.outline),
  );

  static ListTileThemeData _listTile(ColorScheme s) => ListTileThemeData(
    iconColor: s.onSurface,
    textColor: s.onSurface,
    tileColor: s.surface,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
  );

  // Public ThemeData’lar
  static ThemeData light() {
    final s = lightScheme;
    return ThemeData(
      useMaterial3: true,
      colorScheme: s,
      scaffoldBackgroundColor: s.background,
      appBarTheme: _appBar(s),
      iconTheme: IconThemeData(color: s.onSurface, size: 24),

      cardTheme: _card(s),
      dividerTheme: _divider(s, dark: false),
      inputDecorationTheme: _input(s),
      elevatedButtonTheme: _elevated(s),
      outlinedButtonTheme: _outlined(s),
      textButtonTheme: _textBtn(s),
      bottomNavigationBarTheme: _bottomNav(s),
      chipTheme: _chip(s),
      listTileTheme: _listTile(s),
      dialogTheme: DialogTheme(
        backgroundColor: s.surface,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        titleTextStyle: TextStyle(
          color: s.onSurface,
          fontWeight: FontWeight.w700,
          fontSize: 18,
        ),
        contentTextStyle: TextStyle(color: s.onSurface, fontSize: 14),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: s.onSurface,
        contentTextStyle: TextStyle(color: s.surface),
        actionTextColor: s.tertiary,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      dividerColor: s.outline,
    );
  }

  static ThemeData dark() {
    final s = darkScheme;
    return ThemeData(
      useMaterial3: true,
      colorScheme: s,
      scaffoldBackgroundColor: s.background,
      appBarTheme: _appBar(s),
      iconTheme: IconThemeData(color: s.onSurface, size: 24),
      cardTheme: _card(s),
      dividerTheme: _divider(s, dark: true),
      inputDecorationTheme: _input(s),
      elevatedButtonTheme: _elevated(s),
      outlinedButtonTheme: _outlined(s),
      textButtonTheme: _textBtn(s),
      bottomNavigationBarTheme: _bottomNav(s),
      chipTheme: _chip(s),
      listTileTheme: _listTile(s),
      dialogTheme: DialogTheme(
        backgroundColor: s.surface,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        titleTextStyle: TextStyle(
          color: s.onSurface,
          fontWeight: FontWeight.w700,
          fontSize: 18,
        ),
        contentTextStyle: TextStyle(color: s.onSurface, fontSize: 14),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: s.onSurface,
        contentTextStyle: TextStyle(color: s.surface),
        actionTextColor: s.tertiary,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      dividerColor: s.outline,
    );
  }
}
