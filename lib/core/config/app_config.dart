import 'package:flutter/material.dart';

class AppConfig {
  const AppConfig({
    required this.appName,
    required this.defaultLocale,
    required this.supportedLocales,
    required this.seedColor,
    required this.homeHeadline,
    required this.homeDescription,
  });

  final String appName;
  final Locale defaultLocale;
  final List<Locale> supportedLocales;
  final Color seedColor;
  final String homeHeadline;
  final String homeDescription;

  factory AppConfig.fromJson(Map<String, dynamic> json) {
    final supportedLocales =
        (json['supportedLocales'] as List<dynamic>? ?? const ['en'])
            .map((locale) => _parseLocale(locale as String))
            .toList(growable: false);

    return AppConfig(
      appName: json['appName'] as String? ?? 'Starter Kit',
      defaultLocale: _parseLocale(json['defaultLocale'] as String? ?? 'en'),
      supportedLocales: supportedLocales,
      seedColor: _parseColor(json['seedColor'] as String? ?? '#0F766E'),
      homeHeadline:
          json['homeHeadline'] as String? ??
          'Ship faster with a reusable Flutter shell.',
      homeDescription:
          json['homeDescription'] as String? ??
          'Theme, RTL, font, persistence, and starter logic are already wired.',
    );
  }

  static Locale _parseLocale(String value) {
    final segments = value.split('_');
    if (segments.length == 1) {
      return Locale(segments.first);
    }

    return Locale(segments.first, segments[1]);
  }

  static Color _parseColor(String value) {
    final normalized = value.replaceFirst('#', '');
    final hex = normalized.length == 6 ? 'FF$normalized' : normalized;
    return Color(int.parse(hex, radix: 16));
  }
}
