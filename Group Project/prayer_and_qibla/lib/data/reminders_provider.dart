import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app_database.dart';
import 'drift_reminders_repository.dart';
import 'reminder.dart';
import 'reminders_repository.dart';

// The database. Opened once, closed when the app ends.
final databaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});

// THE ONE LINE you change when the data source changes.
final remindersRepositoryProvider = Provider<RemindersRepository>(
  (ref) => DriftRemindersRepository(ref.watch(databaseProvider)),
);

// The list, as a Stream. Screens get an AsyncValue<List<Reminder>>:
// loading, error or data.
final remindersProvider = StreamProvider<List<Reminder>>(
  (ref) => ref.watch(remindersRepositoryProvider).watchAll(),
);
