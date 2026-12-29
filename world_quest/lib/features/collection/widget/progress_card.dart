import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:world_quest/core/theme/app_theme.dart';

/// Used by the Achievements tab and the summary on the Cards tab.
class ProgressCard extends StatelessWidget {
  final String title;
  final String? subtitle;
  final String progressLabel;
  final double progress; // 0.0 to 1.0
  final Color? color;
  final double titleSize;

  const ProgressCard({
    super.key,
    required this.title,
    this.subtitle,
    required this.progressLabel,
    required this.progress,
    this.color,
    this.titleSize = 16,
  });

  @override
  Widget build(BuildContext context) {
    final cardColor = color ?? Theme.of(context).colorScheme.primary;
    return Card(
      color: cardColor,
      elevation: 4,
      shadowColor: Theme.of(context).colorScheme.primary
          .withValues(alpha: 0.15),
      child: _progressCard(context, cardColor),
    );
  }

  Widget _progressCard(BuildContext context, Color cardColor) {
    return Container(
      width: double.infinity,
      padding: AppTheme.cardPadding,
      decoration: BoxDecoration(
        color: cardColor,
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
              color: Theme.of(context).colorScheme.onPrimary,
            ),
          ),
          if (subtitle != null) ...[
            const SizedBox(height: AppTheme.space8),
            Text(
              subtitle!,
              style: GoogleFonts.lato(
                fontSize: 12,
                color: Theme.of(context).colorScheme.onPrimary
                    .withValues(alpha: 0.6),
              ),
            ),
          ],
          const SizedBox(height: AppTheme.space12),
          Text(
            progressLabel,
            style: GoogleFonts.lato(
              fontSize: 11,
              color: Theme.of(context).colorScheme.onPrimary
                  .withValues(alpha: 0.6),
            ),
          ),
          const SizedBox(height: AppTheme.space8),
          LinearProgressIndicator(
            value: progress,
            minHeight: 4,
            borderRadius: BorderRadius.circular(AppTheme.radiusSmall),
            color: Theme.of(context).colorScheme.onPrimary,
            backgroundColor: Theme.of(context).colorScheme.onPrimary
                .withValues(alpha: 0.3),
          ),
        ],
      ),
    );
  }
}
