import 'dart:convert';
import 'package:http/http.dart' as http;

/// Public API: no key, at most 1 request every 2 seconds.
class CodeforcesService {
  Future<bool> hasSolved({
    required String handle,
    required int contestId,
    required String index,
    required DateTime since,
  }) async {
    final uri = Uri.https('codeforces.com', '/api/user.status',
        {'handle': handle, 'from': '1', 'count': '30'});
    final res = await http.get(uri).timeout(const Duration(seconds: 15));
    final body = jsonDecode(res.body);
    if (body['status'] != 'OK') {
      throw Exception(body['comment'] ?? 'Codeforces is unavailable');
    }
    // 60 s of slack in case the phone clock is slightly off.
    final from = since.millisecondsSinceEpoch ~/ 1000 - 60;
    return (body['result'] as List).any((s) =>
        s['verdict'] == 'OK' &&
        s['problem']['contestId'] == contestId &&
        s['problem']['index'] == index &&
        s['creationTimeSeconds'] >= from);
  }
}
