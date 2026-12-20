import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app/router.dart';
import 'app/theme.dart';
import 'data/settings_provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance(); // load saved settings
  runApp(
    ProviderScope(
      overrides: [sharedPrefsProvider.overrideWithValue(prefs)],
      child: const MyApp(),
    ),
  );
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsProvider);
    final isUrdu = settings.language == 'UR';
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Prayer & Qibla',
      theme: appTheme,
      darkTheme: darkTheme,
      themeMode: settings.themeMode,
      routerConfig: appRouter,
      // The locale decides the text direction: Urdu = right to left.
      // This flips EVERY screen's layout (Rows, padding, back arrows).
      locale: Locale(isUrdu ? 'ur' : 'en'),
      supportedLocales: const [Locale('en'), Locale('ur')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
    );
  }
}
