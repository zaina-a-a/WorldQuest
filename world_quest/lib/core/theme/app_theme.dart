import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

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

  // BACKGROUND GRADIENT
  static LinearGradient get backgroundGradient => LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      AppColors.mulberry.withValues(alpha: 0.5),
      AppColors.cream.withValues(alpha: 0.52),
      AppColors.cream,
    ],
    stops: const [0.0, 0.65, 1.00],
  );

  // TYPOGRAPHY
  static TextStyle get handwrittenAccent => GoogleFonts.jimNightshade(
    fontSize: 34,
    fontWeight: FontWeight.w600,
    color: AppColors.mulberry,
    height: 1.1,
  );

  static TextTheme get _textTheme {
    final base = GoogleFonts.latoTextTheme(ThemeData.light().textTheme);

    return base.copyWith(
      // DISPLAY
      displayLarge: GoogleFonts.aBeeZee(
        fontSize: 36,
        fontWeight: FontWeight.w400,
        color: AppColors.deepPlum,
        height: 1.15,
      ),

      displayMedium: GoogleFonts.aboreto(
        fontSize: 32,
        fontWeight: FontWeight.w400,
        color: AppColors.deepPlum,
      ),

      // HEADINGS
      headlineLarge: GoogleFonts.aboreto(
        fontSize: 30,
        color: AppColors.deepPlum,
      ),

      headlineMedium: GoogleFonts.aboreto(
        fontSize: 28,
        color: AppColors.deepPlum,
      ),

      headlineSmall: GoogleFonts.aboreto(
        fontSize: 24,
        color: AppColors.deepPlum,
      ),

      // TITLES
      titleLarge: GoogleFonts.lato(
        fontSize: 20,
        fontWeight: FontWeight.w700,
        color: AppColors.ink,
      ),

      titleMedium: GoogleFonts.lato(
        fontSize: 16,
        fontWeight: FontWeight.w700,
        color: AppColors.ink,
      ),

      titleSmall: GoogleFonts.lato(
        fontSize: 14,
        fontWeight: FontWeight.w700,
        color: AppColors.ink,
      ),

      // BODY
      bodyLarge: GoogleFonts.lato(
        fontSize: 16,
        color: AppColors.ink,
        height: 1.5,
      ),

      bodyMedium: GoogleFonts.lato(
        fontSize: 14,
        color: AppColors.mutedPlum,
        height: 1.5,
      ),

      bodySmall: GoogleFonts.lato(
        fontSize: 12,
        color: AppColors.mutedPlum,
        height: 1.4,
      ),

      // LABELS
      labelLarge: GoogleFonts.lato(
        fontSize: 14,
        fontWeight: FontWeight.w700,
        color: AppColors.mulberry,
      ),

      labelMedium: GoogleFonts.lato(
        fontSize: 12,
        fontWeight: FontWeight.w700,
        color: AppColors.mulberry,
      ),

      labelSmall: GoogleFonts.lato(
        fontSize: 11,
        fontWeight: FontWeight.w700,
        letterSpacing: 1.2,
        color: AppColors.mutedPlum,
      ),
    );
  }

  // COLOR SCHEME
  static const ColorScheme _colorScheme = ColorScheme.light(
    primary: AppColors.mulberry,
    onPrimary: AppColors.ivory,
    primaryContainer: AppColors.rosewater,
    onPrimaryContainer: AppColors.deepPlum,
    secondary: AppColors.dustyRose,
    onSecondary: AppColors.ivory,
    surface: AppColors.ivory,
    onSurface: AppColors.ink,
    surfaceContainerHighest: AppColors.rosewater,
    onSurfaceVariant: AppColors.mutedPlum,
    outline: AppColors.dustyRose,
    outlineVariant: AppColors.rosewater,
  );

  // INPUT DECORATION - TEXT FIELDS
  static InputDecorationTheme get _inputTheme => InputDecorationTheme(
    filled: true,
    fillColor: AppColors.ivory,

    contentPadding: const EdgeInsets.symmetric(
      horizontal: space16,
      vertical: space16,
    ),

    hintStyle: GoogleFonts.lato(color: AppColors.mutedPlum, fontSize: 14),

    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(radiusSmall),
      borderSide: const BorderSide(color: AppColors.rosewater),
    ),

    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(radiusSmall),
      borderSide: const BorderSide(color: AppColors.rosewater),
    ),

    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(radiusSmall),
      borderSide: const BorderSide(color: AppColors.mulberry, width: 1.5),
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
  static InputDecorationTheme get dropdownInputTheme => InputDecorationTheme(
    filled: true,
    fillColor: AppColors.ivory,

    contentPadding: const EdgeInsets.symmetric(
      horizontal: space16,
      vertical: space16,
    ),

    hintStyle: GoogleFonts.lato(color: AppColors.mutedPlum, fontSize: 14),

    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(radiusSmall),
      borderSide: const BorderSide(color: AppColors.rosewater),
    ),

    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(radiusSmall),
      borderSide: const BorderSide(color: AppColors.rosewater, width: 1.5),
    ),

    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(radiusSmall),
      borderSide: const BorderSide(color: AppColors.mulberry, width: 2),
    ),
  );

  // MAIN THEME
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,

      scaffoldBackgroundColor: AppColors.ivory,

      colorScheme: _colorScheme,
      textTheme: _textTheme,

      // APP BAR
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.ivory,
        foregroundColor: AppColors.deepPlum,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: GoogleFonts.aboreto(
          fontSize: 24,
          fontWeight: FontWeight.w400,
          color: AppColors.deepPlum,
        ),
      ),

      // CARDS
      cardTheme: CardThemeData(
        color: AppColors.champagne,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusLarge),
          side: const BorderSide(color: AppColors.rosewater, width: 1),
        ),
      ),

      // ELEVATED BUTTONS
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.mulberry,
          foregroundColor: AppColors.champagne,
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
          foregroundColor: AppColors.mulberry,
          side: const BorderSide(color: AppColors.dustyRose, width: 1.5),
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
          foregroundColor: AppColors.mulberry,
          textStyle: GoogleFonts.lato(fontWeight: FontWeight.w700),
        ),
      ),

      // CHIPS
      chipTheme: ChipThemeData(
        backgroundColor: AppColors.rosewater,
        selectedColor: AppColors.mulberry,
        labelStyle: GoogleFonts.lato(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          color: AppColors.deepPlum,
        ),
        secondaryLabelStyle: GoogleFonts.lato(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          color: AppColors.champagne,
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: space12,
          vertical: space4,
        ),
        shape: smallShape.copyWith(side: BorderSide.none),
      ),

      // INPUTS
      inputDecorationTheme: _inputTheme,

      // BOTTOM SHEETS
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: AppColors.champagne,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(radiusLarge),
          ),
        ),
      ),

      // DIALOGS
      dialogTheme: DialogThemeData(
        backgroundColor: AppColors.champagne,
        surfaceTintColor: Colors.transparent,
        shape: largeShape,
      ),

      // DIVIDERS
      dividerTheme: const DividerThemeData(
        color: AppColors.rosewater,
        thickness: 1,
        space: space24,
      ),

      // ICONS
      iconTheme: const IconThemeData(color: AppColors.mutedPlum, size: 22),

      // FLOATING ACTION BUTTON
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: AppColors.mulberry,
        foregroundColor: AppColors.ivory,
        elevation: 0,
      ),

      // PROGRESS INDICATORS
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: AppColors.mulberry,
        linearTrackColor: AppColors.rosewater,
      ),
    );
  }
}
