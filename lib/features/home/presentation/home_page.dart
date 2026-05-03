import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/providers/app_config_provider.dart';
import '../../../app/router/app_router.dart';
import '../../../app/providers/app_settings_provider.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../l10n/app_localizations.dart';
import '../application/demo_counter_controller.dart';
import 'components/component_showcase_card.dart';
import 'components/demo_logic_card.dart';
import 'components/home_hero_section.dart';
import 'components/runtime_config_card.dart';
import 'components/starter_features_card.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final config = ref.watch(appConfigProvider);
    final settings = ref.watch(appSettingsProvider);
    final settingsController = ref.read(appSettingsProvider.notifier);
    final counter = ref.watch(demoCounterProvider);
    final counterController = ref.read(demoCounterProvider.notifier);
    final themeModeLabel = _themeModeLabel(l10n, settings.themeMode);
    final languageLabel = _languageLabel(l10n, settings.locale.languageCode);
    final supportedLocales = config.supportedLocales
        .map((locale) => locale.languageCode)
        .join(', ');
    final seedColorHex =
        '#${config.seedColor.toARGB32().toRadixString(16).substring(2).toUpperCase()}';

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1120),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // AppCarousel(
                  //   autoPlay: true,
                  //   autoPlayAnimationDuration: Duration(milliseconds: 800),
                  //   viewportFraction: seedColorHex == '#FF6200EE' ? 0.8 : 1.0,
                  //   autoPlayInterval: Duration(seconds: 3),
                  //   sideItemOpacity: seedColorHex == '#FF6200EE' ? 0.7 : 1.0,
                  //   sideItemScale: seedColorHex == '#FF6200EE' ? 0.9 : 1.0,
                  //   autoPlayCurve: Curves.easeInOutCubicEmphasized,
                  //   borderRadius: 10,
                  //   itemCount: 4,
                  //   height: 400,
                  //   itemBuilder: (context, index) => Container(
                  //     width: double.infinity,
                  //     // height: 180,
                  //     child: ColoredBox(
                  //       color: <Color>[
                  //         Theme.of(context).colorScheme.primaryContainer,
                  //         Theme.of(context).colorScheme.secondaryContainer,
                  //         Theme.of(context).colorScheme.tertiaryContainer,
                  //         Theme.of(context).colorScheme.surfaceContainer,
                  //       ][index],
                  //       child: Center(child: Text('Slide $index')),
                  //     ),
                  //   ),
                  // ),
                  HomeHeroSection(
                    readyLabel: l10n.boilerplateReady,
                    appName: config.appName,
                    headline: config.homeHeadline,
                    description: config.homeDescription,
                    currentThemeLabel: l10n.currentThemeLabel,
                    currentThemeValue: themeModeLabel,
                    currentLanguageLabel: l10n.currentLanguageLabel,
                    currentLanguageValue: languageLabel,
                    switchThemeLabel: l10n.switchTheme,
                    switchLanguageLabel: l10n.switchLanguage,
                    onSwitchTheme: settingsController.cycleThemeMode,
                    onSwitchLanguage: settingsController.cycleLocale,
                  ),
                  const SizedBox(height: 24),
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final demoLogicCard = DemoLogicCard(
                        title: l10n.demoLogicTitle,
                        description: l10n.demoLogicDescription,
                        counterValueLabel: l10n.counterValueLabel,
                        incrementLabel: l10n.increment,
                        decrementLabel: l10n.decrement,
                        resetLabel: l10n.reset,
                        counterValue: counter,
                        onIncrement: counterController.increment,
                        onDecrement: counterController.decrement,
                        onReset: counterController.reset,
                      );
                      final runtimeConfigCard = RuntimeConfigCard(
                        title: l10n.runtimeConfigTitle,
                        description: l10n.runtimeConfigDescription,
                        projectNameLabel: l10n.projectNameLabel,
                        projectNameValue: config.appName,
                        defaultLocaleLabel: l10n.defaultLocaleLabel,
                        defaultLocaleValue: config.defaultLocale.languageCode,
                        supportedLocalesLabel: l10n.supportedLocalesLabel,
                        supportedLocalesValue: supportedLocales,
                        seedColorLabel: l10n.seedColorLabel,
                        seedColorValue: seedColorHex,
                        hint: l10n.editConfigHint,
                      );

                      if (constraints.maxWidth < 960) {
                        return Column(
                          children: [
                            demoLogicCard,
                            const SizedBox(height: 20),
                            runtimeConfigCard,
                          ],
                        );
                      }

                      return Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(child: demoLogicCard),
                          const SizedBox(width: 20),
                          Expanded(child: runtimeConfigCard),
                        ],
                      );
                    },
                  ),
                  const SizedBox(height: 24),
                  StarterFeaturesCard(
                    title: l10n.starterFeaturesTitle,
                    description: l10n.starterFeaturesDescription,
                    features: [
                      l10n.boilerplateFeatureTheme,
                      l10n.boilerplateFeatureRtl,
                      l10n.boilerplateFeatureFont,
                      l10n.boilerplateFeatureDynamic,
                      l10n.boilerplateFeaturePersistence,
                    ],
                  ),
                  const SizedBox(height: 24),
                  ComponentShowcaseCard(
                    title: l10n.globalWidgetsTitle,
                    description: l10n.globalWidgetsDescription,
                    fieldLabel: l10n.componentFieldLabel,
                    fieldHint: l10n.componentFieldHint,
                    fieldHelper: l10n.componentFieldHelper,
                    fillLabel: l10n.fillSampleText,
                    focusLabel: l10n.focusField,
                    clearLabel: l10n.clearField,
                    previewLabel: l10n.livePreviewLabel,
                    emptyPreviewText: l10n.emptyPreviewText,
                  ),
                  const SizedBox(height: 24),
                  AppCard(
                    accentColor: theme.colorScheme.tertiary,
                    child: Wrap(
                      spacing: 20,
                      runSpacing: 20,
                      alignment: WrapAlignment.spaceBetween,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 620),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Form Fields Lab',
                                style: theme.textTheme.titleLarge?.copyWith(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Open a dedicated screen to test dropdowns, searchable fields, combo boxes, pickers, and grouped form controls.',
                                style: theme.textTheme.bodyLarge,
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                          width: 260,
                          child: AppButton.filled(
                            fullWidth: true,
                            onPressed: () =>
                                context.pushNamed(AppRoute.formFieldsLab.name),
                            icon: Icons.input_rounded,
                            label: 'Open Form Fields Lab',
                          ),
                        ),
                      ],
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

  String _themeModeLabel(AppLocalizations l10n, ThemeMode themeMode) {
    return switch (themeMode) {
      ThemeMode.light => l10n.lightTheme,
      ThemeMode.dark => l10n.darkTheme,
      ThemeMode.system => l10n.systemTheme,
    };
  }

  String _languageLabel(AppLocalizations l10n, String languageCode) {
    return switch (languageCode) {
      'ar' => l10n.arabicLanguage,
      _ => l10n.englishLanguage,
    };
  }
}
