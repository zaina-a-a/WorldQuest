enum QuestStatus { available, outOfRange, completed }

class MapQuest {
  final String category;
  final String title;
  final String description;
  final String difficulty;
  final String duration;
  final String place;
  final String distance;
  final int points;
  final QuestStatus status;
  final double lat;
  final double lng;
  const MapQuest({
    required this.category,
    required this.title,
    required this.description,
    required this.difficulty,
    required this.duration,
    required this.place,
    required this.distance,
    required this.points,
    required this.status,
    required this.lat,
    required this.lng,
  });
}

class MapQuests {
  static const all = [
    MapQuest(
      category: 'General',
      title: 'Campus Compass',
      description: 'Your first clue is hiding in plain sight.',
      difficulty: 'Easy',
      duration: '8 min',
      place: 'Library',
      distance: '30 m',
      points: 10,
      status: QuestStatus.available,
      lat: 32.0145,
      lng: 35.8715, // Campus Compass
      // Green Spotter
      // The Campus Trail
    ),
    MapQuest(
      category: 'Interest · Nature',
      title: 'Green Spotter',
      description: 'Notice the little things making campus greener.',
      difficulty: 'Medium',
      duration: '15 min',
      place: 'Garden',
      distance: '60 m',
      points: 25,
      status: QuestStatus.available,
      lat: 32.0138,
      lng: 35.8700,
    ),
    MapQuest(
      category: 'General',
      title: 'The Campus Trail',
      description: 'Three clues connect three campus corners.',
      difficulty: 'Hard',
      duration: '35 min',
      place: 'Clock Tower',
      distance: '420 m',
      points: 50,
      status: QuestStatus.outOfRange,
      lat: 32.0150,
      lng: 35.8735,
    ),
  ];
}
