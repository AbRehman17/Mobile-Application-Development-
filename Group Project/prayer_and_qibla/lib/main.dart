import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app/router.dart';
import 'app/theme.dart';
import 'data/settings_provider.dart';

void main() => runApp(const ProviderScope(child: MyApp()));

// ConsumerWidget: it watches the theme mode, so the whole app
// redraws in light or dark when the Settings switch changes.
class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mode = ref.watch(themeModeProvider);
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Prayer & Qibla',
      theme: appTheme,
      darkTheme: darkTheme,
      themeMode: mode,
      routerConfig: appRouter,
    );
  }
}
