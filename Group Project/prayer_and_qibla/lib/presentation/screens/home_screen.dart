import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/theme.dart';
import '../../data/place.dart';
import '../../data/prayer_provider.dart';
import '../../data/prayer_times.dart';
import '../../data/settings_provider.dart';
import '../../data/time_format.dart';
import '../widgets/centered_message.dart';
import '../widgets/primary_button.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});
  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  Timer? _ticker;
  DateTime _now = DateTime.now();

  @override
  void initState() {
    super.initState();
    // Redraw every second so the countdown moves.
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() => _now = DateTime.now());
    });
  }

  @override
  void dispose() {
    _ticker?.cancel();
    super.dispose();
  }

  Future<void> _chooseCity() async {
    final choice = await showDialog<String>(
      context: context,
      builder: (c) => SimpleDialog(
        title: const Text('Choose city'),
        children: [
          for (final o in knownPlaces.keys)
            SimpleDialogOption(
              onPressed: () => Navigator.pop(c, o),
              child: Text('$o, Pakistan'),
            ),
        ],
      ),
    );
    if (choice != null) ref.read(placeProvider.notifier).choose(choice);
  }

  // Asks the device for GPS (the browser or phone shows a permission popup).
  void _turnOnLocation() =>
      ref.read(placeProvider.notifier).choose('Auto (GPS)');

  void _showSaved() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('No saved times yet. Offline saving comes later.'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width.clamp(0.0, 430.0);
    final s = width / 215;
    final p = Pal.of(context);
    final st = ref.watch(settingsProvider);

    Widget loading() => Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const CircularProgressIndicator(),
          const SizedBox(height: 16),
          Text('Getting prayer times...', style: TextStyle(color: p.text)),
          Text('Finding your location...', style: TextStyle(color: p.text)),
        ],
      ),
    );

    // EMPTY: GPS off / denied / nothing chosen
    Widget empty(String? reason) => CenteredMessage(
      icon: Icons.location_off,
      title: 'No location yet',
      message:
          reason ??
          'Turn on location or pick your city to see today\'s prayer times.',
      buttons: [
        PrimaryButton(label: 'Turn on location', onPressed: _turnOnLocation),
        OutlinedButton(
          onPressed: _chooseCity,
          child: const Text('Choose city'),
        ),
      ],
    );

    // Two layers of real data: the place (GPS), then the times (API)
    final body = ref
        .watch(placeProvider)
        .when(
          loading: loading,
          error: (e, _) => empty('$e'),
          data: (place) => place == null
              ? empty(null)
              : ref
                    .watch(todayTimesProvider)
                    .when(
                      loading: loading,
                      error: (e, _) => CenteredMessage(
                        icon: Icons.error_outline,
                        title: 'Could not load times',
                        message: '$e. Check your internet and try again.',
                        buttons: [
                          PrimaryButton(
                            label: 'Retry',
                            onPressed: () => ref.invalidate(todayTimesProvider),
                          ),
                          OutlinedButton(
                            onPressed: _showSaved,
                            child: const Text('Show saved times'),
                          ),
                        ],
                      ),
                      data: (times) => _HomeData(
                        s: s,
                        p: p,
                        place: place,
                        times: times,
                        now: _now,
                        use12h: st.use12h,
                        methodName: methodShortName(st.methodId),
                      ),
                    ),
        );

    return Scaffold(
      backgroundColor: p.bg,
      appBar: AppBar(
        toolbarHeight: 44 * s,
        titleSpacing: 15 * s,
        title: Text(
          'Today',
          style: TextStyle(fontSize: 14 * s, fontWeight: FontWeight.bold),
        ),
        actions: [
          // Temporary, for screenshots. Delete before the final release.
          PopupMenuButton<String>(
            icon: const Icon(Icons.bug_report),
            onSelected: (v) {
              if (v == 'empty') ref.read(placeProvider.notifier).clear();
              if (v == 'reload') ref.invalidate(todayTimesProvider);
            },
            itemBuilder: (_) => const [
              PopupMenuItem(value: 'empty', child: Text('Show empty state')),
              PopupMenuItem(value: 'reload', child: Text('Reload times')),
            ],
          ),
        ],
      ),
      body: body,
    );
  }
}

class _HomeData extends StatelessWidget {
  const _HomeData({
    required this.s,
    required this.p,
    required this.place,
    required this.times,
    required this.now,
    required this.use12h,
    required this.methodName,
  });
  final double s;
  final Pal p;
  final Place place;
  final PrayerTimes times;
  final DateTime now;
  final bool use12h;
  final String methodName;

  static String _dateText(DateTime d) {
    const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return '${days[d.weekday - 1]} ${d.day} ${months[d.month - 1]}';
  }

  static String _countdown(Duration d) {
    String two(int n) => n.toString().padLeft(2, '0');
    return '${two(d.inHours)}:${two(d.inMinutes % 60)}:${two(d.inSeconds % 60)}';
  }

  Widget _prayerRow(String name, String time, bool next) {
    return Container(
      height: 28 * s,
      margin: EdgeInsets.only(bottom: 7 * s),
      padding: EdgeInsets.symmetric(horizontal: 11 * s),
      decoration: BoxDecoration(
        color: next ? p.selected : p.card,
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
              color: next ? gold : p.pale,
              border: Border.all(
                color: next ? p.goldDark : p.text,
                width: 1.1 * s,
              ),
            ),
          ),
          SizedBox(width: 9 * s),
          Expanded(
            child: Text(
              name,
              style: TextStyle(
                color: p.text,
                fontWeight: FontWeight.bold,
                fontSize: 8.5 * s,
              ),
            ),
          ),
          Text(
            time,
            style: TextStyle(
              color: p.text,
              fontWeight: FontWeight.bold,
              fontSize: 8.5 * s,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final next = times.next(now);
    final remaining = next.at.difference(now);

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 430),
        child: ListView(
          padding: EdgeInsets.fromLTRB(13 * s, 12 * s, 13 * s, 12 * s),
          children: [
            // Location + date row
            Row(
              children: [
                Icon(Icons.location_on, size: 11 * s, color: p.text),
                SizedBox(width: 3 * s),
                Flexible(
                  child: Text(
                    place.label,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: p.text,
                      fontWeight: FontWeight.bold,
                      fontSize: 7.5 * s,
                    ),
                  ),
                ),
                SizedBox(width: 6 * s),
                const Spacer(),
                Text(
                  _dateText(now),
                  style: TextStyle(color: p.text, fontSize: 7 * s),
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
                          '${next.name}  ${formatTime(times.times[next.name]!, use12h)}',
                          style: TextStyle(
                            color: cream,
                            fontSize: 16 * s,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 2 * s),
                        Text(
                          'in ${_countdown(remaining)}',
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

            for (final n in prayerNames)
              _prayerRow(
                n,
                formatTime(times.times[n]!, use12h),
                n == next.name,
              ),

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
                    color: p.dark
                        ? const Color(0xFF2A281A)
                        : const Color(0xFFF6EFD6),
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
                          'Method: $methodName.\nTap to change.',
                          style: TextStyle(
                            color: p.text,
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
