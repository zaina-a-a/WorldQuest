import 'package:flutter/material.dart';
import 'package:world_quest/on_boarding/screens/set_up.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import 'profile_avatar.dart';
import 'profile_info.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key});
  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      children: [
        // Top Header Row
        Row(
          children: [
            const SizedBox(
              width: 40,
            ), // Balances the right IconButton so title stays dead-center
            Expanded(
              child: Text(
                "MY STUDENT CARD",
                textAlign: TextAlign.center,
                style: textTheme.labelSmall?.copyWith(
                  fontSize: 12,
                  color: Theme.of(context).colorScheme.onSurface
                      .withValues(alpha: 0.5),
                ),
              ),
            ),
            IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const SetUp()),
                );
              },
              icon: Icon(
                Icons.edit_outlined,
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
          ],
        ),
        const SizedBox(height: AppTheme.space8),
        const ProfileAvatar(size: 65, borderWidth: 2, padding: 4),
        const SizedBox(height: AppTheme.space12),
        const ProfileInfo(),
        SizedBox(height: 10),
      ],
    );
  }
}
