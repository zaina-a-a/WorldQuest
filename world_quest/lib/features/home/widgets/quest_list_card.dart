import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:world_quest/core/theme/app_colors.dart';
import 'package:world_quest/core/theme/app_theme.dart';

class QuestListCard extends StatelessWidget {
  final String category;
  final String state;
  final String title;
  final String description;
  final String facts;
  final String points;

  const QuestListCard({
    super.key,
    required this.category,
    required this.state,
    required this.title,
    required this.description,
    required this.facts,
    required this.points,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.ivory,
      elevation: 4,
      shadowColor: AppColors.deepPlum.withValues(alpha: 0.15),
      child: _questCard(),
    );
  }

  Widget _questCard() {
    return Container(
      width: double.infinity,
      padding: AppTheme.cardPadding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppTheme.space8,
        children: [
          Row(
            children: [
              Expanded(child: Text(category, style: _style(10, true))),
              Text(state, style: _style(11, true)),
            ],
          ),
          Text(title, style: _style(20, true)),
          Text(description, style: _style(13)),
          Row(
            children: [
              Expanded(child: Text(facts, style: _style(12))),
              Text(points, style: _style(13, true)),
            ],
          ),
        ],
      ),
    );
  }

  TextStyle _style(double size, [bool bold = false]) {
    return GoogleFonts.lato(
      fontSize: size,
      fontWeight: bold ? FontWeight.w700 : FontWeight.w400,
      color: bold ? AppColors.mulberry : AppColors.mutedPlum,
    );
  }
}
