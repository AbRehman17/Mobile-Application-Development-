import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/theme.dart';
import '../../data/reminder.dart';
import '../../data/reminders_provider.dart';

class RemindersScreen extends ConsumerWidget {
  const RemindersScreen({super.key});

  Widget _row(BuildContext context, WidgetRef ref, Reminder r, double s) {
    final on = r.enabled;
    return GestureDetector(
      onTap: () => context.push('/edit-reminder/${r.id}'), // OPEN by id
      child: Container(
        height: 40 * s,
        margin: EdgeInsets.only(bottom: 8 * s),
        padding: EdgeInsets.symmetric(horizontal: 12 * s),
        decoration: BoxDecoration(
          color: on ? const Color(0xFFE9E1C9) : Colors.white,
          borderRadius: BorderRadius.circular(12 * s),
          border: Border.all(color: const Color(0xFFCBDDD2), width: 1.5 * s),
        ),
        child: Row(
          children: [
            Container(
              width: 12 * s,
              height: 12 * s,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: on ? gold : const Color(0xFFCBDDD2),
                border: Border.all(
                  color: on ? const Color(0xFF8A7420) : deepGreen,
                  width: 1.2 * s,
                ),
              ),
            ),
            SizedBox(width: 11 * s),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    r.name,
                    style: TextStyle(
                      color: deepGreen,
                      fontWeight: FontWeight.bold,
                      fontSize: 9.5 * s,
                    ),
                  ),
                  SizedBox(height: 2 * s),
                  Text(
                    r.timingText,
                    style: TextStyle(color: deepGreen, fontSize: 6.8 * s),
                  ),
                ],
              ),
            ),
            Transform.scale(
              scale: s * 0.75,
              child: Switch(
                value: on,
                activeThumbColor: Colors.white,
                activeTrackColor: deepGreen,
                inactiveThumbColor: Colors.white,
                inactiveTrackColor: const Color(0xFFCBDDD2),
                trackOutlineColor: const WidgetStatePropertyAll(
                  Colors.transparent,
                ),
                onChanged: (_) =>
                    ref.read(remindersProvider.notifier).toggle(r.id),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final reminders = ref.watch(remindersProvider); // redraws on change
    final width = MediaQuery.of(context).size.width.clamp(0.0, 430.0);
    final s = width / 215;

    return Scaffold(
      backgroundColor: const Color(0xFFFDF9F1),
      appBar: AppBar(
        toolbarHeight: 44 * s,
        titleSpacing: 15 * s,
        title: Text(
          'Reminders',
          style: TextStyle(fontSize: 14 * s, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            tooltip: 'Add reminder',
            icon: const Icon(Icons.add),
            onPressed: () => context.push('/add-reminder'),
          ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 430),
          child: ListView(
            padding: EdgeInsets.fromLTRB(10 * s, 12 * s, 10 * s, 12 * s),
            children: [
              Padding(
                padding: EdgeInsets.only(left: 4 * s, bottom: 10 * s),
                child: Text(
                  'Tap a prayer to edit its reminder',
                  style: TextStyle(color: deepGreen, fontSize: 7.2 * s),
                ),
              ),
              for (final r in reminders) _row(context, ref, r, s),
            ],
          ),
        ),
      ),
    );
  }
}
