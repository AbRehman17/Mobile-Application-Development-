import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/strings.dart';
import '../../app/theme.dart';
import '../../data/place.dart';
import '../../data/prayer_provider.dart';
import '../../data/settings_provider.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  Future<void> _chooseLocation(BuildContext context, WidgetRef ref) async {
    final choice = await showDialog<String>(
      context: context,
      builder: (c) => SimpleDialog(
        title: const Text('Location'),
        children: [
          for (final o in ['Auto (GPS)', ...knownPlaces.keys])
            SimpleDialogOption(
              onPressed: () => Navigator.pop(c, o),
              child: Text(o),
            ),
        ],
      ),
    );
    if (choice == null) return;
    // Saves the choice and looks again (GPS popup if "Auto (GPS)")
    ref.read(placeProvider.notifier).choose(choice);
  }

  Widget _row({
    required double s,
    required Pal p,
    required String title,
    required BuildContext context,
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
          color: p.card,
          borderRadius: BorderRadius.circular(12 * s),
          border: Border.all(color: p.pale, width: 1.5 * s),
        ),
        child: Row(
          children: [
            Container(
              width: 11 * s,
              height: 11 * s,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: gold_ ? gold : p.pale,
                border: Border.all(
                  color: gold_ ? p.goldDark : p.text,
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
                      color: p.text,
                      fontWeight: FontWeight.bold,
                      fontSize: 8.5 * s,
                    ),
                  ),
                  if (subtitle != null)
                    Text(
                      subtitle,
                      style: TextStyle(color: p.text, fontSize: 6 * s),
                    ),
                ],
              ),
            ),
            if (value != null)
              Text(
                value,
                style: TextStyle(color: p.text, fontSize: 6.8 * s),
              ),
            if (trailing != null) trailing,
            if (chevron)
              Icon(
                Directionality.of(context) == TextDirection.rtl
                    ? Icons.chevron_left
                    : Icons.chevron_right,
                size: 13 * s,
                color: p.text,
              ),
          ],
        ),
      ),
    );
  }

  Widget _timeToggle(double s, Pal p, bool use12h, WidgetRef ref) {
    Widget side(String label, bool selected, bool value) => GestureDetector(
      onTap: () => ref.read(settingsProvider.notifier).setUse12h(value),
      child: Container(
        width: 24 * s,
        height: 15 * s,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? p.accent : p.surface,
          borderRadius: BorderRadius.circular(5 * s),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: selected ? Colors.white : p.text,
            fontWeight: FontWeight.bold,
            fontSize: 6.5 * s,
          ),
        ),
      ),
    );

    return Container(
      padding: EdgeInsets.all(1.5 * s),
      decoration: BoxDecoration(
        color: p.surface,
        borderRadius: BorderRadius.circular(6.5 * s),
        border: Border.all(color: p.text, width: 1.2 * s),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [side('12h', use12h, true), side('24h', !use12h, false)],
      ),
    );
  }

  Widget _switch(double s, Pal p, bool value, ValueChanged<bool> onChanged) =>
      Transform.scale(
        scale: s * 0.7,
        child: Switch(
          value: value,
          activeThumbColor: Colors.white,
          activeTrackColor: p.accent,
          inactiveThumbColor: Colors.white,
          inactiveTrackColor: p.pale,
          trackOutlineColor: const WidgetStatePropertyAll(Colors.transparent),
          onChanged: onChanged,
        ),
      );

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final width = MediaQuery.of(context).size.width.clamp(0.0, 430.0);
    final s = width / 215;
    final p = Pal.of(context);
    final st = ref.watch(settingsProvider);
    final notifier = ref.read(settingsProvider.notifier);
    final lang = st.language;

    return Scaffold(
      backgroundColor: p.bg,
      appBar: AppBar(
        toolbarHeight: 44 * s,
        titleSpacing: 15 * s,
        title: Text(
          t(lang, 'settings'),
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
                context: context,
                s: s,
                p: p,
                title: t(lang, 'language'),
                value: lang == 'UR' ? t(lang, 'urdu') : t(lang, 'english'),
                chevron: true,
                onTap: () => context.push('/language'),
              ),
              _row(
                context: context,
                s: s,
                p: p,
                title: t(lang, 'method'),
                value: methodShortName(st.methodId),
                gold_: true,
                chevron: true,
                onTap: () => context.push('/method'),
              ),
              _row(
                context: context,
                s: s,
                p: p,
                title: t(lang, 'location'),
                value: st.location,
                chevron: true,
                onTap: () => _chooseLocation(context, ref),
              ),
              _row(
                context: context,
                s: s,
                p: p,
                title: t(lang, 'timeFormat'),
                trailing: _timeToggle(s, p, st.use12h, ref),
              ),
              _row(
                context: context,
                s: s,
                p: p,
                title: t(lang, 'notifications'),
                trailing: _switch(
                  s,
                  p,
                  st.notifications,
                  notifier.setNotifications,
                ),
              ),
              _row(
                context: context,
                s: s,
                p: p,
                title: t(lang, 'darkMode'),
                trailing: _switch(s, p, st.dark, notifier.setDark),
              ),
              _row(
                context: context,
                s: s,
                p: p,
                title: t(lang, 'about'),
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
