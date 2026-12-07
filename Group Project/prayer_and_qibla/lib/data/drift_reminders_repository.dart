import 'package:drift/drift.dart';

import 'app_database.dart';
import 'reminder.dart';
import 'reminders_repository.dart';

// The ONLY file that knows Drift.
class DriftRemindersRepository implements RemindersRepository {
  DriftRemindersRepository(this._db);
  final AppDatabase _db;

  // database row -> our own model
  Reminder _toReminder(ReminderRow r) => Reminder(
    id: r.id,
    name: r.name,
    minutesBefore: r.minutesBefore,
    enabled: r.enabled,
    sound: r.sound,
    vibrate: r.vibrate,
    repeatDaily: r.repeatDaily,
    custom: r.custom,
  );

  @override
  Stream<List<Reminder>> watchAll() =>
      (_db.select(_db.reminderRows)..orderBy([(t) => OrderingTerm.asc(t.id)]))
          .watch() // emits again after EVERY change in the table
          .map((rows) => rows.map(_toReminder).toList());

  @override
  Future<void> add(String name, int minutesBefore) => _db
      .into(_db.reminderRows)
      .insert(
        ReminderRowsCompanion.insert(
          name: name,
          minutesBefore: Value(minutesBefore),
          custom: const Value(true),
        ),
      );

  @override
  Future<void> toggle(Reminder r) =>
      (_db.update(_db.reminderRows)..where((t) => t.id.equals(r.id))).write(
        ReminderRowsCompanion(enabled: Value(!r.enabled)),
      );

  @override
  Future<void> update(Reminder r) =>
      (_db.update(_db.reminderRows)..where((t) => t.id.equals(r.id))).write(
        ReminderRowsCompanion(
          minutesBefore: Value(r.minutesBefore),
          enabled: Value(r.enabled),
          sound: Value(r.sound),
          vibrate: Value(r.vibrate),
          repeatDaily: Value(r.repeatDaily),
        ),
      );

  @override
  Future<void> remove(int id) =>
      (_db.delete(_db.reminderRows)..where((t) => t.id.equals(id))).go();

  // Undo: insert it again WITH its old id, so it returns to the same position
  // (the list is ordered by id).
  @override
  Future<void> restore(Reminder r) => _db
      .into(_db.reminderRows)
      .insert(
        ReminderRowsCompanion(
          id: Value(r.id),
          name: Value(r.name),
          minutesBefore: Value(r.minutesBefore),
          enabled: Value(r.enabled),
          sound: Value(r.sound),
          vibrate: Value(r.vibrate),
          repeatDaily: Value(r.repeatDaily),
          custom: Value(r.custom),
        ),
      );
}
