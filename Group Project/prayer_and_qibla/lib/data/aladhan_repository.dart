import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import 'prayer_repository.dart';
import 'prayer_times.dart';

// The ONLY file that knows the Aladhan API and HTTP.
class AladhanRepository implements PrayerRepository {
  AladhanRepository(this._client);
  final http.Client _client;

  // Method 1 = University of Islamic Sciences, Karachi (same as the app says).
  static const _method = '1';

  // Turns every failure into a short readable message.
  Future<T> _guard<T>(Future<T> Function() call) async {
    try {
      return await call().timeout(const Duration(seconds: 10));
    } on TimeoutException {
      throw ApiException('Request timed out');
    } on http.ClientException {
      throw ApiException('No connection');
    } on ApiException {
      rethrow;
    } catch (_) {
      throw ApiException('Bad data from the server');
    }
  }

  @override
  Future<PrayerTimes> today(String city, String country) => _guard(() async {
    final uri = Uri.https('api.aladhan.com', '/v1/timingsByCity', {
      'city': city,
      'country': country,
      'method': _method,
    });
    final res = await _client.get(uri);
    if (res.statusCode != 200) {
      throw ApiException('Server said ${res.statusCode}');
    }
    final timings = (jsonDecode(res.body) as Map)['data']['timings'] as Map;

    // Some responses look like "05:10 (PKT)": keep only "05:10".
    String clean(String key) => (timings[key] as String).split(' ').first;

    return PrayerTimes(times: {for (final n in prayerNames) n: clean(n)});
  });
}
