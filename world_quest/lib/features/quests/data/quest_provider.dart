import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:geolocator/geolocator.dart';

import 'codeforces_service.dart';
import 'quest.dart';

class QuestProvider extends ChangeNotifier {
  final _db = FirebaseFirestore.instance;
  StreamSubscription<Position>? _sub;
  List<Quest> _quests = [];
  Set<String> _done = {};
  Position? position;
  Quest? active;
  DateTime? startedAt;
  String? error;
  bool loading = false;
  bool busy = false;

  List<Quest> get quests => _quests;
  bool isDone(Quest q) => _done.contains(q.id);
  Quest? byId(String id) => _quests.where((q) => q.id == id).firstOrNull;

  /// The nearest quest not completed yet.
  Quest? get next {
    if (active != null) return active;
    final open = _quests.where((q) => !_done.contains(q.id)).toList();
    if (position != null) {
      open.sort((a, b) => distanceTo(a)!.compareTo(distanceTo(b)!));
    }
    return open.isEmpty ? null : open.first;
  }

  double? distanceTo(Quest q) => position == null
      ? null
      : Geolocator.distanceBetween(
          position!.latitude,
          position!.longitude,
          q.location.latitude,
          q.location.longitude,
        );

  // Set to false to test the real distance check.
  static const _skipLocationCheck = true;

  bool canStart(Quest q) {
    if (kDebugMode && _skipLocationCheck) return true;

    final p = position;
    return p != null &&
        (kReleaseMode ? !p.isMocked : true) &&
        p.accuracy <= 50 &&
        distanceTo(q)! <= q.radius;
  }

  Future<void> load() async {
    loading = true;
    error = null;
    notifyListeners();
    try {
      final uid = FirebaseAuth.instance.currentUser?.uid;
      if (uid == null) throw 'Please sign in to play quests.';
      final quests = await _db.collection('quests').get();
      final done = await _db.collection('users/$uid/completedQuests').get();
      final mine = await _db.collection('users/$uid/quests').get();
      _quests = [
        ...quests.docs,
        ...mine.docs,
      ].map((d) => Quest(d.id, d.data())).toList();
      _done = done.docs.map((d) => d.id).toSet();
      await _watchLocation();
    } catch (e) {
      error = e.toString();
    }
    loading = false;
    notifyListeners();
  }

  Future<void> _watchLocation() async {
    if (!await Geolocator.isLocationServiceEnabled()) {
      throw 'Turn on location services, then retry.';
    }
    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      throw 'Location permission is needed. Enable it in Settings.';
    }
    await _sub?.cancel();
    _sub =
        Geolocator.getPositionStream(
          locationSettings: const LocationSettings(
            accuracy: LocationAccuracy.high,
            distanceFilter: 5,
          ),
        ).listen(
          (p) {
            position = p;
            notifyListeners();
          },
          onError: (e) {
            position = null;
            error = e.toString();
            notifyListeners();
          },
        );
  }

  void start(Quest q) {
    if (!canStart(q)) return;
    active = q;
    startedAt = DateTime.now();
    notifyListeners();
  }

  void cancel() {
    active = null;
    notifyListeners();
  }

  int get secondsLeft => active == null
      ? 0
      : (active!.seconds - DateTime.now().difference(startedAt!).inSeconds)
            .clamp(0, active!.seconds);

  /// Returns a message to show the player.
  Future<String> submit({int? answer, String handle = ''}) async {
    final q = active;
    if (q == null || busy) return '';
    if (secondsLeft == 0) {
      cancel();
      return 'Time is up. Try again!';
    }
    busy = true;
    notifyListeners();
    try {
      if (q.type == 'codeforces') {
        if (handle.trim().isEmpty) return 'Enter your Codeforces handle.';
        final solved = await CodeforcesService().hasSolved(
          handle: handle.trim(),
          contestId: q.contestId,
          index: q.problemIndex,
          since: startedAt!,
        );
        if (!solved) return 'No accepted submission yet.';
      } else if (answer != q.answerIndex) {
        return 'Not quite. Try again!';
      }
      await _complete(q);
      return 'Quest complete! +${q.points} points';
    } catch (e) {
      return 'Could not submit: $e';
    } finally {
      busy = false;
      notifyListeners();
    }
  }

  // A transaction, so one quest can't be rewarded twice.
  Future<void> _complete(Quest q) async {
    final uid = FirebaseAuth.instance.currentUser!.uid;
    final user = _db.doc('users/$uid');
    final record = user.collection('completedQuests').doc(q.id);
    await _db.runTransaction((tx) async {
      if ((await tx.get(record)).exists) return;
      tx.set(record, {
        'points': q.points,
        'completedAt': FieldValue.serverTimestamp(),
      });
      tx.set(user, {
        'points': FieldValue.increment(q.points),
      }, SetOptions(merge: true));
    });
    _done.add(q.id);
    active = null;
  }

  @override
  void dispose() {
    _sub?.cancel();
    super.dispose();
  }
}
