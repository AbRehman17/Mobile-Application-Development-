// A place on Earth: either a chosen city or the user's GPS position.
class Place {
  const Place({
    required this.name,
    required this.lat,
    required this.lng,
    this.fromGps = false,
  });

  final String name;
  final double lat;
  final double lng;
  final bool fromGps;

  String get label => fromGps
      ? 'My location (${lat.toStringAsFixed(2)}, ${lng.toStringAsFixed(2)})'
      : '$name, Pakistan';
}

// Cities the user can pick by hand (no GPS needed).
const knownPlaces = {
  'Lahore': Place(name: 'Lahore', lat: 31.5497, lng: 74.3436),
  'Karachi': Place(name: 'Karachi', lat: 24.8607, lng: 67.0011),
  'Islamabad': Place(name: 'Islamabad', lat: 33.6844, lng: 73.0479),
};