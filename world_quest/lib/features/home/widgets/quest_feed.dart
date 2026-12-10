import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:world_quest/core/theme/app_colors.dart';
import 'package:world_quest/core/theme/app_theme.dart';

import 'quest_list_card.dart';

/// The filter chips and the quest cards they control.
class QuestFeed extends StatefulWidget {
  const QuestFeed({super.key});

  @override
  State<QuestFeed> createState() => _QuestFeedState();
}

class _QuestFeedState extends State<QuestFeed> {
  static const List<String> _filters = ['All', 'Major', 'Interests', 'General'];

  static const List<QuestListCard> _quests = [
    QuestListCard(
      category: 'MAJOR · ARCHITECTURE',
      state: '●  Available',
      title: 'Design Detective',
      description: 'Spot the design behind an everyday space.',
      facts: 'Medium · 20 min · KASIT · 90 m',
      points: '+25 pts',
    ),
    QuestListCard(
      category: 'INTEREST · NATURE',
      state: '●  Available',
      title: 'Green Spotter',
      description: 'Find the small things making campus greener.',
      facts: 'Medium · 15 min · Garden · 60 m',
      points: '+25 pts',
    ),
    QuestListCard(
      category: 'GENERAL',
      state: '↗  Move closer',
      title: 'The Campus Trail',
      description: 'Three clues connect three campus corners.',
      facts: 'Hard · 35 min · Clock Tower · 420 m',
      points: '+50 pts',
    ),
    QuestListCard(
      category: 'GENERAL',
      state: '✓  Completed',
      title: 'Campus hello',
      description: 'Your first campus discovery, safely tucked away.',
      facts: 'Easy · 5 min · Main gate',
      points: '10 pts earned',
    ),
  ];

  String _selected = 'All';

  @override
  Widget build(BuildContext context) {
    // "Interests" matches categories starting with "INTEREST".
    final String prefix = _selected == 'Interests'
        ? 'INTEREST'
        : _selected.toUpperCase();
    final visible = _quests.where(
      (q) => _selected == 'All' || q.category.startsWith(prefix),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppTheme.space12,
      children: [
        Wrap(
          spacing: 6,
          children: [
            for (final filter in _filters)
              ChoiceChip(
                label: Text(filter),
                selected: filter == _selected,
                onSelected: (_) => setState(() => _selected = filter),
                showCheckmark: false,
                selectedColor: Theme.of(context).colorScheme.primary,
                backgroundColor: Theme.of(context).colorScheme.surface,
                shape: const StadiumBorder(),
                side: BorderSide(color: Theme.of(context).colorScheme.primary),
                labelStyle: GoogleFonts.lato(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: filter == _selected
                      ? Theme.of(context).colorScheme.onSurface
                      : Theme.of(context).colorScheme.onSurface
                            .withValues(alpha: 0.6),
                ),
              ),
          ],
        ),
        ...visible,
      ],
    );
  }
}
