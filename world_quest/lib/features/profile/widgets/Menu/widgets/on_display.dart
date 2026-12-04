import 'package:flutter/material.dart';
import 'package:world_quest/core/theme/app_colors.dart';
import 'package:world_quest/core/theme/app_theme.dart';
import 'package:google_fonts/google_fonts.dart';

class OnDisplay extends StatelessWidget {
  const OnDisplay({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Row(
      children: [
        Expanded(
          child: _displayCard(
            value: 'assets/images/Ornamental_medallion.png',
            label: 'Quests done',
            textTheme: textTheme,
          ),
        ),

        const SizedBox(width: AppTheme.space4),

        Expanded(
          child: _displayCard(
            value: 'assets/images/Ornamental_medallion.png',
            label: 'Total points',
            textTheme: textTheme,
          ),
        ),

        const SizedBox(width: AppTheme.space4),
        Expanded(
          child: _displayCard(
            value: 'assets/images/Ornamental_medallion.png',
            label: 'Quests done',
            textTheme: textTheme,
          ),
        ),
      ],
    );
  }

  Widget _displayCard({
    required String value,
    required String label,
    required TextTheme textTheme,
  }) {
    return Container(
      padding: AppTheme.cardPadding,
      decoration: BoxDecoration(
        color: AppColors.ivory,
        borderRadius: BorderRadius.circular(AppTheme.radiusSmall),
        border: Border.all(color: AppColors.cream, width: 1),
        boxShadow: [
          BoxShadow(
            color: AppColors.mulberry.withValues(alpha: 0.28),
            blurRadius: 3,
            offset: const Offset(2, 2),
          ),
        ],
      ),

      child: Column(
        children: [
          ClipOval(
            child: Image.asset(
              value,
              width: 60,
              height: 60,
              fit: BoxFit.contain,
            ),
          ),
          const SizedBox(height: AppTheme.space4),
          Text(
            label,
            textAlign: TextAlign.center,
            style: GoogleFonts.aBeeZee(
              fontSize: 10,
              fontWeight: FontWeight.w300,
              color: AppColors.mutedPlum,
            ),
          ),
        ],
      ),
    );
  }
}
