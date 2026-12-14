import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:world_quest/core/data/user_data.dart';
import 'package:world_quest/core/theme/app_colors.dart';
import 'package:world_quest/core/theme/app_palette.dart';
import 'package:world_quest/core/theme/app_theme.dart';

import '../../profile/widgets/profile_avatar.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'YOUR NEXT CHAPTER',
                    style: GoogleFonts.lato(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                  Text(
                    UserData.profileName.isNotEmpty
                        ? UserData.profileName
                        : UserData.userName,
                    style: AppTheme.handwrittenAccent(context.palette)
                        .copyWith(fontSize: 34),
                  ),
                ],
              ),
            ),
            const ProfileAvatar(size: 60, borderWidth: 2, padding: 4),
          ],
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            Expanded(
              child: Text(
                'University of Jordan',
                style: GoogleFonts.lato(
                  fontSize: 13,
                  color: Theme.of(context).colorScheme.onSurface
                      .withValues(alpha: 0.6),
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
              child: Text(
                '120',
                style: GoogleFonts.lato(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
            ),
            const SizedBox(width: AppTheme.space8),
            Text(
              'pts',
              style: GoogleFonts.lato(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: Theme.of(context).colorScheme.onSurface
                    .withValues(alpha: 0.6),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
