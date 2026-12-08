import 'package:flutter/material.dart';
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

  // image width / image height
  static const double imageRatio = 1.4;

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
                  for (var i = 0; i < quests.length; i++)
                    Positioned(
                      left: quests[i].x * box.maxWidth - 18,
                      top: quests[i].y * box.maxHeight - 18,
                      child: GestureDetector(
                        onTap: () => onSelect(i),
                        child: _pin(quests[i].status, i == selected),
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

  Widget _pin(QuestStatus status, bool isSelected) {
    final icon = switch (status) {
      QuestStatus.available => Icons.location_on,
      QuestStatus.outOfRange => Icons.lock_outline,
      QuestStatus.completed => Icons.check,
    };

    return Container(
      width: 36,
      height: 36,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isSelected ? AppColors.mulberry : AppColors.ivory,
        border: Border.all(color: AppColors.mulberry, width: 2),
      ),
      child: Icon(
        icon,
        size: 20,
        color: isSelected ? AppColors.ivory : AppColors.mulberry,
      ),
    );
  }
}
