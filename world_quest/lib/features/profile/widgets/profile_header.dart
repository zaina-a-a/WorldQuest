import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:world_quest/core/providers/profile_provider.dart';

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
                final profile = context.read<ProfileProvider>();
                showModalBottomSheet(
                  context: context,
                  builder: (sheet) => SafeArea(
                    child: ListView(
                      shrinkWrap: true,
                      children: [
                        for (final folder in profile.ownedCards)
                          ListTile(
                            title: Text(folder.replaceAll('_', ' ')),
                            trailing: profile.backgroundCard == folder
                                ? const Icon(Icons.check)
                                : null,
                            onTap: () {
                              profile.chooseBackground(folder);
                              Navigator.pop(sheet);
                            },
                          ),
                      ],
                    ),
                  ),
                );
              },
              icon: Icon(Icons.wallpaper_outlined),
              color: Theme.of(context).colorScheme.onSurface,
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
