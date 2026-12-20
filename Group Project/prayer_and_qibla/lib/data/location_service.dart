import 'package:geolocator/geolocator.dart';

// A readable error. The screen shows its text.
class LocationException implements Exception {
  LocationException(this.message);
  final String message;
  @override
  String toString() => message;
}

// The ONLY file that knows the geolocator package.
Future<({double lat, double lng})> currentPosition() async {
  try {
    if (!await Geolocator.isLocationServiceEnabled()) {
      throw LocationException('Location is turned off');
    }
    var perm = await Geolocator.checkPermission();
    if (perm == LocationPermission.denied) {
      perm = await Geolocator.requestPermission(); // shows the permission popup
    }
    if (perm == LocationPermission.denied) {
      throw LocationException('Location permission was denied');
    }
    if (perm == LocationPermission.deniedForever) {
      throw LocationException(
        'Location is blocked. Allow it in your browser or phone settings',
      );
    }
    final pos = await Geolocator.getCurrentPosition(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.low,
        timeLimit: Duration(seconds: 15),
      ),
    );
    return (lat: pos.latitude, lng: pos.longitude);
  } on LocationException {
    rethrow;
  } catch (_) {
    throw LocationException('Could not get your location');
  }
}
