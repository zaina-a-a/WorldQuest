import 'package:cloud_firestore/cloud_firestore.dart';

class Quest {
  final String id;
  final Map<String, dynamic> data;
  Quest(this.id, this.data);

  String get title => data['title'] ?? 'Quest';
  String get type => data['type'] ?? 'quiz'; // 'quiz' or 'codeforces'
  GeoPoint get location => data['location'];
  double get radius => (data['radius'] as num? ?? 80).toDouble();
  int get points => (data['points'] as num? ?? 10).toInt();
  int get seconds => (data['seconds'] as num? ?? 480).toInt();

  String get description => data['description'] ?? '';
  String get category => data['category'] ?? '';
  String get place => data['place'] ?? 'Campus';
  String get difficulty => data['difficulty'] ?? 'Easy';

  // quiz
  String get riddle => data['riddle'] ?? '';
  String get question => data['question'] ?? '';
  String get hint => data['hint'] ?? '';
  List<String> get options => List<String>.from(data['options'] ?? []);
  int get answerIndex => (data['answerIndex'] as num? ?? 0).toInt();

  // codeforces
  int get contestId => (data['contestId'] as num? ?? 0).toInt();
  String get problemIndex => data['problemIndex'] ?? '';
}
