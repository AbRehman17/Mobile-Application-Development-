// The five prayers, in order.
const prayerNames = ['Fajr', 'Dhuhr', 'Asr', 'Maghrib', 'Isha'];

// One day of prayer times. Our own model: screens never see raw JSON.
class PrayerTimes {
  const PrayerTimes({required this.times});

  // e.g. {'Fajr': '05:10', 'Dhuhr': '11:58', ...} in 24-hour "HH:mm"
  final Map<String, String> times;

  DateTime _at(String name, DateTime now) {
    final parts = times[name]!.split(':');
    return DateTime(
      now.year,
      now.month,
      now.day,
      int.parse(parts[0]),
      int.parse(parts[1]),
    );
  }

  // The next prayer after "now". After Isha, it is tomorrow's Fajr.
  ({String name, DateTime at}) next(DateTime now) {
    for (final n in prayerNames) {
      final at = _at(n, now);
      if (at.isAfter(now)) return (name: n, at: at);
    }
    return (name: 'Fajr', at: _at('Fajr', now).add(const Duration(days: 1)));
  }
}
