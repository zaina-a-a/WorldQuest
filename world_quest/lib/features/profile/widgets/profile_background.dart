import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';

class ProfileBackground extends StatelessWidget {
  const ProfileBackground({super.key});
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: const BorderRadius.only(
            bottomLeft: Radius.circular(AppTheme.radiusLarge),
            bottomRight: Radius.circular(AppTheme.radiusLarge),
          ),
          child: Image.asset(
            'assets/images/first_principles_bg.png',
            width: double.infinity,
            // height: 240,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Container(height: 240, color: AppColors.rosewater);
            },
          ),
        ),
        SizedBox(
          height: double.infinity,
          width: double.infinity,
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  AppColors.mulberry.withValues(alpha: 0.5),
                  AppColors.cream.withValues(alpha: 0.52),
                  AppColors.ivory,
                ],
                stops: const [0.0, 0.35, 0.55],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
