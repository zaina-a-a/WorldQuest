import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

class ProfileProvider extends ChangeNotifier {
  String name = '';
  String major = '';
  int points = 0;
  int questsDone = 0;
  int cardsOwned = 0;
  String? backgroundCard;
  List<String> ownedCards = [];
  Map<String, bool> questPrefs = {};
  List<String> interests = [];
  String? error;

  StreamSubscription? _authSub, _docSub;

  ProfileProvider() {
    _authSub = FirebaseAuth.instance.authStateChanges().listen((user) {
      _docSub?.cancel();
      _read(null);
      if (user == null) return;

      _docSub = _doc(user.uid).snapshots().listen(
        (snap) => _read(snap.data()),
        onError: (e) {
          error = 'Could not load your profile.';
          notifyListeners();
        },
      );
    });
  }

  void _read(Map<String, dynamic>? data) {
    name = data?['name'] ?? '';
    major = data?['major'] ?? '';
    points = data?['points'] ?? 0;
    questsDone = data?['questsDone'] ?? 0;
    cardsOwned = data?['cardsOwned'] ?? 0;
    questPrefs = Map<String, bool>.from(data?['questPrefs'] ?? {});
    interests = List<String>.from(data?['interests'] ?? []);
    error = null;
    backgroundCard = data?['backgroundCard'];
    ownedCards = List<String>.from(data?['ownedCards'] ?? ['Academic']);

    notifyListeners();
  }

  Future<void> chooseBackground(String folder) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;
    await _doc(user.uid)
        .set({'backgroundCard': folder}, SetOptions(merge: true));
  }

  DocumentReference<Map<String, dynamic>> _doc(String uid) =>
      FirebaseFirestore.instance.collection('users').doc(uid);

  Future<void> save({
    required String name,
    required String major,
    required Map<String, bool> questPrefs,
    required List<String> interests,
  }) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) throw StateError('Please sign in first.');
    await _doc(user.uid).set({
      if (name.trim().isNotEmpty) 'name': name.trim(),
      if (major.isNotEmpty) 'major': major,
      'questPrefs': questPrefs,
      'interests': interests,
    }, SetOptions(merge: true));
  }

  @override
  void dispose() {
    _authSub?.cancel();
    _docSub?.cancel();
    super.dispose();
  }
}
