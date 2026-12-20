import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter_compass/flutter_compass.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/theme.dart';
import '../../data/place.dart';
import '../../data/prayer_provider.dart';
import '../../data/qibla_math.dart';

class QiblaScreen extends ConsumerStatefulWidget {
  const QiblaScreen({super.key});
  @override
  ConsumerState<QiblaScreen> createState() => _QiblaScreenState();
}

class _QiblaScreenState extends ConsumerState<QiblaScreen> {
  StreamSubscription<CompassEvent>? _sub;
  double?
  _heading; // where the phone points, degrees from North (null = no sensor)

  @override
  void initState() {
    super.initState();
    // The compass sensor exists on phones only, not in the browser.
    if (!kIsWeb) {
      _sub = FlutterCompass.events?.listen((e) {
        if (mounted) setState(() => _heading = e.heading);
      });
    }
  }

  @override
  void dispose() {
    _sub?.cancel(); // always stop listening when the screen closes
    super.dispose();
  }

  Widget _dir(String t, Alignment a, double s, Pal p, {bool bold = false}) =>
      Align(
        alignment: a,
        child: Padding(
          padding: EdgeInsets.all(16 * s),
          child: Text(
            t,
            style: TextStyle(
              color: p.text,
              fontSize: (bold ? 9 : 7.5) * s,
              fontWeight: bold ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ),
      );

  Widget _kaaba(double s) => Container(
    width: 13 * s,
    height: 15 * s,
    decoration: BoxDecoration(
      color: deepGreen,
      borderRadius: BorderRadius.circular(2 * s),
      border: Border.all(color: gold, width: 1 * s),
    ),
    child: Align(
      alignment: const Alignment(0, -0.4),
      child: Container(height: 2 * s, color: gold),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width.clamp(0.0, 430.0);
    final s = width / 215;
    final p = Pal.of(context);
    final compass = 160 * s;

    // Where are we? GPS place, or Lahore if GPS is not available.
    final placeAsync = ref.watch(placeProvider);
    final place = placeAsync.value ?? knownPlaces['Lahore']!;
    final placeLabel = placeAsync.isLoading
        ? 'Finding location...'
        : placeAsync.value == null
        ? 'Lahore (default)'
        : place.fromGps
        ? 'Your location (GPS)'
        : place.name;

    final qibla = qiblaBearing(place.lat, place.lng);
    final heading = _heading ?? 0; // no sensor: North is "up"
    final needleAngle = (qibla - heading) * math.pi / 180;
    final dialAngle = -heading * math.pi / 180;

    final status = _heading != null
        ? 'Compass ready'
        : kIsWeb
        ? 'No compass on this device'
        : 'Waiting for compass...';

    return Scaffold(
      backgroundColor: p.bg,
      appBar: AppBar(
        toolbarHeight: 44 * s,
        titleSpacing: 15 * s,
        title: Text(
          'Qibla',
          style: TextStyle(fontSize: 14 * s, fontWeight: FontWeight.bold),
        ),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 430),
          child: ListView(
            padding: EdgeInsets.fromLTRB(15 * s, 16 * s, 15 * s, 12 * s),
            children: [
              Text(
                'Point the top of your phone ahead',
                textAlign: TextAlign.center,
                style: TextStyle(color: p.text, fontSize: 7.5 * s),
              ),
              SizedBox(height: 14 * s),
              SizedBox(
                height: compass,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Container(
                      width: compass,
                      height: compass,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: p.card,
                        border: Border.all(
                          color: p.dark ? p.accent : deepGreen,
                          width: 5 * s,
                        ),
                      ),
                    ),
                    Container(
                      width: compass - 24 * s,
                      height: compass - 24 * s,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: p.pale, width: 2 * s),
                      ),
                    ),
                    // The N/E/S letters turn against the phone's heading
                    Transform.rotate(
                      angle: dialAngle,
                      child: SizedBox(
                        width: compass,
                        height: compass,
                        child: Stack(
                          children: [
                            _dir('N', Alignment.topCenter, s, p, bold: true),
                            _dir('E', Alignment.centerRight, s, p),
                            _dir('S', Alignment.bottomCenter, s, p),
                          ],
                        ),
                      ),
                    ),
                    // The needle points to the Kaaba
                    Transform.rotate(
                      angle: needleAngle,
                      child: SizedBox(
                        width: compass - 20 * s,
                        height: compass - 20 * s,
                        child: CustomPaint(painter: _NeedlePainter(s, p)),
                      ),
                    ),
                    Positioned(left: 0, child: _kaaba(s)),
                  ],
                ),
              ),
              SizedBox(height: 16 * s),
              Text(
                '${qibla.round()}° from North',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: p.text,
                  fontSize: 12 * s,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 3 * s),
              Text(
                placeLabel,
                textAlign: TextAlign.center,
                style: TextStyle(color: p.text, fontSize: 7.5 * s),
              ),
              SizedBox(height: 10 * s),
              Center(
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 22 * s,
                    vertical: 6 * s,
                  ),
                  decoration: BoxDecoration(
                    color: p.selected,
                    borderRadius: BorderRadius.circular(20 * s),
                    border: Border.all(color: gold, width: 1.5 * s),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 5 * s,
                        height: 5 * s,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: p.text,
                        ),
                      ),
                      SizedBox(width: 6 * s),
                      Text(
                        status,
                        style: TextStyle(
                          color: p.text,
                          fontWeight: FontWeight.bold,
                          fontSize: 7.5 * s,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 12 * s),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 10 * s),
                child: Text(
                  'Keep phone flat. Move it in a figure 8 if the needle jumps.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: p.text, fontSize: 7 * s),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Draws the needle pointing UP. The screen then rotates it with Transform.rotate.
class _NeedlePainter extends CustomPainter {
  _NeedlePainter(this.s, this.p);
  final double s;
  final Pal p;

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final len = size.width / 2 * 0.85;

    canvas.drawLine(
      c,
      Offset(c.dx, c.dy + len * 0.6),
      Paint()
        ..color = p.pale
        ..strokeWidth = 2 * s
        ..strokeCap = StrokeCap.round,
    );

    canvas.drawLine(
      c,
      Offset(c.dx, c.dy - len * 0.8),
      Paint()
        ..color = gold
        ..strokeWidth = 2.6 * s
        ..strokeCap = StrokeCap.round,
    );

    final head = Path()
      ..moveTo(c.dx, c.dy - len)
      ..lineTo(c.dx - 6 * s, c.dy - len * 0.72)
      ..lineTo(c.dx + 6 * s, c.dy - len * 0.72)
      ..close();
    canvas.drawPath(head, Paint()..color = gold);
    canvas.drawPath(
      head,
      Paint()
        ..color = p.dark ? p.text : deepGreen
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1 * s,
    );

    canvas.drawCircle(c, 3.5 * s, Paint()..color = p.dark ? p.text : deepGreen);
  }

  @override
  bool shouldRepaint(covariant _NeedlePainter old) => old.p.dark != p.dark;
}
