import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:world_quest/core/providers/profile_provider.dart';
import 'package:world_quest/core/theme/app_colors.dart';
import 'package:world_quest/core/theme/app_theme.dart';
import 'package:google_fonts/google_fonts.dart';

class Stats extends StatelessWidget {
  const Stats({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final profile = context.watch<ProfileProvider>();

    return Row(
      children: [
        Expanded(
          child: _statCard(
            context: context,
            value: '${profile.questsDone}',
            label: 'Quests done',
            textTheme: textTheme,
          ),
        ),

        const SizedBox(width: AppTheme.space4),

        Expanded(
          child: _statCard(
            context: context,
            value: '${profile.points}',
            label: 'Total points',
            textTheme: textTheme,
          ),
        ),

        const SizedBox(width: AppTheme.space4),
        Expanded(
          child: _statCard(
            context: context,
            value: '${profile.cardsOwned}',
            label: 'Cards owned',
            textTheme: textTheme,
          ),
        ),
      ],
    );
  }

  Widget _statCard({
    required BuildContext context,
    required String value,
    required String label,
    required TextTheme textTheme,
  }) {
    return Container(
      padding: EdgeInsets.only(top: 0, bottom: 12, left: 5, right: 5),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(AppTheme.radiusSmall),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: GoogleFonts.cormorantGaramond(
              fontSize: 28,
              color: Theme.of(context).colorScheme.onSurface,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: AppTheme.space4),
          Text(
            label,
            textAlign: TextAlign.center,
            style: GoogleFonts.aBeeZee(
              fontSize: 11,
              fontWeight: FontWeight.w300,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
        ],
      ),
    );
  }
}
