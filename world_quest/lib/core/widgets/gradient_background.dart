import 'package:flutter/material.dart';
import 'package:world_quest/core/theme/app_palette.dart';

import '../theme/app_theme.dart';

class GradientBackground extends StatelessWidget {
  final Widget child;

  const GradientBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        gradient: AppTheme.backgroundGradient(context.palette),
      ),
      child: child,
    );
  }
}
