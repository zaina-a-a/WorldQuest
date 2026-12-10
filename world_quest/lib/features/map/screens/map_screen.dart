import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:world_quest/core/theme/app_colors.dart';
import 'package:world_quest/core/theme/app_theme.dart';
import 'package:world_quest/core/widgets/button_nav_bar.dart';
import 'package:world_quest/core/widgets/gradient_background.dart';
import 'package:world_quest/features/map/data/map_quests.dart';
import 'package:world_quest/features/map/widgets/campus_map.dart';
import 'package:world_quest/features/quests/screens/quest_screen.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  bool showMap = true;
  int selected = 0;

  @override
  Widget build(BuildContext context) {
    final quests = MapQuests.all;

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
                  showMap
                      ? 'University of Jordan · ${quests.length} quests nearby'
                      : 'University of Jordan · List view',
                  style: _style(12),
                ),
                Row(
                  spacing: AppTheme.space8,
                  children: [_toggle('Map', true), _toggle('List', false)],
                ),
                if (showMap) ..._mapView(quests) else ..._listView(quests),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: const ButtonNavBar(currentIndex: 1),
    );
  }

  // MAP / LIST TOGGLE
  Widget _toggle(String label, bool isMap) {
    final active = showMap == isMap;
    return GestureDetector(
      onTap: () => setState(() => showMap = isMap),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 9),
        decoration: BoxDecoration(
          color: active
              ? Theme.of(context).colorScheme.onSurface
              : Theme.of(context).colorScheme.onSurface.withOpacity(0.5),
          borderRadius: BorderRadius.circular(30),
        ),
        child: Text(
          label,
          style: GoogleFonts.lato(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: active
                ? Theme.of(context).colorScheme.onSurface
                : Theme.of(context).colorScheme.onSurface.withOpacity(0.5),
          ),
        ),
      ),
    );
  }

  // MAP VIEW
  List<Widget> _mapView(List<MapQuest> quests) {
    final quest = quests[selected];

    return [
      ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: SizedBox(
          height: 320,
          child: CampusMap(
            quests: quests,
            selected: selected,
            onSelect: (i) => setState(() => selected = i),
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
        shadowColor: Theme.of(context).colorScheme.onSurface.withOpacity(0.15),
        margin: EdgeInsets.zero,
        child: Padding(
          padding: AppTheme.cardPadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 7,
            children: [
              Text(
                'NEARBY · ${quest.distance.toUpperCase()} AWAY',
                style: _style(10, true),
              ),
              Text(quest.title, style: _title(26)),
              Text(
                '${quest.place} · ${quest.difficulty} · ${quest.duration} · +${quest.points} pts',
                style: _style(12),
              ),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: _openQuest,
                  child: const Text('View quest'),
                ),
              ),
            ],
          ),
        ),
      ),
      Text(
        'Location is used only while you explore. Manage access',
        style: _style(11),
      ),
    ];
  }

  // LIST VIEW
  List<Widget> _listView(List<MapQuest> quests) {
    return [for (final quest in quests) _listCard(quest)];
  }

  Widget _listCard(MapQuest quest) {
    final status = switch (quest.status) {
      QuestStatus.available => '● Available',
      QuestStatus.outOfRange => '↗ Move closer',
      QuestStatus.completed => '✓ Completed',
    };

    return Card(
      elevation: 3,
      //      shadowColor: Theme.of(context).colorScheme.onSurface.withOpacity(0.15),
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: _openQuest,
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
                      '${quest.difficulty} · ${quest.duration} · ${quest.place} · ${quest.distance}',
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

  void _openQuest() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const QuestScreen()),
    );
  }

  TextStyle _title(double size) {
    return GoogleFonts.cormorantGaramond(
      fontSize: size,
      fontWeight: FontWeight.w600,
      fontStyle: FontStyle.italic,
    );
  }

  TextStyle _style(double size, [bool bold = false]) {
    return GoogleFonts.lato(
      fontSize: size,
      fontWeight: bold ? FontWeight.w700 : FontWeight.w400,
    );
  }
}
