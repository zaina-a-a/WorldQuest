import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.champagne,
        border: Border.all(
          color: AppColors.dustyRose.withValues(alpha: 0.5),
          width: 2,
        ),
      ),
      child: ClipOval(
        child: Image.network(
          'https://i.pinimg.com/736x/62/5b/a7/625ba7e21fece91a734cefa6aa834b92.jpg',
          width: 75,
          height: 75,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return Container(
              width: 104,
              height: 104,
              color: AppColors.rosewater,
              child: const Icon(
                Icons.person,
                size: 48,
                color: AppColors.mulberry,
              ),
            );
          },
        ),
      ),
    );
  }
}
