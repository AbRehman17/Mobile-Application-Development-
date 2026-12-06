import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../app/theme.dart';

class QiblaScreen extends StatelessWidget {
  const QiblaScreen({super.key});

  static const double qiblaDegrees = 266; // fake data for now

  // One direction letter placed on the compass face
  Widget _dir(String t, Alignment a, double s, {bool bold = false}) => Align(
    alignment: a,
    child: Padding(
      padding: EdgeInsets.all(16 * s),
      child: Text(
        t,
        style: TextStyle(
          color: deepGreen,
          fontSize: (bold ? 9 : 7.5) * s,
          fontWeight: bold ? FontWeight.bold : FontWeight.normal,
        ),
      ),
    ),
  );

  // Small Kaaba icon drawn with plain containers (no image files)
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
    final compass = 160 * s;

    return Scaffold(
      backgroundColor: const Color(0xFFFDF9F1),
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
                style: TextStyle(color: deepGreen, fontSize: 7.5 * s),
              ),
              SizedBox(height: 14 * s),

              // Compass + Kaaba icon on the left edge
              SizedBox(
                height: compass,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // outer ring and tan face
                    Container(
                      width: compass,
                      height: compass,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: const Color(0xFFE9E1C8),
                        border: Border.all(color: deepGreen, width: 5 * s),
                      ),
                    ),
                    // pale green inner ring
                    Container(
                      width: compass - 24 * s,
                      height: compass - 24 * s,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: const Color(0xFFCBDDD2),
                          width: 2 * s,
                        ),
                      ),
                    ),
                    // N, E, S letters (the Kaaba icon covers W)
                    SizedBox(
                      width: compass,
                      height: compass,
                      child: Stack(
                        children: [
                          _dir('N', Alignment.topCenter, s, bold: true),
                          _dir('E', Alignment.centerRight, s),
                          _dir('S', Alignment.bottomCenter, s),
                        ],
                      ),
                    ),
                    // needle, rotated by the Qibla angle
                    Transform.rotate(
                      angle: qiblaDegrees * math.pi / 180,
                      child: SizedBox(
                        width: compass - 20 * s,
                        height: compass - 20 * s,
                        child: CustomPaint(painter: _NeedlePainter(s)),
                      ),
                    ),
                    // Kaaba icon at the left edge of the screen area
                    Positioned(left: 0, child: _kaaba(s)),
                  ],
                ),
              ),

              SizedBox(height: 16 * s),
              Text(
                '${qiblaDegrees.toInt()}° from North',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: deepGreen,
                  fontSize: 12 * s,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 3 * s),
              Text(
                'Lahore (GPS)',
                textAlign: TextAlign.center,
                style: TextStyle(color: deepGreen, fontSize: 7.5 * s),
              ),
              SizedBox(height: 10 * s),

              // "Compass ready" pill
              Center(
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 22 * s,
                    vertical: 6 * s,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF1E4B0),
                    borderRadius: BorderRadius.circular(20 * s),
                    border: Border.all(color: gold, width: 1.5 * s),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 5 * s,
                        height: 5 * s,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: deepGreen,
                        ),
                      ),
                      SizedBox(width: 6 * s),
                      Text(
                        'Compass ready',
                        style: TextStyle(
                          color: deepGreen,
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
                  style: TextStyle(color: deepGreen, fontSize: 7 * s),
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
  _NeedlePainter(this.s);
  final double s;

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final len = size.width / 2 * 0.85;

    // faint pale tail (opposite side)
    canvas.drawLine(
      c,
      Offset(c.dx, c.dy + len * 0.6),
      Paint()
        ..color = const Color(0xFFCBDDD2)
        ..strokeWidth = 2 * s
        ..strokeCap = StrokeCap.round,
    );

    // gold shaft
    canvas.drawLine(
      c,
      Offset(c.dx, c.dy - len * 0.8),
      Paint()
        ..color = gold
        ..strokeWidth = 2.6 * s
        ..strokeCap = StrokeCap.round,
    );

    // arrow head (triangle) with a dark outline
    final head = Path()
      ..moveTo(c.dx, c.dy - len)
      ..lineTo(c.dx - 6 * s, c.dy - len * 0.72)
      ..lineTo(c.dx + 6 * s, c.dy - len * 0.72)
      ..close();
    canvas.drawPath(head, Paint()..color = gold);
    canvas.drawPath(
      head,
      Paint()
        ..color = deepGreen
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1 * s,
    );

    // centre dot
    canvas.drawCircle(c, 3.5 * s, Paint()..color = deepGreen);
  }

  @override
  bool shouldRepaint(covariant _NeedlePainter old) => false;
}
