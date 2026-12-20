import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/theme.dart';
import '../../data/month_times.dart';
import '../../data/prayer_provider.dart';
import '../../data/prayer_times.dart';
import '../../data/settings_provider.dart';
import '../../data/time_format.dart';

class TimetableScreen extends ConsumerWidget {
  const TimetableScreen({super.key});

  static const _headers = ['Day', 'Fajr', 'Dhur', 'Asr', 'Magh', 'Isha'];
  static const _months = [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];

  Widget _cell(
    String text,
    double s,
    Pal p, {
    bool bold = false,
    double size = 7,
  }) => Center(
    child: Text(
      text,
      textAlign: TextAlign.center,
      style: TextStyle(
        color: p.text,
        fontSize: size * s,
        fontWeight: bold ? FontWeight.bold : FontWeight.normal,
      ),
    ),
  );

  Widget _row(DayTimes d, bool isToday, double s, Pal p, bool use12h) =>
      Container(
        height: 21 * s,
        margin: EdgeInsets.only(bottom: 5 * s),
        decoration: BoxDecoration(
          color: isToday ? p.selected : p.card,
          borderRadius: BorderRadius.circular(7 * s),
          border: Border.all(
            color: isToday ? gold : Colors.transparent,
            width: 1.5 * s,
          ),
        ),
        child: Row(
          children: [
            Expanded(child: _cell('${d.day}', s, p, bold: true)),
            for (final n in prayerNames)
              Expanded(
                child: _cell(
                  formatTime(d.times.times[n]!, use12h),
                  s,
                  p,
                  size: use12h ? 5.6 : 7, // 12h text is longer: shrink it
                ),
              ),
          ],
        ),
      );

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final width = MediaQuery.of(context).size.width.clamp(0.0, 430.0);
    final s = width / 215;
    final p = Pal.of(context);
    final month = ref.watch(monthProvider);
    final async = ref.watch(monthTimesProvider);
    final st = ref.watch(settingsProvider);
    final now = DateTime.now();
    final viewingThisMonth = month.year == now.year && month.month == now.month;

    return Scaffold(
      backgroundColor: p.bg,
      appBar: AppBar(
        toolbarHeight: 44 * s,
        titleSpacing: 15 * s,
        title: Text(
          'Monthly Timetable',
          style: TextStyle(fontSize: 14 * s, fontWeight: FontWeight.bold),
        ),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 430),
          child: Column(
            children: [
              // Month row with working arrows
              Padding(
                padding: EdgeInsets.fromLTRB(10 * s, 12 * s, 10 * s, 6 * s),
                child: Row(
                  children: [
                    IconButton(
                      tooltip: 'Previous month',
                      icon: Icon(
                        Icons.chevron_left,
                        size: 16 * s,
                        color: p.text,
                      ),
                      onPressed: () =>
                          ref.read(monthProvider.notifier).shift(-1),
                    ),
                    Expanded(
                      child: Text(
                        '${_months[month.month - 1]} ${month.year}',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: p.text,
                          fontSize: 10 * s,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    IconButton(
                      tooltip: 'Next month',
                      icon: Icon(
                        Icons.chevron_right,
                        size: 16 * s,
                        color: p.text,
                      ),
                      onPressed: () =>
                          ref.read(monthProvider.notifier).shift(1),
                    ),
                  ],
                ),
              ),

              // Green header bar
              Container(
                height: 22 * s,
                margin: EdgeInsets.symmetric(horizontal: 10 * s),
                decoration: BoxDecoration(
                  color: p.accent,
                  borderRadius: BorderRadius.circular(7 * s),
                ),
                child: Row(
                  children: [
                    for (final h in _headers)
                      Expanded(
                        child: Center(
                          child: Text(
                            h,
                            style: TextStyle(
                              color: cream,
                              fontSize: 6.8 * s,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              SizedBox(height: 6 * s),

              // Loading, error or data
              Expanded(
                child: async.when(
                  loading: () =>
                      const Center(child: CircularProgressIndicator()),
                  error: (e, _) => Center(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'Could not load: $e',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: p.text),
                          ),
                          const SizedBox(height: 8),
                          FilledButton(
                            onPressed: () => ref.invalidate(monthTimesProvider),
                            child: const Text('Retry'),
                          ),
                        ],
                      ),
                    ),
                  ),
                  data: (days) => ListView(
                    padding: EdgeInsets.fromLTRB(10 * s, 0, 10 * s, 12 * s),
                    children: [
                      for (final d in days)
                        _row(
                          d,
                          viewingThisMonth && d.day == now.day,
                          s,
                          p,
                          st.use12h,
                        ),
                      SizedBox(height: 10 * s),
                      Text(
                        'Method: ${methodShortName(st.methodId)}  |  Source: Aladhan API',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: p.text, fontSize: 6.5 * s),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
