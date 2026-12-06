import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../app/theme.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});
  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool use12h = true;
  bool notifications = true;
  String location = 'Auto (GPS)';

  static const _pale = Color(0xFFCBDDD2);

  Future<void> _chooseLocation() async {
    final choice = await showDialog<String>(
      context: context,
      builder: (c) => SimpleDialog(
        title: const Text('Location'),
        children: [
          for (final o in ['Auto (GPS)', 'Lahore', 'Karachi', 'Islamabad'])
            SimpleDialogOption(
              onPressed: () => Navigator.pop(c, o),
              child: Text(o),
            ),
        ],
      ),
    );
    if (choice != null && mounted) setState(() => location = choice);
  }

  // Generic settings row. s = scale factor.
  Widget _row({
    required double s,
    required String title,
    String? subtitle,
    String? value,
    bool gold_ = false,
    Widget? trailing,
    bool chevron = false,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 34 * s,
        margin: EdgeInsets.only(bottom: 9 * s),
        padding: EdgeInsets.symmetric(horizontal: 11 * s),
        decoration: BoxDecoration(
          color: const Color(0xFFE9E1C9),
          borderRadius: BorderRadius.circular(12 * s),
          border: Border.all(color: _pale, width: 1.5 * s),
        ),
        child: Row(
          children: [
            Container(
              width: 11 * s,
              height: 11 * s,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: gold_ ? gold : _pale,
                border: Border.all(
                  color: gold_ ? const Color(0xFF8A7420) : deepGreen,
                  width: 1.2 * s,
                ),
              ),
            ),
            SizedBox(width: 10 * s),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      color: deepGreen,
                      fontWeight: FontWeight.bold,
                      fontSize: 8.5 * s,
                    ),
                  ),
                  if (subtitle != null)
                    Text(
                      subtitle,
                      style: TextStyle(color: deepGreen, fontSize: 6 * s),
                    ),
                ],
              ),
            ),
            if (value != null)
              Text(
                value,
                style: TextStyle(color: deepGreen, fontSize: 6.8 * s),
              ),
            if (trailing != null) trailing,
            if (chevron)
              Icon(
                Icons.chevron_right,
                size: 13 * s,
                color: deepGreen,
                weight: 700,
              ),
          ],
        ),
      ),
    );
  }

  // 12h / 24h toggle: green pill for the selected side
  Widget _timeToggle(double s) {
    Widget side(String label, bool selected, VoidCallback onTap) =>
        GestureDetector(
          onTap: onTap,
          child: Container(
            width: 24 * s,
            height: 15 * s,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: selected ? deepGreen : Colors.white,
              borderRadius: BorderRadius.circular(5 * s),
            ),
            child: Text(
              label,
              style: TextStyle(
                color: selected ? Colors.white : deepGreen,
                fontWeight: FontWeight.bold,
                fontSize: 6.5 * s,
              ),
            ),
          ),
        );

    return Container(
      padding: EdgeInsets.all(1.5 * s),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(6.5 * s),
        border: Border.all(color: deepGreen, width: 1.2 * s),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          side('12h', use12h, () => setState(() => use12h = true)),
          side('24h', !use12h, () => setState(() => use12h = false)),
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
          'Settings',
          style: TextStyle(fontSize: 14 * s, fontWeight: FontWeight.bold),
        ),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 430),
          child: ListView(
            padding: EdgeInsets.fromLTRB(10 * s, 14 * s, 10 * s, 12 * s),
            children: [
              _row(
                s: s,
                title: 'Language',
                value: 'English',
                chevron: true,
                onTap: () => context.push('/language'),
              ),
              _row(
                s: s,
                title: 'Calculation method',
                value: 'Karachi',
                gold_: true,
                chevron: true,
                onTap: () => context.push('/method'),
              ),
              _row(
                s: s,
                title: 'Location',
                value: location,
                chevron: true,
                onTap: _chooseLocation,
              ),
              _row(s: s, title: 'Time format', trailing: _timeToggle(s)),
              _row(
                s: s,
                title: 'Notifications',
                trailing: Transform.scale(
                  scale: s * 0.7,
                  child: Switch(
                    value: notifications,
                    activeThumbColor: Colors.white,
                    activeTrackColor: deepGreen,
                    inactiveThumbColor: Colors.white,
                    inactiveTrackColor: _pale,
                    trackOutlineColor: const WidgetStatePropertyAll(
                      Colors.transparent,
                    ),
                    onChanged: (v) => setState(() => notifications = v),
                  ),
                ),
              ),
              _row(
                s: s,
                title: 'About and data source',
                subtitle: 'Aladhan API',
                chevron: true,
                onTap: () => showAboutDialog(
                  context: context,
                  applicationName: 'Prayer & Qibla',
                  children: const [Text('Prayer times data: Aladhan API')],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
