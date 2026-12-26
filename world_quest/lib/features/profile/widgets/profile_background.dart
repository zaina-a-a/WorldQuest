import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:world_quest/core/providers/profile_provider.dart';
import 'package:world_quest/core/theme/app_palette.dart';
import 'package:world_quest/core/theme/theme_controller.dart';

import '../../../../core/theme/app_theme.dart';

class ProfileBackground extends StatelessWidget {
  const ProfileBackground({super.key});

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final card = context.watch<ProfileProvider>().backgroundCard;
    return Stack(
      fit: StackFit.expand,
      children: [
        ClipRRect(
          borderRadius: const BorderRadius.only(
            bottomLeft: Radius.circular(AppTheme.radiusLarge),
            bottomRight: Radius.circular(AppTheme.radiusLarge),
          ),
          child: Image.asset(
            card == null
                ? 'assets/images/first_principles_bg.png'
                : 'assets/images/Cards/$card/Theme=${cardThemeName(palette.id)}, State=Default.png',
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
