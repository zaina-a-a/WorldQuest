import 'package:flutter/material.dart';
import 'package:world_quest/core/theme/app_colors.dart';
import 'package:world_quest/features/quests/screens/quest_screen.dart';

class MapPin {
  final String name;
  final double x; // 0 to 1, left to right
  final double y; // 0 to 1, top to bottom
  const MapPin(this.name, this.x, this.y);
}

class CampusMap extends StatelessWidget {
  const CampusMap({super.key});

  // image width / image height (e.g. 1749 / 1245)
  static const double imageRatio = 1.4;

  static const pins = [
    MapPin('Library', 0.45, 0.30),
    MapPin('Stadium', 0.50, 0.75),
  ];

  @override
  Widget build(BuildContext context) {
    return InteractiveViewer(
      minScale: 1,
      maxScale: 4,
      child: AspectRatio(
        aspectRatio: imageRatio,
        child: LayoutBuilder(
          builder: (context, box) {
            return GestureDetector(
              // DEBUG: tap the map to print a pin position, then delete this
              onTapUp: (d) => debugPrint(
                '${(d.localPosition.dx / box.maxWidth).toStringAsFixed(2)}, '
                '${(d.localPosition.dy / box.maxHeight).toStringAsFixed(2)}',
              ),
              child: Stack(
                children: [
                  Image.asset(
                    'assets/images/campus_map.png',
                    width: box.maxWidth,
                    height: box.maxHeight,
                    fit: BoxFit.fill,
                  ),
                  for (final pin in pins)
                    Positioned(
                      left: pin.x * box.maxWidth - 16,
                      top: pin.y * box.maxHeight - 32,
                      child: GestureDetector(
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const QuestScreen(),
                          ),
                        ),
                        child: Icon(
                          Icons.location_on,
                          color: Theme.of(context).colorScheme.primary,
                          size: 32,
                        ),
                      ),
                    ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
