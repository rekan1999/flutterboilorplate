import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app_config_provider.dart';
import 'shared_preferences_provider.dart';

class AppSettings {
  const AppSettings({required this.themeMode, required this.locale});

  final ThemeMode themeMode;
  final Locale locale;

  AppSettings copyWith({ThemeMode? themeMode, Locale? locale}) {
    return AppSettings(
      themeMode: themeMode ?? this.themeMode,
      locale: locale ?? this.locale,
    );
  }
}

final appSettingsProvider =
    NotifierProvider<AppSettingsController, AppSettings>(
      AppSettingsController.new,
    );

class AppSettingsController extends Notifier<AppSettings> {
  static const _themeModeKey = 'theme_mode';
  static const _localeKey = 'locale';

  @override
  AppSettings build() {
    final appConfig = ref.watch(appConfigProvider);
    final sharedPreferences = ref.watch(sharedPreferencesProvider);

    return AppSettings(
      themeMode: _readThemeMode(sharedPreferences.getString(_themeModeKey)),
      locale: _readLocale(
        storedValue: sharedPreferences.getString(_localeKey),
        fallback: appConfig.defaultLocale,
        supportedLocales: appConfig.supportedLocales,
      ),
    );
  }

  Future<void> setThemeMode(ThemeMode themeMode) async {
    state = state.copyWith(themeMode: themeMode);
    await ref
        .read(sharedPreferencesProvider)
        .setString(_themeModeKey, themeMode.name);
  }

  void cycleThemeMode() {
    final nextThemeMode = switch (state.themeMode) {
      ThemeMode.system => ThemeMode.light,
      ThemeMode.light => ThemeMode.dark,
      ThemeMode.dark => ThemeMode.system,
    };

    unawaited(setThemeMode(nextThemeMode));
  }

  Future<void> setLocale(Locale locale) async {
    final supportedLocale = _findSupportedLocale(
      locale,
      ref.read(appConfigProvider).supportedLocales,
    );

    if (supportedLocale == null) {
      return;
    }

    state = state.copyWith(locale: supportedLocale);
    await ref
        .read(sharedPreferencesProvider)
        .setString(_localeKey, _localeTag(supportedLocale));
  }

  void cycleLocale() {
    final supportedLocales = ref.read(appConfigProvider).supportedLocales;
    final currentIndex = supportedLocales.indexWhere(
      (locale) => _sameLocale(locale, state.locale),
    );
    final nextIndex =
        currentIndex == -1 || currentIndex == supportedLocales.length - 1
        ? 0
        : currentIndex + 1;

    unawaited(setLocale(supportedLocales[nextIndex]));
  }

  ThemeMode _readThemeMode(String? storedValue) {
    return switch (storedValue) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      _ => ThemeMode.system,
    };
  }

  Locale _readLocale({
    required String? storedValue,
    required Locale fallback,
    required List<Locale> supportedLocales,
  }) {
    if (storedValue == null || storedValue.isEmpty) {
      return fallback;
    }

    return _findSupportedLocale(_parseLocale(storedValue), supportedLocales) ??
        fallback;
  }

  Locale? _findSupportedLocale(Locale target, List<Locale> supportedLocales) {
    for (final locale in supportedLocales) {
      if (_sameLocale(locale, target)) {
        return locale;
      }
    }

    return null;
  }

  bool _sameLocale(Locale first, Locale second) {
    return first.languageCode == second.languageCode &&
        (first.countryCode ?? '') == (second.countryCode ?? '');
  }

  Locale _parseLocale(String value) {
    final segments = value.split('_');
    if (segments.length == 1) {
      return Locale(segments.first);
    }

    return Locale(segments.first, segments[1]);
  }

  String _localeTag(Locale locale) {
    if (locale.countryCode == null || locale.countryCode!.isEmpty) {
      return locale.languageCode;
    }

    return '${locale.languageCode}_${locale.countryCode}';
  }
}
