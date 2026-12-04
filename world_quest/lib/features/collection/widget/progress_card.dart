import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:world_quest/core/theme/app_colors.dart';
import 'package:world_quest/core/theme/app_theme.dart';

/// Used by the Achievements tab and the summary on the Cards tab.
class ProgressCard extends StatelessWidget {
  final String title;
  final String? subtitle;
  final String progressLabel;
  final double progress; // 0.0 to 1.0
  final Color color;
  final double titleSize;

  const ProgressCard({
    super.key,
    required this.title,
    this.subtitle,
    required this.progressLabel,
    required this.progress,
    this.color = AppColors.ivory,
    this.titleSize = 16,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: color,
      elevation: 4,
      shadowColor: AppColors.deepPlum.withValues(alpha: 0.15),
      child: _progressCard(),
    );
  }

  Widget _progressCard() {
    return Container(
      width: double.infinity,
      padding: AppTheme.cardPadding,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(AppTheme.radiusLarge),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: GoogleFonts.lato(
              fontSize: titleSize,
              fontWeight: FontWeight.w700,
              color: AppColors.deepPlum,
            ),
          ),
          if (subtitle != null) ...[
            const SizedBox(height: AppTheme.space8),
            Text(
              subtitle!,
              style: GoogleFonts.lato(fontSize: 12, color: AppColors.mutedPlum),
            ),
          ],
          const SizedBox(height: AppTheme.space12),
          Text(
            progressLabel,
            style: GoogleFonts.lato(fontSize: 11, color: AppColors.mutedPlum),
          ),
          const SizedBox(height: AppTheme.space8),
          LinearProgressIndicator(
            value: progress,
            minHeight: 4,
            borderRadius: BorderRadius.circular(AppTheme.radiusSmall),
            color: AppColors.mulberry,
            backgroundColor: AppColors.rosewater,
          ),
        ],
      ),
    );
  }
}
