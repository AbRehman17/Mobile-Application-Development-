import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../app/theme.dart';
import '../../data/sample_data.dart';
import '../widgets/centered_message.dart';
import '../widgets/primary_button.dart';

enum HomeState { loading, empty, error, data }

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  HomeState state = HomeState.data;
  String city = 'Lahore, Pakistan';
  static const _cities = [
    'Lahore, Pakistan',
    'Karachi, Pakistan',
    'Islamabad, Pakistan',
  ];

  // Pretend to fetch: show "loading" for 1 second, then show the data.
  Future<void> _load() async {
    setState(() => state = HomeState.loading);
    await Future.delayed(const Duration(seconds: 1));
    if (mounted) setState(() => state = HomeState.data);
  }

  Future<void> _chooseCity() async {
    final choice = await showDialog<String>(
      context: context,
      builder: (c) => SimpleDialog(
        title: const Text('Choose city'),
        children: [
          for (final o in _cities)
            SimpleDialogOption(
              onPressed: () => Navigator.pop(c, o),
              child: Text(o),
            ),
        ],
      ),
    );
    if (choice != null && mounted) {
      setState(() => city = choice);
      await _load();
    }
  }

  void _showSaved() {
    setState(() => state = HomeState.data);
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Showing saved times')));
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
          'Today',
          style: TextStyle(fontSize: 14 * s, fontWeight: FontWeight.bold),
        ),
        actions: [
          // Temporary: jump to each state for screenshots.
          // Delete this before the final release.
          PopupMenuButton<HomeState>(
            icon: const Icon(Icons.bug_report),
            onSelected: (v) => setState(() => state = v),
            itemBuilder: (_) => [
              for (final v in HomeState.values)
                PopupMenuItem(value: v, child: Text(v.name)),
            ],
          ),
        ],
      ),
      body: switch (state) {
        HomeState.loading => const Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircularProgressIndicator(color: deepGreen),
              SizedBox(height: 16),
              Text('Getting prayer times...'),
              Text('Finding your location...'),
            ],
          ),
        ),
        HomeState.empty => CenteredMessage(
          icon: Icons.location_off,
          title: 'No location yet',
          message: 'Turn on location or pick your city to see today\'s prayer times.',
          buttons: [
            PrimaryButton(label: 'Turn on location', onPressed: _load),
            OutlinedButton(
              onPressed: _chooseCity,
              child: const Text('Choose city'),
            ),
          ],
        ),
        HomeState.error => CenteredMessage(
          icon: Icons.error_outline,
          title: 'Could not load times',
          message: 'Check your internet and try again.',
          buttons: [
            PrimaryButton(label: 'Retry', onPressed: _load),
            OutlinedButton(
              onPressed: _showSaved,
              child: const Text('Show saved times'),
            ),
          ],
        ),
        HomeState.data => _HomeData(s: s, city: city),
      },
    );
  }
}

class _HomeData extends StatelessWidget {
  const _HomeData({required this.s, required this.city});
  final double s; // scale factor (screen width / 215)
  final String city;

  static const _nextPrayer = 'Asr'; // fake data for now

