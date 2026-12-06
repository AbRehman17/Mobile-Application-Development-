import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../app/theme.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) context.go('/language');
    });
  }

  // One small round dot for the loading indicator
  Widget _dot(Color color) => Container(
    width: 10,
    height: 10,
    margin: const EdgeInsets.symmetric(horizontal: 5),
    decoration: BoxDecoration(shape: BoxShape.circle, color: color),
  );

  // Gold crescent with a small dot, built from plain circles (no image files)
  Widget _crescent() => SizedBox(
    width: 150,
    height: 150,
    child: Stack(
      children: [
        // 1. full gold circle
        Container(
          decoration: const BoxDecoration(shape: BoxShape.circle, color: gold),
        ),
        // 2. green circle on top, shifted right: it "bites" the gold into a crescent
        Positioned(
          left: 35,
          top: 12,
          child: Container(
            width: 125,
            height: 125,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: deepGreen,
            ),
          ),
        ),
        // 3. small gold dot inside the opening
        Positioned(
          left: 100,
          top: 68,
          child: Container(
            width: 16,
            height: 16,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: gold,
            ),
          ),
        ),
      ],
    ),
  );

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: deepGreen,
    body: SafeArea(
      child: Column(
        children: [
          const Spacer(flex: 3),
          _crescent(),
          const SizedBox(height: 32),
          const Text(
            'Prayer & Qibla',
            style: TextStyle(
              color: cream,
              fontSize: 30,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Times  -  Qibla  -  Reminders',
            style: TextStyle(color: gold, fontSize: 14),
          ),
          const Spacer(flex: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [_dot(gold), _dot(gold), _dot(cream)],
          ),
          const SizedBox(height: 12),
          const Text('Loading...', style: TextStyle(color: cream)),
          const SizedBox(height: 32),
        ],
      ),
    ),
  );
}
