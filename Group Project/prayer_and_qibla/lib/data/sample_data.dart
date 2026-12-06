// data/sample_data.dart
const prayers = [
  ('Fajr', '05:10'),
  ('Dhuhr', '11:58'),
  ('Asr', '14:55'),
  ('Maghrib', '17:08'),
  ('Isha', '18:35'),
];

const reminderSettings = [
  ('Fajr', '10 min before'),
  ('Dhuhr', 'At prayer time'),
  ('Asr', '10 min before'),
  ('Maghrib', 'At prayer time'),
  ('Isha', '15 min before'),
];

const methods = [
  'Karachi (Pakistan)',
  'Muslim World League',
  'ISNA (North America)',
  'Umm al-Qura (Makkah)',
];

// 9 fake days: 12 to 20 Nov
final timetable = List.generate(
  9,
  (i) => ['${12 + i}', '05:${10 + i}', '11:57', '14:55', '17:08', '18:35'],
);
