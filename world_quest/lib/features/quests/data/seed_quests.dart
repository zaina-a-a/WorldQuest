import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

Future<void> seedQuests() async {
  print('UID: ${FirebaseAuth.instance.currentUser?.uid}');
  final quests = FirebaseFirestore.instance.collection('quests');
  const spot = GeoPoint(32.0138, 35.8728); // replace with real spots

  await quests.doc('binary_basics').set({
    'title': 'Binary Basics',
    'place': 'Library courtyard',
    'difficulty': 'Easy',
    'description': 'Warm up your IT brain.',
    'category': 'it',
    'type': 'quiz',
    'location': spot,
    'radius': 80,
    'points': 10,
    'seconds': 480,
    'riddle': 'I am 1010 in binary.',
    'question': 'What number am I?',
    'hint': 'Add 8 and 2.',
    'options': ['8', '10', '12'],
    'answerIndex': 1,
  });

  await quests.doc('watermelon').set({
    'title': 'Watermelon',
    'place': 'IT faculty',
    'difficulty': 'Medium',
    'description': 'Your first Codeforces challenge.',
    'category': 'problem_solving',
    'type': 'codeforces',
    'location': const GeoPoint(32.0141, 35.8728),
    'radius': 80,
    'points': 20,
    'seconds': 1800,
    'contestId': 4,
    'problemIndex': 'A',
  });
}
