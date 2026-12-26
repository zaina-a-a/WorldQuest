import 'package:world_quest/features/quests/data/quest_provider.dart';
import 'package:world_quest/features/quests/data/quest.dart';

enum QuestStatus { available, outOfRange, completed }

/// What the map and list need to show one Firestore quest.
class MapQuest {
  final Quest quest;
  final String distance;
  final QuestStatus status;

  MapQuest.from(Quest q, QuestProvider provider)
    : quest = q,
      distance = provider.distanceTo(q) == null
          ? '...'
          : '${provider.distanceTo(q)!.round()} m',
      status = provider.isDone(q)
          ? QuestStatus.completed
          : provider.canStart(q)
          ? QuestStatus.available
          : QuestStatus.outOfRange;

  String get id => quest.id;
  String get title => quest.title;
  String get description => quest.description;
  String get category =>
      quest.category == 'it' ? 'IT' : quest.category.replaceAll('_', ' ');
  String get difficulty => quest.difficulty;
  String get duration => '${quest.seconds ~/ 60} min';
  String get place => quest.place;
  int get points => quest.points;
  double get lat => quest.location.latitude;
  double get lng => quest.location.longitude;
}
