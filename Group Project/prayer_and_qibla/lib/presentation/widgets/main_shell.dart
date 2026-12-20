import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/strings.dart';
import '../../app/theme.dart';
import '../../data/settings_provider.dart';

class MainShell extends ConsumerWidget {
  const MainShell({super.key, required this.child});
  final Widget child; // the current tab's screen

  static const _tabs = ['/', '/qibla', '/times', '/reminders', '/settings'];
  static const _keys = ['home', 'qibla', 'times', 'alerts', 'settings'];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final width = MediaQuery.of(context).size.width.clamp(0.0, 430.0);
    final s = width / 215;
    final p = Pal.of(context);
    final lang = ref.watch(settingsProvider).language;
    final location = GoRouterState.of(context).uri.path;
    final selected = _tabs.indexOf(location) < 0 ? 0 : _tabs.indexOf(location);

    return Scaffold(
      body: child,
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: p.bg,
          border: Border(
            top: BorderSide(color: gold, width: 1.5 * s),
          ),
        ),
        child: SafeArea(
          top: false,
          child: SizedBox(
            height: 44 * s,
            child: Row(
              children: [
                for (var i = 0; i < _tabs.length; i++)
                  Expanded(
                    child: InkWell(
                      onTap: () => context.go(_tabs[i]),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            width: 13 * s,
                            height: 13 * s,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: i == selected ? gold : p.pale,
                              border: i == selected
                                  ? Border.all(color: p.text, width: 1.3 * s)
                                  : null,
                            ),
                          ),
                          SizedBox(height: 3 * s),
                          Text(
                            t(lang, _keys[i]),
                            style: TextStyle(
                              color: p.text,
                              fontSize: 6 * s,
                              fontWeight: i == selected
                                  ? FontWeight.bold
                                  : FontWeight.normal,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
