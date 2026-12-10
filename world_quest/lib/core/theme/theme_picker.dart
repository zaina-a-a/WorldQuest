import 'package:flutter/material.dart';

import 'app_palette.dart';
import 'app_theme.dart';
import 'theme_controller.dart';

/// Opens the theme chooser as a bottom sheet.
Future<void> showThemePicker(BuildContext context, ThemeController controller) {
  return showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    builder: (_) => ThemePicker(controller: controller),
  );
}

class ThemePicker extends StatelessWidget {
  const ThemePicker({super.key, required this.controller});

  final ThemeController controller;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              AppTheme.space24,
              0,
              AppTheme.space24,
              AppTheme.space24,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Choose a theme',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: AppTheme.space16),
                Wrap(
                  spacing: AppTheme.space12,
                  runSpacing: AppTheme.space12,
                  children: [
                    for (final p in AppPalette.all)
                      _ThemeTile(
                        palette: p,
                        selected: p.id == controller.palette.id,
                        onTap: () => controller.select(p),
                      ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _ThemeTile extends StatelessWidget {
  const _ThemeTile({
    required this.palette,
    required this.selected,
    required this.onTap,
  });

  final AppPalette palette;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final current = context.palette;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
      child: Container(
        width: 140,
        padding: const EdgeInsets.all(AppTheme.space12),
        decoration: BoxDecoration(
          color: palette.background,
          borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
          border: Border.all(
            color: selected ? current.primary : palette.tint,
            width: selected ? 2 : 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                _dot(palette.primary),
                _dot(palette.accent),
                _dot(palette.tint),
                _dot(palette.card),
              ],
            ),
            const SizedBox(height: AppTheme.space8),
            Row(
              children: [
                Expanded(
                  child: Text(
                    palette.name,
                    style: TextStyle(
                      color: palette.textStrong,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                if (selected)
                  Icon(Icons.check_circle, size: 18, color: palette.primary),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _dot(Color c) => Container(
    width: 22,
    height: 22,
    margin: const EdgeInsets.only(right: 4),
    decoration: BoxDecoration(
      color: c,
      shape: BoxShape.circle,
      border: Border.all(color: Colors.black12),
    ),
  );
}
