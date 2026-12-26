import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:world_quest/core/data/user_data.dart';
import 'package:world_quest/core/providers/profile_provider.dart';
import 'package:world_quest/core/theme/app_palette.dart';

import '../../../../core/theme/app_theme.dart';

class ProfileInfo extends StatelessWidget {
  const ProfileInfo({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final profile = context.watch<ProfileProvider>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Handwritten Name (Caveat)
        // inside build

        Text(
          profile.name,
          style: AppTheme.handwrittenAccent(context.palette)
              .copyWith(fontSize: 40),
        ),
        const SizedBox(height: AppTheme.space4),

        // Major / Department
        Text(
          UserData.major,
          style: textTheme.bodyLarge?.copyWith(
            color: Theme.of(context).colorScheme.onSurface
                .withValues(alpha: 0.5),
          ),
        ),
        const SizedBox(height: AppTheme.space12),

        // Active Title Pill ("Logical CS")
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppTheme.space24,
            vertical: AppTheme.space8,
          ),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(100),
          ),
          child: Text(
            "Logical CS",
            style: textTheme.labelLarge?.copyWith(
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
        ),
        const SizedBox(height: AppTheme.space12),

        // Points Pill + Label
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppTheme.space12,
                vertical: AppTheme.space4,
              ),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surfaceBright,
                borderRadius: BorderRadius.circular(8),
                //  border: Border.all(color: AppColors.rosewater, width: 0.5),
              ),
              child: Text(
                '${profile.points}',
                style: textTheme.labelLarge?.copyWith(
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
            ),
            const SizedBox(width: AppTheme.space8),
            Text(
              "total points",
              style: textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: Theme.of(context).colorScheme.onSurface
                    .withValues(alpha: 0.5),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
