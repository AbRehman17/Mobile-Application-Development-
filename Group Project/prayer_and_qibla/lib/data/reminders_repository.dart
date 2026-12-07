import 'reminder.dart';

// The contract. Screens only know THIS, never Drift (or anything else).
abstract class RemindersRepository {
  Stream<List<Reminder>> watchAll();
  Future<void> add(String name, int minutesBefore);
  Future<void> toggle(Reminder r);
  Future<void> update(Reminder r);
  Future<void> remove(int id);
  Future<void> restore(Reminder r); // used by Undo
}
