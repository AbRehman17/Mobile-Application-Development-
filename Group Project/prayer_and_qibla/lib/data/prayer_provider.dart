import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;

import 'aladhan_repository.dart';
import 'month_times.dart';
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
final todayTimesProvider = FutureProvider<PrayerTimes>(
  (ref) {
    final city = ref.watch(cityProvider)!; // Home checks for null first
    return ref.watch(prayerRepositoryProvider).today(city, 'Pakistan');
  },
  // Riverpod 3 only: show the error at once instead of retrying.
  // Version 2? Delete this line.
  retry: (count, error) => null,
);

// The month shown on the Timetable (always day 1 of that month).
class MonthNotifier extends Notifier<DateTime> {
  @override
  DateTime build() {
    final n = DateTime.now();
    return DateTime(n.year, n.month);
  }

  // delta = -1 (previous month) or +1 (next month)
  void shift(int delta) => state = DateTime(state.year, state.month + delta);
}

final monthProvider = NotifierProvider<MonthNotifier, DateTime>(
  MonthNotifier.new,
);

// A whole month of times. Refetches when the city OR the month changes.
final monthTimesProvider = FutureProvider<List<DayTimes>>(
  (ref) {
    final city = ref.watch(cityProvider) ?? 'Lahore';
    final m = ref.watch(monthProvider);
    return ref
        .watch(prayerRepositoryProvider)
        .month(city, 'Pakistan', m.year, m.month);
  },
  // Riverpod 3 only. Version 2? Delete this line.
  retry: (count, error) => null,
);