  Widget _prayerRow(String name, String time) {
    final next = name == _nextPrayer;
    return Container(
      height: 28 * s,
      margin: EdgeInsets.only(bottom: 7 * s),
      padding: EdgeInsets.symmetric(horizontal: 11 * s),
      decoration: BoxDecoration(
        color: next ? const Color(0xFFF1E4B0) : const Color(0xFFE9E1C9),
        borderRadius: BorderRadius.circular(10 * s),
        border: Border.all(
          color: next ? gold : Colors.transparent,
          width: 1.8 * s,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 9 * s,
            height: 9 * s,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: next ? gold : const Color(0xFFCBDDD2),
              border: Border.all(
                color: next ? const Color(0xFF8A7420) : deepGreen,
                width: 1.1 * s,
              ),
            ),
          ),
          SizedBox(width: 9 * s),
          Expanded(
            child: Text(
              name,
              style: TextStyle(
                color: deepGreen,
                fontWeight: FontWeight.bold,
                fontSize: 8.5 * s,
              ),
            ),
          ),
          Text(
            time,
            style: TextStyle(
              color: deepGreen,
              fontWeight: FontWeight.bold,
              fontSize: 8.5 * s,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) => Center(
    child: ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 430),
      child: ListView(
        padding: EdgeInsets.fromLTRB(13 * s, 12 * s, 13 * s, 12 * s),
        children: [
          // Location + date row
          Row(
            children: [
              Icon(Icons.location_on, size: 11 * s, color: deepGreen),
              SizedBox(width: 3 * s),
              Text(
                city,
                style: TextStyle(
                  color: deepGreen,
                  fontWeight: FontWeight.bold,
                  fontSize: 7.5 * s,
                ),
              ),
              const Spacer(),
              Text(
                'Sun 15 Nov',
                style: TextStyle(color: deepGreen, fontSize: 7 * s),
              ),
            ],
          ),
          SizedBox(height: 8 * s),

          // Next prayer card
          Container(
            padding: EdgeInsets.all(12 * s),
            decoration: BoxDecoration(
              color: deepGreen,
              borderRadius: BorderRadius.circular(14 * s),
              border: Border.all(color: gold, width: 1.2 * s),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'NEXT PRAYER',
                        style: TextStyle(
                          color: gold,
                          fontSize: 6 * s,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1 * s,
                        ),
                      ),
                      SizedBox(height: 4 * s),
                      Text(
                        'Asr  14:55',
                        style: TextStyle(
                          color: cream,
                          fontSize: 16 * s,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 2 * s),
                      Text(
                        'in 01:24:10',
                        style: TextStyle(color: gold, fontSize: 6.5 * s),
                      ),
                    ],
                  ),
                ),
                Container(
                  width: 28 * s,
                  height: 28 * s,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: gold, width: 1.5 * s),
                  ),
                  child: Icon(Icons.schedule, size: 17 * s, color: gold),
                ),
              ],
            ),
          ),
          SizedBox(height: 10 * s),

          // Five prayer rows
          for (final p in prayers) _prayerRow(p.$1, p.$2),

          SizedBox(height: 3 * s),

          // Method note with dashed gold border
          GestureDetector(
            onTap: () => context.push('/method'),
            child: CustomPaint(
              foregroundPainter: _DashedRRectPainter(
                color: gold,
                radius: 10 * s,
                strokeWidth: 1.3 * s,
                dash: 4 * s,
                gap: 3 * s,
              ),
              child: Container(
                padding: EdgeInsets.all(10 * s),
                decoration: BoxDecoration(
                  color: const Color(0xFFF6EFD6),
                  borderRadius: BorderRadius.circular(10 * s),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 9 * s,
                      height: 9 * s,
                      alignment: Alignment.center,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: gold,
                      ),
                      child: Text(
                        'i',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 6 * s,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    SizedBox(width: 6 * s),
                    Expanded(
                      child: Text(
                        'Method: Karachi (Univ. of Islamic Sciences).\nTap to change.',
                        style: TextStyle(
                          color: deepGreen,
                          fontSize: 6.5 * s,
                          height: 1.4,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

/// Flutter has no built-in dashed border, so we draw one.
class _DashedRRectPainter extends CustomPainter {
  _DashedRRectPainter({
    required this.color,
    required this.radius,
    required this.strokeWidth,
    required this.dash,
    required this.gap,
  });
  final Color color;
  final double radius, strokeWidth, dash, gap;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;
    final path = Path()
      ..addRRect(
        RRect.fromRectAndRadius(Offset.zero & size, Radius.circular(radius)),
      );
    for (final metric in path.computeMetrics()) {
      double d = 0;
      while (d < metric.length) {
        canvas.drawPath(metric.extractPath(d, d + dash), paint);
        d += dash + gap;
      }
    }
  }

  @override
  bool shouldRepaint(covariant _DashedRRectPainter old) => false;
}
