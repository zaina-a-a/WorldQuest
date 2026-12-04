import 'package:flutter/material.dart';
import 'package:world_quest/core/theme/app_theme.dart';

import 'title_card.dart';

class TitlesView extends StatelessWidget {
  const TitlesView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      spacing: AppTheme.space12,
      children: [
        TitleCard(
          title: 'Curious Wanderer',
          label: 'Your starting title · Equipped',
          equipped: true,
        ),
        TitleCard(
          title: 'Campus Explorer',
          label: 'Complete 15 General quests · 3 / 15',
        ),
        TitleCard(
          title: 'Field Specialist',
          label: 'Complete 15 Major quests · 3 / 15',
        ),
        TitleCard(
          title: 'All-Rounder',
          label: 'Complete 10 quests across all streams · 8 / 10',
        ),
      ],
    );
  }
}
