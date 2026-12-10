import 'package:flutter/material.dart';
import 'package:world_quest/core/theme/app_colors.dart';
import 'package:world_quest/core/theme/app_theme.dart';

import 'collectible_card.dart';
import 'progress_card.dart';

class CardsView extends StatelessWidget {
  const CardsView({super.key});

  // \uFE0E keeps the suits as text instead of emoji.
  static const String _spade = '\u2660\uFE0E';
  static const String _diamond = '\u2666\uFE0E';
  static const String _club = '\u2663\uFE0E';

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ProgressCard(
          title: 'Your adventures, one keepsake at a time',
          titleSize: 12,
          progressLabel: 'Campus Pathfinder · Unlock at 8 General quests',
          progress: 3 / 8,
          color: Theme.of(context).colorScheme.primary,
        ),
        const SizedBox(height: AppTheme.space16),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: EdgeInsets.zero,
          mainAxisSpacing: AppTheme.space12,
          crossAxisSpacing: AppTheme.space12,
          childAspectRatio: 0.66,
          children: [
            CollectibleCard(
              suit: _spade,
              suitColor: Theme.of(context).colorScheme.primary,
              icon: Icons.explore_outlined,
              category: 'Explorer',
              name: 'Campus Scout',
              status: 'Locked · 2 of 3 General quests',
            ),
            CollectibleCard(
              suit: _diamond,
              suitColor: Theme.of(context).colorScheme.primary,
              icon: Icons.menu_book_outlined,
              category: 'Academic',
              name: 'First Principles',
              status: '3 Major quests · Owned',
              owned: true,
            ),
            CollectibleCard(
              suit: _club,
              suitColor: Theme.of(context).colorScheme.primary,
              icon: Icons.eco_outlined,
              category: 'Green Campus',
              name: 'Card name', // cut off in the screenshot
              status: 'Locked',
            ),
            CollectibleCard(
              suit: _diamond,
              suitColor: Colors.red,
              icon: Icons.auto_awesome_outlined,
              category: 'Creative',
              name: 'Card name', // cut off in the screenshot
              status: 'Locked',
            ),
          ],
        ),
      ],
    );
  }
}
