import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_palette.dart';

class AppTheme {
  AppTheme._();

  // SPACING
  static const double space4 = 4;
  static const double space8 = 8;
  static const double space12 = 12;
  static const double space16 = 16;
  static const double space24 = 24;
  static const double space32 = 32;
  static const double space48 = 48;

  // PADDING
  static const EdgeInsets screenPadding = EdgeInsets.symmetric(
    horizontal: space24,
  );

  static const EdgeInsets cardPadding = EdgeInsets.all(space16);

  // RADIUS
  static const double radiusSmall = 12;
  static const double radiusMedium = 20;
  static const double radiusLarge = 24;

  // SHAPES
  static RoundedRectangleBorder get smallShape =>
      RoundedRectangleBorder(borderRadius: BorderRadius.circular(radiusSmall));

  static RoundedRectangleBorder get largeShape =>
      RoundedRectangleBorder(borderRadius: BorderRadius.circular(radiusLarge));

  // BACKGROUND GRADIENT (palette-aware)
  // Usage: AppTheme.backgroundGradient(context.palette)
  static LinearGradient backgroundGradient(AppPalette p) => LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      p.gradientStart.withValues(alpha: 0.5),
      p.gradientEnd.withValues(alpha: 0.52),
      p.gradientEnd,
    ],
    stops: const [0.0, 0.65, 1.00],
  );

  // HANDWRITTEN ACCENT (palette-aware)
  static TextStyle handwrittenAccent(AppPalette p) => GoogleFonts.courgette(
    fontSize: 34,
    fontWeight: FontWeight.w600,
    color: p.primary,
    height: 1.1,
  );

  // TYPOGRAPHY
  static TextTheme _textTheme(AppPalette p) {
    final base = GoogleFonts.latoTextTheme(
      p.brightness == Brightness.dark
          ? ThemeData.dark().textTheme
          : ThemeData.light().textTheme,
    );

    return base.copyWith(
      // DISPLAY
      displayLarge: GoogleFonts.aBeeZee(
        fontSize: 36,
        fontWeight: FontWeight.w400,
        color: p.textStrong,
        height: 1.15,
      ),
      displayMedium: GoogleFonts.aboreto(
        fontSize: 32,
        fontWeight: FontWeight.w400,
        color: p.textStrong,
      ),

      // HEADINGS
      headlineLarge: GoogleFonts.aboreto(fontSize: 30, color: p.textStrong),
      headlineMedium: GoogleFonts.aboreto(fontSize: 28, color: p.textStrong),
      headlineSmall: GoogleFonts.aboreto(fontSize: 24, color: p.textStrong),

      // TITLES
      titleLarge: GoogleFonts.lato(
        fontSize: 20,
        fontWeight: FontWeight.w700,
        color: p.ink,
      ),
      titleMedium: GoogleFonts.lato(
        fontSize: 16,
        fontWeight: FontWeight.w700,
        color: p.ink,
      ),
      titleSmall: GoogleFonts.lato(
        fontSize: 14,
        fontWeight: FontWeight.w700,
        color: p.ink,
      ),

      // BODY
      bodyLarge: GoogleFonts.lato(fontSize: 16, color: p.ink, height: 1.5),
      bodyMedium: GoogleFonts.lato(
        fontSize: 14,
        color: p.textMuted,
        height: 1.5,
      ),
      bodySmall: GoogleFonts.lato(
        fontSize: 12,
        color: p.textMuted,
        height: 1.4,
      ),

      // LABELS
      labelLarge: GoogleFonts.lato(
        fontSize: 14,
        fontWeight: FontWeight.w700,
        color: p.primary,
      ),
      labelMedium: GoogleFonts.lato(
        fontSize: 12,
        fontWeight: FontWeight.w700,
        color: p.primary,
      ),
      labelSmall: GoogleFonts.lato(
        fontSize: 11,
        fontWeight: FontWeight.w700,
        letterSpacing: 1.2,
        color: p.textMuted,
      ),
    );
  }

  // COLOR SCHEME
  static ColorScheme _colorScheme(AppPalette p) {
    final isDark = p.brightness == Brightness.dark;
    final base = isDark ? const ColorScheme.dark() : const ColorScheme.light();
    return base.copyWith(
      primary: p.primary,
      onPrimary: p.onPrimary,
      primaryContainer: p.tint,
      onPrimaryContainer: p.textStrong,
      secondary: p.accent,
      onSecondary: p.onPrimary,
      surface: p.surface,
      onSurface: p.ink,
      surfaceContainerHighest: p.tint,
      onSurfaceVariant: p.textMuted,
      outline: p.accent,
      outlineVariant: p.tint,
    );
  }

  // INPUT DECORATION - TEXT FIELDS
  static InputDecorationTheme _inputTheme(AppPalette p) => InputDecorationTheme(
    filled: true,
    fillColor: p.surface,
    contentPadding: const EdgeInsets.symmetric(
      horizontal: space16,
      vertical: space16,
    ),
    hintStyle: GoogleFonts.lato(color: p.textMuted, fontSize: 14),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(radiusSmall),
      borderSide: BorderSide(color: p.tint),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(radiusSmall),
      borderSide: BorderSide(color: p.tint),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(radiusSmall),
      borderSide: BorderSide(color: p.primary, width: 1.5),
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(radiusSmall),
      borderSide: const BorderSide(color: Colors.redAccent),
    ),
    focusedErrorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(radiusSmall),
      borderSide: const BorderSide(color: Colors.redAccent, width: 1.5),
    ),
  );

  // DROPDOWN INPUT DECORATION
  static InputDecorationTheme dropdownInputTheme(AppPalette p) =>
      InputDecorationTheme(
        filled: true,
        fillColor: p.surface,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: space16,
          vertical: space16,
        ),
        hintStyle: GoogleFonts.lato(color: p.textMuted, fontSize: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusSmall),
          borderSide: BorderSide(color: p.tint),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusSmall),
          borderSide: BorderSide(color: p.tint, width: 1.5),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusSmall),
          borderSide: BorderSide(color: p.primary, width: 2),
        ),
      );

  // MAIN THEME BUILDER
  static ThemeData build(AppPalette p) {
    return ThemeData(
      useMaterial3: true,
      brightness: p.brightness,
      scaffoldBackgroundColor: p.background,
      colorScheme: _colorScheme(p),
      textTheme: _textTheme(p),
      extensions: [p],

      // APP BAR
      appBarTheme: AppBarTheme(
        backgroundColor: p.background,
        foregroundColor: p.textStrong,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: GoogleFonts.aboreto(
          fontSize: 24,
          fontWeight: FontWeight.w400,
          color: p.textStrong,
        ),
      ),

      // CARDS
      cardTheme: CardThemeData(
        color: p.card,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusLarge),
          side: BorderSide(color: p.tint, width: 1),
        ),
      ),

      // ELEVATED BUTTONS
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: p.primary,
          foregroundColor: p.onPrimary,
          elevation: 0,
          padding: const EdgeInsets.symmetric(
            horizontal: space24,
            vertical: space16,
          ),
          shape: smallShape,
          textStyle: GoogleFonts.lato(
            fontSize: 17,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),

      // OUTLINED BUTTONS
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: p.primary,
          side: BorderSide(color: p.accent, width: 1.5),
          padding: const EdgeInsets.symmetric(
            horizontal: space24,
            vertical: space16,
          ),
          shape: smallShape,
          textStyle: GoogleFonts.lato(
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),

      // TEXT BUTTONS
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: p.primary,
          textStyle: GoogleFonts.lato(fontWeight: FontWeight.w700),
        ),
      ),

      // CHIPS
      chipTheme: ChipThemeData(
        backgroundColor: p.tint,
        selectedColor: p.primary,
        labelStyle: GoogleFonts.lato(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          color: p.textStrong,
        ),
        secondaryLabelStyle: GoogleFonts.lato(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          color: p.onPrimary,
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: space12,
          vertical: space4,
        ),
        shape: smallShape.copyWith(side: BorderSide.none),
      ),

      // INPUTS
      inputDecorationTheme: _inputTheme(p),

      // BOTTOM SHEETS
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: p.card,
        surfaceTintColor: Colors.transparent,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(radiusLarge),
          ),
        ),
      ),

      // DIALOGS
      dialogTheme: DialogThemeData(
        backgroundColor: p.card,
        surfaceTintColor: Colors.transparent,
        shape: largeShape,
      ),

      // DIVIDERS
      dividerTheme: DividerThemeData(
        color: p.tint,
        thickness: 1,
        space: space24,
      ),

      // ICONS
      iconTheme: IconThemeData(color: p.textMuted, size: 22),

      // FLOATING ACTION BUTTON
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: p.primary,
        foregroundColor: p.onPrimary,
        elevation: 0,
      ),

      // PROGRESS INDICATORS
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: p.primary,
        linearTrackColor: p.tint,
      ),
    );
  }

  /// Kept so existing `AppTheme.lightTheme` call sites still compile.
  static ThemeData get lightTheme => build(AppPalette.rose);
}
