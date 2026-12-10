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
      color: Theme.of(context).colorScheme.surface,
      elevation: 4,
      shadowColor: Theme.of(context).colorScheme.shadow,
      child: _questCard(context),
    );
  }

  Widget _questCard(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: AppTheme.cardPadding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppTheme.space8,
        children: [
          Row(
            children: [
              Expanded(child: Text(category, style: _style(context, 10, true))),
              Text(state, style: _style(context, 11, true)),
            ],
          ),
          Text(title, style: _style(context, 20, true)),
          Text(description, style: _style(context, 13)),
          Row(
            children: [
              Expanded(child: Text(facts, style: _style(context, 12))),
              Text(points, style: _style(context, 13, true)),
            ],
          ),
        ],
      ),
    );
  }

  TextStyle _style(BuildContext context, double size, [bool bold = false]) {
    return GoogleFonts.lato(
      fontSize: size,
      fontWeight: bold ? FontWeight.w700 : FontWeight.w400,
      color: bold
          ? Theme.of(context).colorScheme.primary
          : Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6),
    );
  }
}
