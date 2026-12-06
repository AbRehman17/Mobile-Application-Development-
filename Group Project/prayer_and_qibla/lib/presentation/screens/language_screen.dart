import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../app/theme.dart';

class LanguageScreen extends StatefulWidget {
  const LanguageScreen({super.key});
  @override
  State<LanguageScreen> createState() => _LanguageScreenState();
}

class _LanguageScreenState extends State<LanguageScreen> {
  String selected = 'EN';

  // Gold ring radio button, with a dot when selected. s = scale factor.
  Widget _radio(bool on, double s) => Container(
    width: 11 * s,
    height: 11 * s,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      color: Colors.white,
      border: Border.all(
        color: on ? gold : deepGreen.withValues(alpha: 0.7),
        width: 1.2 * s,
      ),
    ),
    child: on
        ? Center(
            child: Container(
              width: 5 * s,
              height: 5 * s,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xFF8A7420),
              ),
            ),
          )
        : null,
  );

  Widget _option(String code, String name, String note, double s) {
    final on = selected == code;
    return GestureDetector(
      onTap: () => setState(() => selected = code),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        height: 77 * s,
        padding: EdgeInsets.symmetric(horizontal: 14 * s),
        decoration: BoxDecoration(
          color: on ? const Color(0xFFF1E4B0) : const Color(0xFFE7E3D0),
          borderRadius: BorderRadius.circular(14 * s),
          border: Border.all(
            color: on ? gold : const Color(0xFFCFE0D2),
            width: on ? 2.2 * s : 1.5 * s,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 31 * s,
              height: 31 * s,
              alignment: Alignment.center,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: deepGreen,
              ),
              child: Text(
                code,
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 9 * s,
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
                    name,
                    style: TextStyle(
                      color: deepGreen,
                      fontWeight: FontWeight.bold,
                      fontSize: 11 * s,
                    ),
                  ),
                  SizedBox(height: 3 * s),
                  Text(
                    note,
                    style: TextStyle(color: deepGreen, fontSize: 6.5 * s),
                  ),
                ],
              ),
            ),
            _radio(on, s),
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
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 430),
            child: Padding(
              padding: EdgeInsets.fromLTRB(15 * s, 20 * s, 15 * s, 18 * s),
              child: Column(
                children: [
                  Expanded(
                    child: ListView(
                      children: [
                        Text(
                          'Choose language',
                          style: TextStyle(
                            color: deepGreen,
                            fontSize: 17 * s,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 3 * s),
                        Text(
                          'Zaban / Language',
                          style: TextStyle(color: deepGreen, fontSize: 7.5 * s),
                        ),
                        SizedBox(height: 16 * s),
                        _option('EN', 'English', 'Left to right', s),
                        SizedBox(height: 12 * s),
                        _option('UR', 'Urdu', 'Right to left (RTL)', s),
                      ],
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 10 * s,
                      vertical: 16 * s,
                    ),
                    child: Text(
                      'Urdu mode flips the whole layout. You can change this later in Settings.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: deepGreen, fontSize: 6.8 * s),
                    ),
                  ),
                  SizedBox(
                    width: double.infinity,
                    height: 38 * s,
                    child: FilledButton(
                      style: FilledButton.styleFrom(
                        backgroundColor: deepGreen,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(13 * s),
                        ),
                      ),
                      // From Settings (push) go back; on first launch (go) continue.
                      onPressed: () => context.canPop()
                          ? context.pop()
                          : context.go('/permission'),
                      child: Text(
                        'Continue',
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
      ),
    );
  }
}
