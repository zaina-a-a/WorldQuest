import 'package:flutter/material.dart';

import 'app_colors.dart';

/// One selectable look for the app. Every colour AppTheme used to read from
/// AppColors now comes from here, so adding a theme = adding one palette.
///
/// Also a ThemeExtension, so widgets can read it with
/// `Theme.of(context).extension<AppPalette>()!` (or `context.palette`)
/// and theme switches animate smoothly.
@immutable
class AppPalette extends ThemeExtension<AppPalette> {
  const AppPalette({
    required this.id,
    required this.name,
    required this.brightness,
    required this.primary, // was mulberry
    required this.onPrimary,
    required this.background, // scaffold / app bar
    required this.surface, // inputs, FAB foreground
    required this.card, // cards, sheets, dialogs
    required this.tint, // was rosewater: chips, borders, dividers
    required this.accent, // was dustyRose: outlines, secondary
    required this.textStrong, // was deepPlum: headings
    required this.ink, // body / titles
    required this.textMuted, // was mutedPlum
    required this.gradientStart, // top of background gradient
    required this.gradientEnd, // bottom of background gradient
  });

  final String id;
  final String name;
  final Brightness brightness;
  final Color primary;
  final Color onPrimary;
  final Color background;
  final Color surface;
  final Color card;
  final Color tint;
  final Color accent;
  final Color textStrong;
  final Color ink;
  final Color textMuted;
  final Color gradientStart;
  final Color gradientEnd;

  // ---------------------------------------------------------------------
  // THEMES
  // ---------------------------------------------------------------------

  /// Your current look, still driven by AppColors so nothing changes.
  static const AppPalette rose = AppPalette(
    id: 'rose',
    name: 'Rose',
    brightness: Brightness.light,
    primary: AppColorsRose.mulberry,
    onPrimary: AppColorsRose.ivory,
    background: AppColorsRose.ivory,
    surface: AppColorsRose.ivory,
    card: AppColorsRose.champagne,
    tint: AppColorsRose.rosewater,
    accent: AppColorsRose.dustyRose,
    textStrong: AppColorsRose.deepPlum,
    ink: AppColorsRose.ink,
    textMuted: AppColorsRose.mutedPlum,
    gradientStart: AppColorsRose.mulberry,
    gradientEnd: AppColorsRose.cream,
  );

  /// Muted sage, eucalyptus and warm ivory.
  static const AppPalette botanical = AppPalette(
    id: 'botanical',
    name: 'Botanical',
    brightness: Brightness.light,

    primary: Color(0xFF526B58),
    onPrimary: Color(0xFFFFFFFF),

    background: Color(0xFFF4F5EF),
    surface: Color(0xFFFAFAF6),
    card: Color(0xFFE8ECE2),

    tint: Color(0xFFD8E0D4),
    accent: Color(0xFF879985),

    textStrong: Color(0xFF263B2D),
    ink: Color(0xFF344238),
    textMuted: Color(0xFF59675D),

    gradientStart: Color(0xFF526B58),
    gradientEnd: Color(0xFFE8ECE2),
  );

  /// Midnight charcoal with a subtle lavender atmosphere.
  static const AppPalette celestial = AppPalette(
    id: 'celestial',
    name: 'Celestial',
    brightness: Brightness.dark,

    primary: Color(0xFFB9B5E5),
    onPrimary: Color(0xFF171727),

    background: Color(0xFF11131D),
    surface: Color(0xFF1A1C29),
    card: Color(0xFF222536),

    tint: Color(0xFF34364A),
    accent: Color(0xFFA9A6D5),

    textStrong: Color(0xFFE8E4FF),
    ink: Color(0xFFE6E4F0),
    textMuted: Color(0xFFB0AEC4),

    gradientStart: Color(0xFF292A40),
    gradientEnd: Color(0xFF11131D),
  );

  /// Soft sky blue, misty blue-grey and cool white.
  static const AppPalette graphic = AppPalette(
    id: 'graphic',
    name: 'Sky',
    brightness: Brightness.light,

    primary: Color(0xFF526F88),
    onPrimary: Color(0xFFFFFFFF),

    background: Color(0xFFF1F5F8),
    surface: Color(0xFFFAFCFE),
    card: Color(0xFFE5EDF3),

    tint: Color(0xFFD3E1EB),
    accent: Color(0xFF829DB2),

    textStrong: Color(0xFF293F52),
    ink: Color(0xFF354B5D),
    textMuted: Color(0xFF586F80),

    gradientStart: Color(0xFF829DB2),
    gradientEnd: Color(0xFFF1F5F8),
  );

  /// Order here = order in the picker.
  static const List<AppPalette> all = [rose, botanical, celestial, graphic];

  static AppPalette byId(String? id) =>
      all.firstWhere((p) => p.id == id, orElse: () => rose);

  // ---------------------------------------------------------------------
  // ThemeExtension plumbing
  // ---------------------------------------------------------------------

  @override
  AppPalette copyWith({
    Color? primary,
    Color? onPrimary,
    Color? background,
    Color? surface,
    Color? card,
    Color? tint,
    Color? accent,
    Color? textStrong,
    Color? ink,
    Color? textMuted,
    Color? gradientStart,
    Color? gradientEnd,
  }) {
    return AppPalette(
      id: id,
      name: name,
      brightness: brightness,
      primary: primary ?? this.primary,
      onPrimary: onPrimary ?? this.onPrimary,
      background: background ?? this.background,
      surface: surface ?? this.surface,
      card: card ?? this.card,
      tint: tint ?? this.tint,
      accent: accent ?? this.accent,
      textStrong: textStrong ?? this.textStrong,
      ink: ink ?? this.ink,
      textMuted: textMuted ?? this.textMuted,
      gradientStart: gradientStart ?? this.gradientStart,
      gradientEnd: gradientEnd ?? this.gradientEnd,
    );
  }

  @override
  AppPalette lerp(ThemeExtension<AppPalette>? other, double t) {
    if (other is! AppPalette) return this;
    Color l(Color a, Color b) => Color.lerp(a, b, t)!;
    final next = t < 0.5 ? this : other;
    return AppPalette(
      id: next.id,
      name: next.name,
      brightness: next.brightness,
      primary: l(primary, other.primary),
      onPrimary: l(onPrimary, other.onPrimary),
      background: l(background, other.background),
      surface: l(surface, other.surface),
      card: l(card, other.card),
      tint: l(tint, other.tint),
      accent: l(accent, other.accent),
      textStrong: l(textStrong, other.textStrong),
      ink: l(ink, other.ink),
      textMuted: l(textMuted, other.textMuted),
      gradientStart: l(gradientStart, other.gradientStart),
      gradientEnd: l(gradientEnd, other.gradientEnd),
    );
  }
}

extension AppPaletteContext on BuildContext {
  AppPalette get palette =>
      Theme.of(this).extension<AppPalette>() ?? AppPalette.rose;
}
