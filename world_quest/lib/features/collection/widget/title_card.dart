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

  Color get _color => equipped ? AppColors.champagne : AppColors.ivory;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: _color,
      elevation: 4,
      shadowColor: AppColors.deepPlum.withValues(alpha: 0.15),
      child: _titleCard(),
    );
  }

  Widget _titleCard() {
    return Container(
      width: double.infinity,
      padding: AppTheme.cardPadding,
      decoration: BoxDecoration(
        color: _color,
        borderRadius: BorderRadius.circular(AppTheme.radiusLarge),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                equipped ? Icons.auto_awesome_outlined : Icons.spa_outlined,
                size: 18,
                color: AppColors.mulberry,
              ),
              const SizedBox(width: AppTheme.space8),
              Expanded(
                child: Text(
                  title,
                  style: GoogleFonts.lato(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppColors.deepPlum,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppTheme.space12),
          Text(
            label,
            style: GoogleFonts.lato(fontSize: 12, color: AppColors.mutedPlum),
          ),
        ],
      ),
    );
  }
}
