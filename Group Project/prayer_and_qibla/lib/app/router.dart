import 'package:go_router/go_router.dart';

import '../presentation/screens/splash_screen.dart';
import '../presentation/screens/language_screen.dart';
import '../presentation/screens/permission_screen.dart';
import '../presentation/screens/home_screen.dart';
import '../presentation/screens/qibla_screen.dart';
import '../presentation/screens/timetable_screen.dart';
import '../presentation/screens/reminders_screen.dart';
import '../presentation/screens/add_reminder_screen.dart';
import '../presentation/screens/edit_reminders_screen.dart';
import '../presentation/screens/settings_screen.dart';
import '../presentation/screens/method_screen.dart';
import '../presentation/widgets/main_shell.dart';

final appRouter = GoRouter(
  initialLocation: '/splash',
  routes: [
    // First-launch flow and inner screens (no bottom bar)
    GoRoute(path: '/splash', builder: (c, s) => const SplashScreen()),
    GoRoute(path: '/language', builder: (c, s) => const LanguageScreen()),
    GoRoute(path: '/permission', builder: (c, s) => const PermissionScreen()),
    GoRoute(path: '/method', builder: (c, s) => const MethodScreen()),
    GoRoute(
      path: '/add-reminder',
      builder: (c, s) => const AddReminderScreen(),
    ),
    GoRoute(
      path: '/edit-reminder/:id', // the reminder's id travels in the path
      builder: (c, s) =>
          EditReminderScreen(id: int.parse(s.pathParameters['id']!)),
    ),

    // The 5 tabs share one bottom bar
    ShellRoute(
      builder: (c, s, child) => MainShell(child: child),
      routes: [
        GoRoute(path: '/', builder: (c, s) => const HomeScreen()),
        GoRoute(path: '/qibla', builder: (c, s) => const QiblaScreen()),
        GoRoute(path: '/times', builder: (c, s) => const TimetableScreen()),
        GoRoute(path: '/reminders', builder: (c, s) => const RemindersScreen()),
        GoRoute(path: '/settings', builder: (c, s) => const SettingsScreen()),
      ],
    ),
  ],
);
