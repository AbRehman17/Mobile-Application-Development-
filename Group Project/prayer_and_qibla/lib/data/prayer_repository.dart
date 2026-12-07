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
  Future<PrayerTimes> today(String city, String country);
}
