import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:world_quest/core/theme/app_colors.dart';
import 'package:world_quest/core/theme/app_theme.dart';

class CollectibleCard extends StatelessWidget {
  final String suit;
  final Color suitColor;
  final IconData icon;
  final String category;
  final String name;
  final String status;
  final bool owned;

  const CollectibleCard({
    super.key,
    required this.suit,
    required this.suitColor,
    required this.icon,
    required this.category,
    required this.name,
    required this.status,
    this.owned = false,
  });

  Color get _color => owned ? AppColors.champagne : AppColors.rosewater;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: _color,
      elevation: 4,
      shadowColor: AppColors.deepPlum.withValues(alpha: 0.15),
      child: _collectibleCard(),
    );
  }

  Widget _collectibleCard() {
    return Container(
      padding: const EdgeInsets.all(AppTheme.space8),
      decoration: BoxDecoration(
        color: _color,
        borderRadius: BorderRadius.circular(AppTheme.radiusLarge),
      ),
      child: Column(
        children: [
          Align(alignment: Alignment.topLeft, child: _corner()),
          // Placeholder for the floral artwork.
          Expanded(
            child: Center(
              child: Icon(
                icon,
                size: 40,
                color: AppColors.mulberry.withValues(alpha: owned ? 1 : 0.4),
              ),
            ),
          ),
          Text(
            category.toUpperCase(),
            style: GoogleFonts.lato(fontSize: 9, color: AppColors.mutedPlum),
          ),
          Text(
            name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.lato(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: AppColors.deepPlum,
            ),
          ),
          const SizedBox(height: AppTheme.space8),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Text(
                  status,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.lato(
                    fontSize: 10,
                    color: AppColors.mutedPlum,
                  ),
                ),
              ),
              RotatedBox(quarterTurns: 2, child: _corner()),
            ],
          ),
        ],
      ),
    );
  }

  Widget _corner() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'A',
          style: GoogleFonts.cormorantGaramond(
            fontSize: 16,
            height: 1,
            color: suitColor,
          ),
        ),
        Text(suit, style: TextStyle(fontSize: 14, height: 1, color: suitColor)),
      ],
    );
  }
}
