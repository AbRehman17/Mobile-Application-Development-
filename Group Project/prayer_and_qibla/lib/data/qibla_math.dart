import 'dart:math';

// Direction from (lat, lng) to the Kaaba, in degrees clockwise from North.
// Great-circle initial bearing formula. Lahore gives about 266 degrees.
double qiblaBearing(double lat, double lng) {
  const kaabaLat = 21.4225;
  const kaabaLng = 39.8262;
  final phi1 = lat * pi / 180;
  final phi2 = kaabaLat * pi / 180;
  final dLng = (kaabaLng - lng) * pi / 180;
  final y = sin(dLng) * cos(phi2);
  final x = cos(phi1) * sin(phi2) - sin(phi1) * cos(phi2) * cos(dLng);
  return (atan2(y, x) * 180 / pi + 360) % 360;
}
