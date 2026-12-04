import 'package:flutter/material.dart';
import 'package:world_quest/core/theme/app_theme.dart';

import 'progress_card.dart';

class AchievementsView extends StatelessWidget {
  const AchievementsView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      spacing: AppTheme.space12,
      children: [
        ProgressCard(
          title: 'Explorer',
          subtitle: 'Campus Scout earned · 3 General quests',
          progressLabel: 'Next: Campus Pathfinder · 3 / 8',
          progress: 3 / 8,
        ),
        ProgressCard(
          title: 'Major mastery',
          subtitle: 'First Principles earned · 3 Major quests',
          progressLabel: 'Next: The Specialist · 3 / 8',
          progress: 3 / 8,
        ),
        ProgressCard(
          title: 'All-rounder',
          subtitle: 'All three streams explored',
          progressLabel: 'All-Rounder title · 8 / 10',
          progress: 8 / 10,
        ),
        ProgressCard(
          title: 'Challenge solver',
          subtitle: 'Your first big puzzle is waiting',
          progressLabel: 'Puzzle Master · 0 / 3 Hard quests',
          progress: 0,
        ),
      ],
    );
  }
}
