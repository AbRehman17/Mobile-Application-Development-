import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../app/theme.dart';
import '../../data/sample_data.dart';

class MethodScreen extends StatefulWidget {
  const MethodScreen({super.key});
  @override
  State<MethodScreen> createState() => _MethodScreenState();
}

class _MethodScreenState extends State<MethodScreen> {
  int selected = 0;

  // Radio: white circle with a ring; gold ring and dot when selected
  Widget _radio(bool on, double s) => Container(
    width: 10 * s,
    height: 10 * s,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      color: Colors.white,
      border: Border.all(color: on ? gold : deepGreen, width: 1.3 * s),
    ),
    child: on
        ? Center(
            child: Container(
              width: 4.5 * s,
              height: 4.5 * s,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xFF8A7420),
              ),
            ),
          )
        : null,
  );

  Widget _method(int i, double s) {
    final on = i == selected;
    return GestureDetector(
      onTap: () => setState(() => selected = i),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        height: 22 * s,
        margin: EdgeInsets.only(bottom: 7 * s),
        padding: EdgeInsets.symmetric(horizontal: 11 * s),
        decoration: BoxDecoration(
          color: on ? const Color(0xFFF1E4B0) : const Color(0xFFE9E1C9),
          borderRadius: BorderRadius.circular(9 * s),
          border: Border.all(
            color: on ? gold : const Color(0xFFCBDDD2),
            width: on ? 1.8 * s : 1.2 * s,
          ),
        ),
        child: Row(
          children: [
            _radio(on, s),
            SizedBox(width: 10 * s),
            Expanded(
              child: Text(
                methods[i],
                style: TextStyle(
                  color: deepGreen,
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

    return Scaffold(
      backgroundColor: const Color(0xFFFDF9F1),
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
                // Top part scrolls on small screens (no overflow stripes)
                Expanded(
                  child: ListView(
                    children: [
                      Text(
                        'Choose a method',
                        style: TextStyle(
                          color: deepGreen,
                          fontSize: 9.5 * s,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 9 * s),
                      for (var i = 0; i < methods.length; i++) _method(i, s),
                      SizedBox(height: 4 * s),

                      // Info card with gold border
                      Container(
                        padding: EdgeInsets.all(10 * s),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFDF9F1),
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
                                    color: deepGreen,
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
                                color: deepGreen,
                                fontSize: 6.8 * s,
                                height: 1.4,
                              ),
                            ),
                            SizedBox(height: 6 * s),
                            Text(
                              'Data: Aladhan API',
                              style: TextStyle(
                                color: deepGreen,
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
                // Apply button pinned at the bottom
                SizedBox(
                  width: double.infinity,
                  height: 34 * s,
                  child: FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: deepGreen,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(13 * s),
                      ),
                    ),
                    onPressed: () => context.pop(),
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
