import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import 'month_times.dart';
import 'prayer_repository.dart';
import 'prayer_times.dart';

// The ONLY file that knows the Aladhan API and HTTP.
class AladhanRepository implements PrayerRepository {
  AladhanRepository(this._client);
  final http.Client _client;

  // Method 1 = University of Islamic Sciences, Karachi.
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

  // "05:10 (PKT)" -> "05:10"
  PrayerTimes _parse(Map timings) => PrayerTimes(
    times: {
      for (final n in prayerNames) n: (timings[n] as String).split(' ').first,
    },
  );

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
    return _parse(timings);
  });

  @override
  Future<List<DayTimes>> month(
    String city,
    String country,
    int year,
    int month,
  ) => _guard(() async {
    final uri = Uri.https(
      'api.aladhan.com',
      '/v1/calendarByCity/$year/$month',
      {'city': city, 'country': country, 'method': _method},
    );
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
