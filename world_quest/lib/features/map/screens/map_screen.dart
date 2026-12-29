import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:world_quest/core/theme/app_theme.dart';
import 'package:world_quest/core/widgets/button_nav_bar.dart';
import 'package:world_quest/core/widgets/gradient_background.dart';
import 'package:world_quest/features/map/data/map_quests.dart';
import 'package:world_quest/features/map/widgets/campus_map.dart';
import 'package:world_quest/features/quests/data/quest_provider.dart';
import 'package:world_quest/features/quests/screens/quest_screen.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  bool showMap = true;
  String? selectedId;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) context.read<QuestProvider>().load();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<QuestProvider>();
    final quests = [
      for (final q in provider.quests) MapQuest.from(q, provider),
    ];

    return Scaffold(
      body: GradientBackground(
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: AppTheme.space12,
              children: [
                Text(
                  showMap ? 'Follow your curiosity' : 'Nearby adventures',
                  style: _title(30),
                ),
                Text(
                  'University of Jordan · ${quests.length} quests',
                  style: _style(12),
                ),
                Row(
                  spacing: AppTheme.space8,
                  children: [_toggle('Map', true), _toggle('List', false)],
                ),
                if (provider.error != null) ...[
                  Text(provider.error!, style: _style(12)),
                  TextButton(
                    onPressed: provider.load,
                    child: const Text('Retry'),
                  ),
                ],
                if (quests.isEmpty)
                  provider.loading
                      ? const Center(child: CircularProgressIndicator())
                      : Text('No quests yet.', style: _style(13))
                else if (showMap)
                  ..._mapView(quests)
                else
                  for (final quest in quests) _listCard(quest),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: const ButtonNavBar(currentIndex: 1),
    );
  }

  Widget _toggle(String label, bool isMap) {
    return ChoiceChip(
      label: Text(label),
      selected: showMap == isMap,
      showCheckmark: false,
      onSelected: (_) => setState(() => showMap = isMap),
    );
  }

  List<Widget> _mapView(List<MapQuest> quests) {
    var selected = quests.indexWhere((q) => q.id == selectedId);
    if (selected < 0) selected = 0;
    final quest = quests[selected];

    return [
      ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: SizedBox(
          height: 320,
          child: CampusMap(
            quests: quests,
            selected: selected,
            onSelect: (i) => setState(() => selectedId = quests[i].id),
          ),
        ),
      ),
      Wrap(
        spacing: AppTheme.space12,
        children: [
          Text('● Available', style: _style(11)),
          Text('🔒 Out of range', style: _style(11)),
          Text('✓ Completed', style: _style(11)),
        ],
      ),
      Card(
        elevation: 4,
        margin: EdgeInsets.zero,
        child: Padding(
          padding: AppTheme.cardPadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 7,
            children: [
              Text('${quest.distance} AWAY', style: _style(10, true)),
              Text(quest.title, style: _title(26)),
              Text(
                '${quest.place} · ${quest.difficulty} · '
                '${quest.duration} · +${quest.points} pts',
                style: _style(12),
              ),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () => _openQuest(quest.id),
                  child: const Text('View quest'),
                ),
              ),
            ],
          ),
        ),
      ),
    ];
  }

  Widget _listCard(MapQuest quest) {
    final status = switch (quest.status) {
      QuestStatus.available => '● Available',
      QuestStatus.outOfRange => '↗ Move closer',
      QuestStatus.completed => '✓ Completed',
    };

    return Card(
      elevation: 3,
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => _openQuest(quest.id),
        child: Padding(
          padding: AppTheme.cardPadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 6,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      quest.category.toUpperCase(),
                      style: _style(10, true),
                    ),
                  ),
                  Text(status, style: _style(11, true)),
                ],
              ),
              Text(quest.title, style: _style(18, true)),
              Text(quest.description, style: _style(13)),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      '${quest.difficulty} · ${quest.duration} · '
                      '${quest.place} · ${quest.distance}',
                      style: _style(12),
                    ),
                  ),
                  Text('+${quest.points} pts', style: _style(13, true)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _openQuest(String id) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => QuestScreen(questId: id)),
    );
  }

  TextStyle _title(double size) => GoogleFonts.cormorantGaramond(
    fontSize: size,
    fontWeight: FontWeight.w600,
    fontStyle: FontStyle.italic,
  );

  TextStyle _style(double size, [bool bold = false]) => GoogleFonts.lato(
    fontSize: size,
    fontWeight: bold ? FontWeight.w700 : FontWeight.w400,
  );
}
