import 'package:flutter/material.dart';

import '../../app/theme.dart';

class CenteredMessage extends StatelessWidget {
  const CenteredMessage({
    super.key,
    required this.icon,
    required this.title,
    this.message,
    this.buttons = const [],
  });
  final IconData icon;
  final String title;
  final String? message;
  final List<Widget> buttons;

  @override
  Widget build(BuildContext context) {
    final p = Pal.of(context);
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 430),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Icon(icon, size: 72, color: p.text),
              const SizedBox(height: 16),
              Text(
                title,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineSmall
                    ?.copyWith(color: p.text),
              ),
              if (message != null) ...[
                const SizedBox(height: 8),
                Text(
                  message!,
                  textAlign: TextAlign.center,
                  style: TextStyle(color: p.text),
                ),
              ],
              const SizedBox(height: 24),
              for (final b in buttons) ...[b, const SizedBox(height: 12)],
            ],
          ),
        ),
      ),
    );
  }
}
