import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/theme.dart';
import '../../data/settings_provider.dart';

class MethodScreen extends ConsumerStatefulWidget {
  const MethodScreen({super.key});
  @override
  ConsumerState<MethodScreen> createState() => _MethodScreenState();
}

class _MethodScreenState extends ConsumerState<MethodScreen> {
  // The row the user has tapped (a draft until Apply).
  late int selected = methodIds
      .indexOf(ref.read(settingsProvider).methodId)
      .clamp(0, 3);

  Widget _radio(bool on, double s, Pal p) => Container(
    width: 10 * s,
    height: 10 * s,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      color: p.surface,
      border: Border.all(color: on ? gold : p.text, width: 1.3 * s),
    ),
    child: on
        ? Center(
            child: Container(
              width: 4.5 * s,
              height: 4.5 * s,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: p.goldDark,
              ),
            ),
          )
        : null,
  );

  Widget _method(int i, double s, Pal p) {
    final on = i == selected;
    return GestureDetector(
      onTap: () => setState(() => selected = i),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        height: 22 * s,
        margin: EdgeInsets.only(bottom: 7 * s),
        padding: EdgeInsets.symmetric(horizontal: 11 * s),
        decoration: BoxDecoration(
          color: on ? p.selected : p.card,
          borderRadius: BorderRadius.circular(9 * s),
          border: Border.all(
            color: on ? gold : p.pale,
            width: on ? 1.8 * s : 1.2 * s,
          ),
        ),
        child: Row(
          children: [
            _radio(on, s, p),
            SizedBox(width: 10 * s),
            Expanded(
              child: Text(
                methodNames[i],
                style: TextStyle(
                  color: p.text,
                  fontSize: 7.8 * s,
                  fontWeight: on ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width.clamp(0.0, 430.0);
    final s = width / 215;
    final p = Pal.of(context);

    return Scaffold(
      backgroundColor: p.bg,
      appBar: AppBar(
        toolbarHeight: 44 * s,
        titleSpacing: 0,
        leading: IconButton(
          icon: Icon(Icons.chevron_left, size: 22 * s),
          onPressed: () => context.pop(),
        ),
        title: Text(
          'Calculation Method',
          style: TextStyle(fontSize: 12 * s, fontWeight: FontWeight.bold),
        ),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 430),
          child: Padding(
            padding: EdgeInsets.fromLTRB(12 * s, 14 * s, 12 * s, 18 * s),
            child: Column(
              children: [
                Expanded(
                  child: ListView(
                    children: [
                      Text(
                        'Choose a method',
                        style: TextStyle(
                          color: p.text,
                          fontSize: 9.5 * s,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 9 * s),
                      for (var i = 0; i < methodNames.length; i++)
                        _method(i, s, p),
                      SizedBox(height: 4 * s),
                      Container(
                        padding: EdgeInsets.all(10 * s),
                        decoration: BoxDecoration(
                          color: p.bg,
                          borderRadius: BorderRadius.circular(11 * s),
                          border: Border.all(color: gold, width: 1.6 * s),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Container(
                                  width: 10 * s,
                                  height: 10 * s,
                                  alignment: Alignment.center,
                                  decoration: const BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: gold,
                                  ),
                                  child: Text(
                                    'i',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 6.5 * s,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                SizedBox(width: 6 * s),
                                Text(
                                  'Why times can differ',
                                  style: TextStyle(
                                    color: p.text,
                                    fontSize: 8.5 * s,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 7 * s),
                            Text(
                              'Each method uses its own Fajr and Isha angles, so times can differ by a few minutes. Pakistan commonly uses Karachi.',
                              style: TextStyle(
                                color: p.text,
                                fontSize: 6.8 * s,
                                height: 1.4,
                              ),
                            ),
                            SizedBox(height: 6 * s),
                            Text(
                              'Data: Aladhan API',
                              style: TextStyle(
                                color: p.text,
                                fontSize: 6.8 * s,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 10 * s),
                SizedBox(
                  width: double.infinity,
                  height: 34 * s,
                  child: FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: p.accent,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(13 * s),
                      ),
                    ),
                    onPressed: () {
                      // APPLY: save the method. Home and Timetable refetch.
                      ref
                          .read(settingsProvider.notifier)
                          .setMethod(methodIds[selected]);
                      context.pop();
                    },
                    child: Text(
                      'Apply',
                      style: TextStyle(
                        fontSize: 8.5 * s,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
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
