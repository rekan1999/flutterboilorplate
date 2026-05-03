// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get boilerplateReady => 'Reusable starter';

  @override
  String get currentThemeLabel => 'Theme';

  @override
  String get currentLanguageLabel => 'Language';

  @override
  String get switchTheme => 'Switch theme';

  @override
  String get switchLanguage => 'Switch language';

  @override
  String get demoLogicTitle => 'Starter logic';

  @override
  String get demoLogicDescription => 'A Riverpod counter separated from the UI so you can replace the feature without touching the app shell.';

  @override
  String get counterValueLabel => 'Counter value';

  @override
  String get increment => 'Increment';

  @override
  String get decrement => 'Decrement';

  @override
  String get reset => 'Reset';

  @override
  String get runtimeConfigTitle => 'Runtime config';

  @override
  String get runtimeConfigDescription => 'Change a single JSON file to update project branding, default locale, and the theme seed.';

  @override
  String get projectNameLabel => 'Project name';

  @override
  String get defaultLocaleLabel => 'Default locale';

  @override
  String get supportedLocalesLabel => 'Supported locales';

  @override
  String get seedColorLabel => 'Seed color';

  @override
  String get editConfigHint => 'Edit assets/config/app_config.json when you start a new project. The app shell will pick up the new defaults automatically.';

  @override
  String get starterFeaturesTitle => 'What is already wired';

  @override
  String get starterFeaturesDescription => 'Keep these pieces and swap the feature modules as your project grows.';

  @override
  String get boilerplateFeatureTheme => 'Light, dark, and system theme modes';

  @override
  String get boilerplateFeatureRtl => 'English and Arabic localization with RTL support';

  @override
  String get boilerplateFeatureFont => 'Global Cairo font applied from one place';

  @override
  String get boilerplateFeatureDynamic => 'Runtime configuration from a single JSON asset';

  @override
  String get boilerplateFeaturePersistence => 'Theme mode and locale stored locally';

  @override
  String get globalWidgetsTitle => 'Global component system';

  @override
  String get globalWidgetsDescription => 'These are shared project-wide primitives from core/widgets. Use them in any future feature instead of restyling cards, text fields, and buttons again.';

  @override
  String get componentFieldLabel => 'Component preview text';

  @override
  String get componentFieldHint => 'Type anything to test the shared text field';

  @override
  String get componentFieldHelper => 'Focus, fill, and clear actions below use the same shared button component.';

  @override
  String get fillSampleText => 'Fill sample';

  @override
  String get focusField => 'Focus field';

  @override
  String get clearField => 'Clear field';

  @override
  String get livePreviewLabel => 'Live preview';

  @override
  String get emptyPreviewText => 'Your text will appear here with the shared component styling.';

  @override
  String get systemTheme => 'System';

  @override
  String get lightTheme => 'Light';

  @override
  String get darkTheme => 'Dark';

  @override
  String get englishLanguage => 'English';

  @override
  String get arabicLanguage => 'Arabic';
}
