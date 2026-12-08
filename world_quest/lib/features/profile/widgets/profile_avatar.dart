import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({
    super.key,
    required this.size,
    this.padding = 4,
    this.borderWidth = 2,
  });

  final double size;
  final double padding;
  final double borderWidth;

  static const _imageUrl =
      'https://i.pinimg.com/736x/62/5b/a7/625ba7e21fece91a734cefa6aa834b92.jpg';

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(padding),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.champagne,
        border: Border.all(
          color: AppColors.dustyRose.withValues(alpha: 0.5),
          width: borderWidth,
        ),
      ),
      child: ClipOval(
        child: Image.network(
          _imageUrl,
          width: size,
          height: size,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return Container(
              width: size,
              height: size,
              color: AppColors.rosewater,
              child: Icon(
                Icons.person,
                size: size * 0.6,
                color: AppColors.mulberry,
              ),
            );
          },
        ),
      ),
    );
  }
}
