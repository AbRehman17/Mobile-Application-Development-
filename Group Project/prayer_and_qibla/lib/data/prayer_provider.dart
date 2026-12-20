import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;

import 'aladhan_repository.dart';
import 'location_service.dart';
import 'month_times.dart';
import 'place.dart';
import 'prayer_repository.dart';
import 'prayer_times.dart';
import 'settings_provider.dart';

// The repository provider connects the app to the Aladhan API.
final prayerRepositoryProvider = Provider<PrayerRepository>(
  (ref) => AladhanRepository(http.Client()),
);

// Manages the user's location.
// It can be a GPS location or a manually selected city.
class PlaceNotifier extends AsyncNotifier<Place?> {
  @override
  Future<Place?> build() async {
    final saved = ref.read(settingsProvider).location;

    // Check whether the user saved a city.
    final known = knownPlaces[saved];

    if (known != null) {
      return known;
    }

    // If Auto (GPS) is selected, request the current location.
    final pos = await currentPosition();

    return Place(
      name: 'My location',
      lat: pos.lat,
      lng: pos.lng,
      fromGps: true,
    );
  }

  // Save the selected city or Auto (GPS), then reload the location.
  void choose(String location) {
    ref.read(settingsProvider.notifier).setLocation(location);
    ref.invalidateSelf();
  }

  // Clear the current location.
  void clear() {
    state = const AsyncData(null);
  }
}

// Makes the location available to the whole application.
final placeProvider = AsyncNotifierProvider<PlaceNotifier, Place?>(
  PlaceNotifier.new,
);

// Today's prayer times.
// Refetches when the location or calculation method changes.
final todayTimesProvider = FutureProvider<PrayerTimes>((ref) async {
  final place = await ref.watch(placeProvider.future);

  if (place == null) {
    throw ApiException('No location');
  }

  final method = ref.watch(settingsProvider.select((s) => s.methodId));

  return ref.watch(prayerRepositoryProvider).today(place, method);
});

// Manages the currently selected month.
class MonthNotifier extends Notifier<DateTime> {
  @override
  DateTime build() {
    final now = DateTime.now();

    return DateTime(now.year, now.month);
  }

  // Move to the previous or next month.
  void shift(int delta) {
    state = DateTime(state.year, state.month + delta);
  }
}

final monthProvider = NotifierProvider<MonthNotifier, DateTime>(
  MonthNotifier.new,
);

// Monthly prayer timetable.
// If GPS fails, Lahore is used as the fallback location.
final monthTimesProvider = FutureProvider<List<DayTimes>>((ref) async {
  final lahore = knownPlaces['Lahore']!;

  Place place;

  try {
    place = await ref.watch(placeProvider.future) ?? lahore;
  } on LocationException {
    place = lahore;
  }

  final month = ref.watch(monthProvider);

  final method = ref.watch(settingsProvider.select((s) => s.methodId));

  return ref
      .watch(prayerRepositoryProvider)
      .month(place, month.year, month.month, method);
});
