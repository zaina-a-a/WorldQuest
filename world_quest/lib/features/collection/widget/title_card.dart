import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:world_quest/core/theme/app_colors.dart';
import 'package:world_quest/core/theme/app_theme.dart';

class TitleCard extends StatelessWidget {
  final String title;
  final String label;
  final bool equipped;

  const TitleCard({
    super.key,
    required this.title,
    required this.label,
    this.equipped = false,
  });

  Color _color(BuildContext context) => equipped
      ? Theme.of(context).colorScheme.secondary
      : Theme.of(context).colorScheme.surface;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: _color(context),
      elevation: 4,
      shadowColor: Theme.of(context).colorScheme.primary.withOpacity(0.15),
      child: _titleCard(context),
    );
  }

  Widget _titleCard(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: AppTheme.cardPadding,
      decoration: BoxDecoration(
        color: _color(context),
        borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                equipped ? Icons.auto_awesome_outlined : Icons.spa_outlined,
                size: 18,
                color: Theme.of(context).colorScheme.onSurface
                    .withOpacity(equipped ? 1 : 0.4),
              ),
              const SizedBox(width: AppTheme.space8),
              Expanded(
                child: Text(
                  title,
                  style: GoogleFonts.lato(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppTheme.space12),
          Text(
            label,
            style: GoogleFonts.lato(
              fontSize: 12,
              color: Theme.of(context).colorScheme.onSurface
                  .withValues(alpha: 0.7),
            ),
          ),
        ],
      ),
    );
  }
}
