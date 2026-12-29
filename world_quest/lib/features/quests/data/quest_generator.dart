import 'dart:convert';
import 'dart:math';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:http/http.dart' as http;

// You choose the places; AI would invent fake coordinates.
const campusCenter = GeoPoint(32.0138, 35.8728); // check this on Google Maps
const campusRadius = 300.0; // metres

GeoPoint randomSpot() {
  final random = Random();
  // sqrt spreads the points evenly instead of bunching them in the middle
  final distance = campusRadius * sqrt(random.nextDouble());
  final angle = random.nextDouble() * 2 * pi;

  // one degree of latitude is about 111,320 m
  final dLat = distance * cos(angle) / 111320;
  final dLng =
      distance * sin(angle) / (111320 * cos(campusCenter.latitude * pi / 180));

  return GeoPoint(campusCenter.latitude + dLat, campusCenter.longitude + dLng);
}

const _key = String.fromEnvironment('ZAI_KEY');

Future<Map<String, dynamic>> _ask(String prompt) async {
  if (_key.isEmpty) throw Exception('ZAI_KEY is missing.');

  final res = await http
      .post(
        Uri.parse('https://api.z.ai/api/paas/v4/chat/completions'),
        headers: {
          'Authorization': 'Bearer $_key',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'model': 'glm-4.7-flash',
          'messages': [
            {'role': 'user', 'content': prompt},
          ],
          'response_format': {'type': 'json_object'},
          'thinking': {'type': 'disabled'},
        }),
      )
      .timeout(const Duration(seconds: 60));

  if (res.statusCode != 200) {
    throw Exception('AI error ${res.statusCode}: ${res.body}');
  }
  final body = jsonDecode(utf8.decode(res.bodyBytes));
  return jsonDecode(body['choices'][0]['message']['content']);
}

Future<void> generateQuest(List<String> interests) async {
  final uid = FirebaseAuth.instance.currentUser!.uid;

  for (var attempt = 0; attempt < 3; attempt++) {
    final q = await _ask(
      'Write one short, easy riddle quiz for a university student '
      'interested in ${interests.join(", ")}. '
      'The riddle MUST be about one of these topics. '
      'Exactly 3 options, only one correct. answerIndex starts at 0. '
      'Reply only with JSON with keys: title, description, riddle, '
      'question, hint (strings), options (array of 3 strings), '
      'answerIndex (integer).',
    );

    // Check 1: structure
    final hasText = [
      'title',
      'description',
      'riddle',
      'question',
      'hint',
    ].every((k) => q[k] is String && (q[k] as String).isNotEmpty);
    final options = q['options'];
    final answer = q['answerIndex'];
    if (!hasText ||
        options is! List ||
        options.length != 3 ||
        !options.every((o) => o is String) ||
        options.toSet().length != 3 ||
        answer is! int ||
        answer < 0 ||
        answer > 2) {
      continue;
    }

    // Check 2: solve it without seeing the answer
    final check = await _ask(
      'Riddle: ${q['riddle']}\nQuestion: ${q['question']}\n'
      'Options (index from 0): ${jsonEncode(options)}\n'
      'Which is correct? Use -1 if none or more than one fits. '
      'Reply only with JSON: {"answerIndex": number}',
    );
    if (check['answerIndex'] != answer) continue;

    await FirebaseFirestore.instance.collection('users/$uid/quests').add({
      ...q,
      'type': 'quiz',
      'category': interests.first,
      'difficulty': 'Easy',
      'place': 'Campus spot',
      'location': randomSpot(),
      'radius': 80,
      'points': 10,
      'seconds': 480,
    });
    return;
  }
  throw Exception('Could not make a good quest. Try again.');
}
//KEY:
//578673a63aed46c0bd53d33fb8e81386.74gMAo5tnxIsIQ18
