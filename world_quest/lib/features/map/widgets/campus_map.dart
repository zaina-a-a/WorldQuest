import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:world_quest/core/theme/app_colors.dart';
import 'package:world_quest/features/map/data/map_quests.dart';

class CampusMap extends StatelessWidget {
  const CampusMap({
    super.key,
    required this.quests,
    required this.selected,
    required this.onSelect,
  });

  final List<MapQuest> quests;
  final int selected;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    return FlutterMap(
      options: MapOptions(
        initialCenter: const LatLng(32.0142, 35.8722), // approximate
        initialZoom: 16,
        // DEBUG: tap the map to print a pin position, then delete this
        onTap: (tapPosition, point) =>
            debugPrint('${point.latitude}, ${point.longitude}'),
      ),
      children: [
        TileLayer(
          urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
          userAgentPackageName: 'com.example.world_quest', // your app id
        ),
        MarkerLayer(
          markers: [
            for (var i = 0; i < quests.length; i++)
              Marker(
                point: LatLng(quests[i].lat, quests[i].lng),
                width: 36,
                height: 36,
                child: GestureDetector(
                  onTap: () => onSelect(i),
                  child: _pin(context, quests[i].status, i == selected),
                ),
              ),
          ],
        ),
        const RichAttributionWidget(
          attributions: [TextSourceAttribution('OpenStreetMap contributors')],
        ),
      ],
    );
  }

  Widget _pin(BuildContext context, QuestStatus status, bool isSelected) {
    final icon = switch (status) {
      QuestStatus.available => Icons.location_on,
      QuestStatus.outOfRange => Icons.lock_outline,
      QuestStatus.completed => Icons.check,
    };

    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isSelected
            ? Theme.of(context).colorScheme.primary
            : Theme.of(context).colorScheme.primaryContainer,
        border: Border.all(
          color: Theme.of(context).colorScheme.onSurface,
          width: 2,
        ),
      ),
      child: Icon(
        icon,
        size: 20,
        color: isSelected
            ? Theme.of(context).colorScheme.onPrimary
            : Theme.of(context).colorScheme.onSurface,
      ),
    );
  }
}
