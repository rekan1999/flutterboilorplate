import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'providers/app_config_provider.dart';
import 'providers/app_settings_provider.dart';
import 'router/app_router.dart';
import '../core/theme/app_theme.dart';
import '../l10n/app_localizations.dart';

class BoilerplateApp extends ConsumerWidget {
  const BoilerplateApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final config = ref.watch(appConfigProvider);
    final settings = ref.watch(appSettingsProvider);
    final router = ref.watch(appRouterProvider);

    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: config.appName,
      locale: settings.locale,
      supportedLocales: config.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      themeMode: settings.themeMode,
      theme: AppTheme.light(config.seedColor),
      darkTheme: AppTheme.dark(config.seedColor),
      routerConfig: router,
    );
  }
}
