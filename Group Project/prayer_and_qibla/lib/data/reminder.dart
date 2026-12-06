class Reminder {
  const Reminder({
    required this.id,
    required this.name,
    this.minutesBefore = 0,
    this.enabled = true,
    this.sound = 'Adhan (short)',
    this.vibrate = true,
    this.repeatDaily = true,
    this.custom = false,
  });

  final int id;
  final String name;
  final int minutesBefore; // 0 = at prayer time
  final bool enabled;
  final String sound;
  final bool vibrate;
  final bool repeatDaily;
  final bool custom; // true = added by the user, can be deleted

  String get timingText =>
      minutesBefore == 0 ? 'At prayer time' : '$minutesBefore min before';

  Reminder copyWith({
    int? minutesBefore,
    bool? enabled,
    String? sound,
    bool? vibrate,
    bool? repeatDaily,
  }) => Reminder(
    id: id,
    name: name,
    minutesBefore: minutesBefore ?? this.minutesBefore,
    enabled: enabled ?? this.enabled,
    sound: sound ?? this.sound,
    vibrate: vibrate ?? this.vibrate,
    repeatDaily: repeatDaily ?? this.repeatDaily,
    custom: custom,
  );
}
