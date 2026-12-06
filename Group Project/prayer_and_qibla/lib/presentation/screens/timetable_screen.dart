import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../../data/sample_data.dart';

class TimetableScreen extends StatelessWidget {
  const TimetableScreen({super.key});

  // false = pale dashes like the wireframe, true = show the fake times
  static const bool showTimes = false;
  static const String today = '15';
  static const headers = ['Day', 'Fajr', 'Dhur', 'Asr', 'Magh', 'Isha'];

  // One cell: either a little dash (wireframe) or the time text
  Widget _cell(String text, bool isToday, double s, {bool bold = false}) {
    if (showTimes || bold) {
      return Text(
        text,
        textAlign: TextAlign.center,
        style: TextStyle(
          color: deepGreen,
          fontSize: 7 * s,
          fontWeight: bold ? FontWeight.bold : FontWeight.normal,
        ),
      );
    }
    return Center(
      child: Container(
        width: 16 * s,
        height: 4 * s,
        decoration: BoxDecoration(
          color: isToday ? gold : const Color(0xFFCBDDD2),
          borderRadius: BorderRadius.circular(3 * s),
        ),
      ),
    );
  }

  Widget _row(List<String> r, double s) {
    final isToday = r[0] == today;
    return Container(
      height: 21 * s,
      margin: EdgeInsets.only(bottom: 5 * s),
      decoration: BoxDecoration(
        color: isToday ? const Color(0xFFF1E4B0) : const Color(0xFFE9E1C9),
        borderRadius: BorderRadius.circular(7 * s),
        border: Border.all(
          color: isToday ? gold : Colors.transparent,
          width: 1.5 * s,
        ),
      ),
      child: Row(
        children: [
          for (var i = 0; i < r.length; i++)
            Expanded(child: _cell(r[i], isToday, s, bold: i == 0)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width.clamp(0.0, 430.0);
    final s = width / 215;

    return Scaffold(
      backgroundColor: const Color(0xFFFDF9F1),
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
          child: ListView(
            padding: EdgeInsets.fromLTRB(10 * s, 12 * s, 10 * s, 12 * s),
            children: [
              // Month row with arrows
              Row(
                children: [
                  Icon(Icons.chevron_left, size: 16 * s, color: deepGreen),
                  Expanded(
                    child: Text(
                      'November 2026',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: deepGreen,
                        fontSize: 10 * s,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Icon(Icons.chevron_right, size: 16 * s, color: deepGreen),
                ],
              ),
              SizedBox(height: 10 * s),

              // Green header bar
              Container(
                height: 22 * s,
                margin: EdgeInsets.only(bottom: 6 * s),
                decoration: BoxDecoration(
                  color: deepGreen,
                  borderRadius: BorderRadius.circular(7 * s),
                ),
                child: Row(
                  children: [
                    for (final h in headers)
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

              // Day rows (they share the width, so no horizontal scroll)
              for (final r in timetable) _row(r, s),

              SizedBox(height: 20 * s),
              Text(
                'Method: Karachi  |  Source: Aladhan API',
                textAlign: TextAlign.center,
                style: TextStyle(color: deepGreen, fontSize: 6.5 * s),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
