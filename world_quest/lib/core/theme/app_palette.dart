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

  /// Sage + forest green (Figma: "Botanical").
  static const AppPalette botanical = AppPalette(
    id: 'botanical',
    name: 'Botanical',
    brightness: Brightness.light,
    primary: Color(0xFF2F5D46),
    onPrimary: Color(0xFFFBF8EE),
    background: Color(0xFFFBFAF2),
    surface: Color(0xFFFBFAF2),
    card: Color(0xFFF1F3E4),
    tint: Color(0xFFDCE6D8),
    accent: Color(0xFF8FAE92),
    textStrong: Color(0xFF1F3D2E),
    ink: Color(0xFF26332B),
    textMuted: Color(0xFF66786C),
    gradientStart: Color(0xFF2F5D46),
    gradientEnd: Color(0xFFF1F3E4),
  );

  /// Midnight navy + gold (Figma: "Celestial"). The only dark theme.
  static const AppPalette celestial = AppPalette(
    id: 'celestial',
    name: 'Celestial',
    brightness: Brightness.dark,
    primary: Color(0xFFD9B65D),
    onPrimary: Color(0xFF0F1830),
    background: Color(0xFF0F1830),
    surface: Color(0xFF152042),
    card: Color(0xFF1B2748),
    tint: Color(0xFF243257),
    accent: Color(0xFF9C8650),
    textStrong: Color(0xFFF3E9CC),
    ink: Color(0xFFEDE8DA),
    textMuted: Color(0xFF9AA4BF),
    gradientStart: Color(0xFF2A3B73),
    gradientEnd: Color(0xFF0F1830),
  );

  /// Cobalt + coral on peach (Figma: "Graphic").
  static const AppPalette graphic = AppPalette(
    id: 'graphic',
    name: 'Graphic',
    brightness: Brightness.light,
    primary: Color(0xFF2B4FD0),
    onPrimary: Color(0xFFFFFDFB),
    background: Color(0xFFFFFAF6),
    surface: Color(0xFFFFFDFB),
    card: Color(0xFFFFF1E8),
    tint: Color(0xFFF6DCCB),
    accent: Color(0xFFF08A6A),
    textStrong: Color(0xFF1A2A6C),
    ink: Color(0xFF1B1F3A),
    textMuted: Color(0xFF6B6F8E),
    gradientStart: Color(0xFF2B4FD0),
    gradientEnd: Color(0xFFFBEDE4),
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
