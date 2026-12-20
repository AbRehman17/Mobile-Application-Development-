import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/strings.dart';
import '../../app/theme.dart';
import '../../data/settings_provider.dart';

class LanguageScreen extends ConsumerWidget {
  const LanguageScreen({super.key});

  Widget _radio(bool on, double s, Pal p) => Container(
    width: 11 * s,
    height: 11 * s,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      color: p.surface,
      border: Border.all(
        color: on ? gold : p.text.withValues(alpha: 0.7),
        width: 1.2 * s,
      ),
    ),
    child: on
        ? Center(
            child: Container(
              width: 5 * s,
              height: 5 * s,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: p.goldDark,
              ),
            ),
          )
        : null,
  );

  Widget _option(
    WidgetRef ref,
    String selected,
    String code,
    String name,
    String note,
    double s,
    Pal p,
  ) {
    final on = selected == code;
    return GestureDetector(
      // SAVE the choice. The whole app redraws in that language/direction.
      onTap: () => ref.read(settingsProvider.notifier).setLanguage(code),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        height: 77 * s,
        padding: EdgeInsets.symmetric(horizontal: 14 * s),
        decoration: BoxDecoration(
          color: on ? p.selected : p.card,
          borderRadius: BorderRadius.circular(14 * s),
          border: Border.all(
            color: on ? gold : p.pale,
            width: on ? 2.2 * s : 1.5 * s,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 31 * s,
              height: 31 * s,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: p.accent,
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
                      color: p.text,
                      fontWeight: FontWeight.bold,
                      fontSize: 11 * s,
                    ),
                  ),
                  SizedBox(height: 3 * s),
                  Text(
                    note,
                    style: TextStyle(color: p.text, fontSize: 6.5 * s),
                  ),
                ],
              ),
            ),
            _radio(on, s, p),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final width = MediaQuery.of(context).size.width.clamp(0.0, 430.0);
    final s = width / 215;
    final p = Pal.of(context);
    final lang = ref.watch(settingsProvider).language;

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
                        Text(
                          t(lang, 'chooseLanguage'),
                          style: TextStyle(
                            color: p.text,
                            fontSize: 17 * s,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 3 * s),
                        Text(
                          'Zaban / Language',
                          style: TextStyle(color: p.text, fontSize: 7.5 * s),
                        ),
                        SizedBox(height: 16 * s),
                        _option(
                          ref,
                          lang,
                          'EN',
                          t(lang, 'english'),
                          t(lang, 'ltr'),
                          s,
                          p,
                        ),
                        SizedBox(height: 12 * s),
                        _option(
                          ref,
                          lang,
                          'UR',
                          t(lang, 'urdu'),
                          t(lang, 'rtl'),
                          s,
                          p,
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 10 * s,
                      vertical: 16 * s,
                    ),
                    child: Text(
                      t(lang, 'rtlNote'),
                      textAlign: TextAlign.center,
                      style: TextStyle(color: p.text, fontSize: 6.8 * s),
                    ),
                  ),
                  SizedBox(
                    width: double.infinity,
                    height: 38 * s,
                    child: FilledButton(
                      style: FilledButton.styleFrom(
                        backgroundColor: p.accent,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(13 * s),
                        ),
                      ),
                      onPressed: () => context.canPop()
                          ? context.pop()
                          : context.go('/permission'),
                      child: Text(
                        t(lang, 'continue'),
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
