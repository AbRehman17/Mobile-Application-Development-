import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;

import 'aladhan_repository.dart';
import 'prayer_repository.dart';
import 'prayer_times.dart';

// THE ONE LINE you change when the data source changes.
final prayerRepositoryProvider = Provider<PrayerRepository>(
  (ref) => AladhanRepository(http.Client()),
);

// The chosen city. null = no location yet (the "empty" state on Home).
class CityNotifier extends Notifier<String?> {
  @override
  String? build() => 'Lahore';

  void set(String? city) => state = city;
}

final cityProvider = NotifierProvider<CityNotifier, String?>(CityNotifier.new);

// Today's times. Refetches by itself when the city changes.
// A REST API gives ONE answer, so this is a FutureProvider (not a stream).
final todayTimesProvider = FutureProvider<PrayerTimes>(
  (ref) {
    final city = ref.watch(cityProvider)!; // Home checks for null first
    return ref.watch(prayerRepositoryProvider).today(city, 'Pakistan');
  },
  // Riverpod 3 only: show the error at once instead of retrying.
  // Version 2? Delete this line.
  retry: (count, error) => null,
);
