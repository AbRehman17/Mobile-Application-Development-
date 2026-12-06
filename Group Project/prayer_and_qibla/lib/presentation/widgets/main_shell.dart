import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../app/theme.dart';

class MainShell extends StatelessWidget {
  const MainShell({super.key, required this.child});
  final Widget child; // the current tab's screen

  static const _tabs = ['/', '/qibla', '/times', '/reminders', '/settings'];
  static const _labels = ['Home', 'Qibla', 'Times', 'Alerts', 'Settings'];

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width.clamp(0.0, 430.0);
    final s = width / 215;
    final location = GoRouterState.of(context).uri.path;
    final selected = _tabs.indexOf(location) < 0 ? 0 : _tabs.indexOf(location);

    return Scaffold(
      body: child,
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: const Color(0xFFFDF9F1),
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
                              color: i == selected
                                  ? gold
                                  : const Color(0xFFCBDDD2),
                              border: i == selected
                                  ? Border.all(color: deepGreen, width: 1.3 * s)
                                  : null,
                            ),
                          ),
                          SizedBox(height: 3 * s),
                          Text(
                            _labels[i],
                            style: TextStyle(
                              color: deepGreen,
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
