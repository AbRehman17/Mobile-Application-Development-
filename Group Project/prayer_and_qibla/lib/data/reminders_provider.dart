import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'reminder.dart';

// ALL changes to the list happen in this one class.
class RemindersNotifier extends Notifier<List<Reminder>> {
  int _nextId = 6; // ids 1-5 are the prayers

  @override
  List<Reminder> build() => const [
    Reminder(id: 1, name: 'Fajr', minutesBefore: 10),
    Reminder(id: 2, name: 'Dhuhr', enabled: false),
    Reminder(id: 3, name: 'Asr', minutesBefore: 10),
    Reminder(id: 4, name: 'Maghrib'),
    Reminder(id: 5, name: 'Isha', minutesBefore: 15),
  ];

  void add(String name, int minutesBefore) {
    state = [
      ...state,
      Reminder(
        id: _nextId++,
        name: name,
        minutesBefore: minutesBefore,
        custom: true,
      ),
    ];
  }

  void toggle(int id) {
    state = [
      for (final r in state)
        if (r.id == id) r.copyWith(enabled: !r.enabled) else r,
    ];
  }

  void update(Reminder updated) {
    state = [
      for (final r in state)
        if (r.id == updated.id) updated else r,
    ];
  }

  void remove(int id) {
    state = state.where((r) => r.id != id).toList();
  }

  // UNDO: put a deleted reminder back at its old position.
  void insertAt(int index, Reminder r) {
    final list = [...state];
    list.insert(index.clamp(0, list.length), r);
    state = list;
  }
}

final remindersProvider = NotifierProvider<RemindersNotifier, List<Reminder>>(
  RemindersNotifier.new,
);
