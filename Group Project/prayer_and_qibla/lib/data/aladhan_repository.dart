import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import 'month_times.dart';
import 'place.dart';
import 'prayer_repository.dart';
import 'prayer_times.dart';

// The ONLY file that knows the Aladhan API and HTTP.
class AladhanRepository implements PrayerRepository {
  AladhanRepository(this._client);
  final http.Client _client;

  Future<T> _guard<T>(Future<T> Function() call) async {
    try {
      return await call().timeout(const Duration(seconds: 25));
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

  // "05:10 (PKT)" -> "05:10"
  PrayerTimes _parse(Map timings) => PrayerTimes(
    times: {
      for (final n in prayerNames) n: (timings[n] as String).split(' ').first,
    },
  );

  @override
  Future<PrayerTimes> today(Place place, int method) => _guard(() async {
    String two(int n) => n.toString().padLeft(2, '0');
    final d = DateTime.now();
    final date = '${two(d.day)}-${two(d.month)}-${d.year}';
    final uri = Uri.https('api.aladhan.com', '/v1/timings/$date', {
      'latitude': '${place.lat}',
      'longitude': '${place.lng}',
      'method': '$method',
    });
    final res = await _client.get(uri);
    if (res.statusCode != 200) {
      throw ApiException('Server said ${res.statusCode}');
    }
    final timings = (jsonDecode(res.body) as Map)['data']['timings'] as Map;
    return _parse(timings);
  });

  @override
  Future<List<DayTimes>> month(Place place, int year, int month, int method) =>
      _guard(() async {
        final uri = Uri.https('api.aladhan.com', '/v1/calendar/$year/$month', {
          'latitude': '${place.lat}',
          'longitude': '${place.lng}',
          'method': '$method',
        });
        final res = await _client.get(uri);
        if (res.statusCode != 200) {
          throw ApiException('Server said ${res.statusCode}');
        }
        final days = (jsonDecode(res.body) as Map)['data'] as List;
        return [
          for (final d in days)
            DayTimes(
              day: int.parse(d['date']['gregorian']['day'] as String),
              times: _parse(d['timings'] as Map),
            ),
        ];
      });
}
