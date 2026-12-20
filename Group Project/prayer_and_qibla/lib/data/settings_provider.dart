import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Aladhan method ids and their display names.
// 1 = Karachi, 3 = Muslim World League, 2 = ISNA, 4 = Umm al-Qura.
const methodIds = [1, 3, 2, 4];
const methodNames = [
  'Karachi (Pakistan)',
  'Muslim World League',
  'ISNA (North America)',
  'Umm al-Qura (Makkah)',
];

String methodShortName(int id) => switch (id) {
  3 => 'Muslim World League',
  2 => 'ISNA',
  4 => 'Umm al-Qura',
  _ => 'Karachi',
};

class AppSettings {
  const AppSettings({
    this.dark = false,
    this.use12h = true,
    this.notifications = true,
    this.location = 'Auto (GPS)',
    this.language = 'EN',
    this.methodId = 1,
  });

  final bool dark;
  final bool use12h;
  final bool notifications;
  final String location;
  final String language; // 'EN' or 'UR'
  final int methodId;

  ThemeMode get themeMode => dark ? ThemeMode.dark : ThemeMode.light;

  AppSettings copyWith({
    bool? dark,
    bool? use12h,
    bool? notifications,
    String? location,
    String? language,
    int? methodId,
  }) => AppSettings(
    dark: dark ?? this.dark,
    use12h: use12h ?? this.use12h,
    notifications: notifications ?? this.notifications,
    location: location ?? this.location,
    language: language ?? this.language,
    methodId: methodId ?? this.methodId,
  );
}

// Created in main() after SharedPreferences has loaded, and injected
// through ProviderScope.overrides. That way reading settings is instant.
final sharedPrefsProvider = Provider<SharedPreferences>(
  (ref) => throw UnimplementedError('Override in main()'),
);

class SettingsNotifier extends Notifier<AppSettings> {
  late final SharedPreferences _prefs;

  @override
  AppSettings build() {
    _prefs = ref.watch(sharedPrefsProvider);
    return AppSettings(
      dark: _prefs.getBool('dark') ?? false,
      use12h: _prefs.getBool('use12h') ?? true,
      notifications: _prefs.getBool('notifications') ?? true,
      location: _prefs.getString('location') ?? 'Auto (GPS)',
      language: _prefs.getString('language') ?? 'EN',
      methodId: _prefs.getInt('methodId') ?? 1,
    );
  }

  // Each setter: update the state (screen redraws) AND save to disk.
  void setDark(bool v) {
    state = state.copyWith(dark: v);
    _prefs.setBool('dark', v);
  }

  void setUse12h(bool v) {
    state = state.copyWith(use12h: v);
    _prefs.setBool('use12h', v);
  }

  void setNotifications(bool v) {
    state = state.copyWith(notifications: v);
    _prefs.setBool('notifications', v);
  }

  void setLocation(String v) {
    state = state.copyWith(location: v);
    _prefs.setString('location', v);
  }

  void setLanguage(String v) {
    state = state.copyWith(language: v);
    _prefs.setString('language', v);
  }

  void setMethod(int id) {
    state = state.copyWith(methodId: id);
    _prefs.setInt('methodId', id);
  }
}

final settingsProvider = NotifierProvider<SettingsNotifier, AppSettings>(
  SettingsNotifier.new,
);
