// The API gives 24-hour "HH:mm". Show it in the format the user chose.
String formatTime(String hhmm, bool use12h) {
  if (!use12h) return hhmm;
  final parts = hhmm.split(':');
  final h = int.parse(parts[0]);
  final m = parts[1];
  final suffix = h >= 12 ? 'PM' : 'AM';
  final h12 = h % 12 == 0 ? 12 : h % 12;
  return '$h12:$m $suffix';
}
