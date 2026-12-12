import 'package:flutter/material.dart';
import 'package:world_quest/core/theme/app_palette.dart';

import '../../../../core/theme/app_theme.dart';

class ProfileBackground extends StatelessWidget {
  const ProfileBackground({super.key});

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Stack(
      fit: StackFit.expand,
      children: [
        ClipRRect(
          borderRadius: const BorderRadius.only(
            bottomLeft: Radius.circular(AppTheme.radiusLarge),
            bottomRight: Radius.circular(AppTheme.radiusLarge),
          ),
          child: Image.asset(
            'assets/images/first_principles_bg.png',
            width: double.infinity,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return ColoredBox(color: palette.background);
            },
          ),
        ),

        ClipRRect(
          borderRadius: const BorderRadius.only(
            bottomLeft: Radius.circular(AppTheme.radiusLarge),
            bottomRight: Radius.circular(AppTheme.radiusLarge),
          ),
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: AppTheme.backgroundGradient(palette),
            ),
          ),
        ),
      ],
    );
  }
}
