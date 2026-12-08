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
  final double x; // 0 to 1, left to right on the map
  final double y; // 0 to 1, top to bottom on the map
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
    required this.x,
    required this.y,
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
      x: 0.45,
      y: 0.30,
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
      x: 0.25,
      y: 0.55,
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
      x: 0.70,
      y: 0.60,
      lat: 32.0150,
      lng: 35.8735,
    ),
  ];
}
