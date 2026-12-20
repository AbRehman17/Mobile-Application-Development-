import 'prayer_times.dart';

// One day inside a month table: the day number and its five times.
class DayTimes {
  const DayTimes({required this.day, required this.times});
  final int day;
  final PrayerTimes times;
}
