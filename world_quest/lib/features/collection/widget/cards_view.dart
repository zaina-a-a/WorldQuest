import 'package:flutter/material.dart';
import 'package:world_quest/core/theme/app_theme.dart';
import 'package:world_quest/main.dart';
import 'package:world_quest/core/theme/theme_controller.dart';

import 'collectible_card.dart';
import 'progress_card.dart';

class CardsView extends StatefulWidget {
  const CardsView({super.key});

  @override
  State<CardsView> createState() => _CardsViewState();
}

class _CardsViewState extends State<CardsView> {
  // Botanical, Celestial, Rose or Sky
  String get _cardTheme {
    return switch (themeController.palette.id) {
      'botanical' => 'Botanical',
      'celestial' => 'Celestial',
      'rose' => 'Rose',
      'sky' => 'Sky',
      _ => 'Rose', // if nothing matches
    };
  }

  // folder name, status, owned
  static const List<(String, String, bool)> _cards = [
    ('explorer', 'Locked · 2 of 3 General quests', false),
    ('Academic', '3 Major quests · Owned', true),
    ('Green_campus', 'Locked', false),
    ('Creative', 'Locked', false),
    ('Community', 'Locked', false),
    ('Problem_solver', 'Locked', false),
  ];

  String? _selected;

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
            for (final (folder, status, owned) in _cards)
              CollectibleCard(
                folder: folder,
                theme: _cardTheme,
                status: status,
                owned: owned,
                selected: _selected == folder,
                onTap: () => setState(
                  () => _selected = _selected == folder ? null : folder,
                ),
              ),
          ],
        ),
      ],
    );
  }
}
