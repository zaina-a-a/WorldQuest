import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app_palette.dart';
import 'app_theme.dart';

/// Holds the selected palette and remembers it between launches.

String cardThemeName(String paletteId) {
  return switch (paletteId) {
    'botanical' => 'Botanical',
    'celestial' => 'Celestial',
    'rose' => 'Rose',
    'sky' => 'Sky',
    _ => 'Rose', // if nothing matches
  };
}

/// pubspec.yaml needs:  shared_preferences: ^2.2.0
class ThemeController extends ChangeNotifier {
  ThemeController._(this._palette);

  static const _key = 'app_palette_id';

  AppPalette _palette;
  AppPalette get palette => _palette;
  ThemeData get themeData => AppTheme.build(_palette);

  /// Call once before runApp (after WidgetsFlutterBinding.ensureInitialized()).
  static Future<ThemeController> load() async {
    final prefs = await SharedPreferences.getInstance();
    return ThemeController._(AppPalette.byId(prefs.getString(_key)));
  }

  Future<void> select(AppPalette palette) async {
    if (palette.id == _palette.id) return;
    _palette = palette;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, palette.id);
  }
}
