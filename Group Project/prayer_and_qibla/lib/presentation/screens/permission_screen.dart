import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../app/theme.dart';

class PermissionScreen extends StatefulWidget {
  const PermissionScreen({super.key});
  @override
  State<PermissionScreen> createState() => _PermissionScreenState();
}

class _PermissionScreenState extends State<PermissionScreen> {
  bool notifications = true;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width.clamp(0.0, 430.0);
    final s = width / 215;
    final p = Pal.of(context);

    return Scaffold(
      backgroundColor: p.bg,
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
                        SizedBox(height: 14 * s),
                        Center(
                          child: Container(
                            width: 100 * s,
                            height: 100 * s,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: p.pale,
                            ),
                            child: Icon(
                              Icons.location_on,
                              size: 56 * s,
                              color: p.text,
                            ),
                          ),
                        ),
                        SizedBox(height: 22 * s),
                        Text(
                          'Allow location',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: p.text,
                            fontSize: 15 * s,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 10 * s),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 8 * s),
                          child: Text(
                            'We use GPS to work out prayer times and the Qibla direction for where you are.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: p.text,
                              fontSize: 8.2 * s,
                              height: 1.4,
                            ),
                          ),
                        ),
                        SizedBox(height: 22 * s),
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 11 * s,
                            vertical: 8 * s,
                          ),
                          decoration: BoxDecoration(
                            color: p.card,
                            borderRadius: BorderRadius.circular(12 * s),
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 10 * s,
                                height: 10 * s,
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: gold,
                                ),
                              ),
                              SizedBox(width: 8 * s),
                              Expanded(
                                child: Text(
                                  'Allow notifications',
                                  style: TextStyle(
                                    color: p.text,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 7.8 * s,
                                  ),
                                ),
                              ),
                              Transform.scale(
                                scale: s * 0.7,
                                child: Switch(
                                  value: notifications,
                                  activeThumbColor: Colors.white,
                                  activeTrackColor: p.accent,
                                  inactiveThumbColor: Colors.white,
                                  inactiveTrackColor: p.pale,
                                  trackOutlineColor:
                                      const WidgetStatePropertyAll(
                                        Colors.transparent,
                                      ),
                                  onChanged: (v) =>
                                      setState(() => notifications = v),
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
                      onPressed: () => context.go('/'),
                      child: Text(
                        'Allow location',
                        style: TextStyle(
                          fontSize: 8.5 * s,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 8 * s),
                  SizedBox(
                    width: double.infinity,
                    height: 34 * s,
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        backgroundColor: p.surface,
                        side: BorderSide(color: p.text, width: 1.5 * s),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(13 * s),
                        ),
                      ),
                      onPressed: () => context.go('/'),
                      child: Text(
                        'Enter city manually',
                        style: TextStyle(
                          fontSize: 8.5 * s,
                          fontWeight: FontWeight.bold,
                          color: p.text,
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
