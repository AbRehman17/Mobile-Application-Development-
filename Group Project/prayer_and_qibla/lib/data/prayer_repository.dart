import 'month_times.dart';
import 'prayer_times.dart';

// A readable error. The screen shows its text.
class ApiException implements Exception {
  ApiException(this.message);
  final String message;
  @override
  String toString() => message;
}

// The contract. Screens only know THIS, never HTTP.
abstract class PrayerRepository {
  Future<PrayerTimes> today(String city, String country, int method);
  Future<List<DayTimes>> month(
    String city,
    String country,
    int year,
    int month,
    int method,
  );
}
