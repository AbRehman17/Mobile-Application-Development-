import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;

import 'aladhan_repository.dart';
import 'month_times.dart';
import 'prayer_repository.dart';
import 'prayer_times.dart';
import 'settings_provider.dart';

// THE ONE LINE you change when the data source changes.
final prayerRepositoryProvider = Provider<PrayerRepository>(
  (ref) => AladhanRepository(http.Client()),
);

// The chosen city. null = no location yet (the "empty" state on Home).
// It starts from the saved Location setting ("Auto (GPS)" means Lahore
// until real GPS arrives in the hardware lab).
class CityNotifier extends Notifier<String?> {
  @override
  String? build() {
    final saved = ref.read(settingsProvider).location;
    return saved == 'Auto (GPS)' ? 'Lahore' : saved;
  }

  void set(String? city) => state = city;
}

final cityProvider = NotifierProvider<CityNotifier, String?>(CityNotifier.new);

// Today's times. Refetches when the city or the method changes.
final todayTimesProvider = FutureProvider<PrayerTimes>(
  (ref) {
    final city = ref.watch(cityProvider)!; // Home checks for null first
    final method = ref.watch(settingsProvider.select((s) => s.methodId));
    return ref.watch(prayerRepositoryProvider).today(city, 'Pakistan', method);
  },
  // Riverpod 3 only. Version 2? Delete this line.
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

// A whole month of times. Refetches when city, month or method changes.
final monthTimesProvider = FutureProvider<List<DayTimes>>(
  (ref) {
    final city = ref.watch(cityProvider) ?? 'Lahore';
    final m = ref.watch(monthProvider);
    final method = ref.watch(settingsProvider.select((s) => s.methodId));
    return ref
        .watch(prayerRepositoryProvider)
        .month(city, 'Pakistan', m.year, m.month, method);
  },
  // Riverpod 3 only. Version 2? Delete this line.
  retry: (count, error) => null,
);
