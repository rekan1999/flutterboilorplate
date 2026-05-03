import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en')
  ];

  /// No description provided for @boilerplateReady.
  ///
  /// In en, this message translates to:
  /// **'Reusable starter'**
  String get boilerplateReady;

  /// No description provided for @currentThemeLabel.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get currentThemeLabel;

  /// No description provided for @currentLanguageLabel.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get currentLanguageLabel;

  /// No description provided for @switchTheme.
  ///
  /// In en, this message translates to:
  /// **'Switch theme'**
  String get switchTheme;

  /// No description provided for @switchLanguage.
  ///
  /// In en, this message translates to:
  /// **'Switch language'**
  String get switchLanguage;

  /// No description provided for @demoLogicTitle.
  ///
  /// In en, this message translates to:
  /// **'Starter logic'**
  String get demoLogicTitle;

  /// No description provided for @demoLogicDescription.
  ///
  /// In en, this message translates to:
  /// **'A Riverpod counter separated from the UI so you can replace the feature without touching the app shell.'**
  String get demoLogicDescription;

  /// No description provided for @counterValueLabel.
  ///
  /// In en, this message translates to:
  /// **'Counter value'**
  String get counterValueLabel;

  /// No description provided for @increment.
  ///
  /// In en, this message translates to:
  /// **'Increment'**
  String get increment;

  /// No description provided for @decrement.
  ///
  /// In en, this message translates to:
  /// **'Decrement'**
  String get decrement;

  /// No description provided for @reset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get reset;

  /// No description provided for @runtimeConfigTitle.
  ///
  /// In en, this message translates to:
  /// **'Runtime config'**
  String get runtimeConfigTitle;

  /// No description provided for @runtimeConfigDescription.
  ///
  /// In en, this message translates to:
  /// **'Change a single JSON file to update project branding, default locale, and the theme seed.'**
  String get runtimeConfigDescription;

  /// No description provided for @projectNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Project name'**
  String get projectNameLabel;

  /// No description provided for @defaultLocaleLabel.
  ///
  /// In en, this message translates to:
  /// **'Default locale'**
  String get defaultLocaleLabel;

  /// No description provided for @supportedLocalesLabel.
  ///
  /// In en, this message translates to:
  /// **'Supported locales'**
  String get supportedLocalesLabel;

  /// No description provided for @seedColorLabel.
  ///
  /// In en, this message translates to:
  /// **'Seed color'**
  String get seedColorLabel;

  /// No description provided for @editConfigHint.
  ///
  /// In en, this message translates to:
  /// **'Edit assets/config/app_config.json when you start a new project. The app shell will pick up the new defaults automatically.'**
  String get editConfigHint;

  /// No description provided for @starterFeaturesTitle.
  ///
  /// In en, this message translates to:
  /// **'What is already wired'**
  String get starterFeaturesTitle;

  /// No description provided for @starterFeaturesDescription.
  ///
  /// In en, this message translates to:
  /// **'Keep these pieces and swap the feature modules as your project grows.'**
  String get starterFeaturesDescription;

  /// No description provided for @boilerplateFeatureTheme.
  ///
  /// In en, this message translates to:
  /// **'Light, dark, and system theme modes'**
  String get boilerplateFeatureTheme;

  /// No description provided for @boilerplateFeatureRtl.
  ///
  /// In en, this message translates to:
  /// **'English and Arabic localization with RTL support'**
  String get boilerplateFeatureRtl;

  /// No description provided for @boilerplateFeatureFont.
  ///
  /// In en, this message translates to:
  /// **'Global Cairo font applied from one place'**
  String get boilerplateFeatureFont;

  /// No description provided for @boilerplateFeatureDynamic.
  ///
  /// In en, this message translates to:
  /// **'Runtime configuration from a single JSON asset'**
  String get boilerplateFeatureDynamic;

  /// No description provided for @boilerplateFeaturePersistence.
  ///
  /// In en, this message translates to:
  /// **'Theme mode and locale stored locally'**
  String get boilerplateFeaturePersistence;

  /// No description provided for @globalWidgetsTitle.
  ///
  /// In en, this message translates to:
  /// **'Global component system'**
  String get globalWidgetsTitle;

  /// No description provided for @globalWidgetsDescription.
  ///
  /// In en, this message translates to:
  /// **'These are shared project-wide primitives from core/widgets. Use them in any future feature instead of restyling cards, text fields, and buttons again.'**
  String get globalWidgetsDescription;

  /// No description provided for @componentFieldLabel.
  ///
  /// In en, this message translates to:
  /// **'Component preview text'**
  String get componentFieldLabel;

  /// No description provided for @componentFieldHint.
  ///
  /// In en, this message translates to:
  /// **'Type anything to test the shared text field'**
  String get componentFieldHint;

  /// No description provided for @componentFieldHelper.
  ///
  /// In en, this message translates to:
  /// **'Focus, fill, and clear actions below use the same shared button component.'**
  String get componentFieldHelper;

  /// No description provided for @fillSampleText.
  ///
  /// In en, this message translates to:
  /// **'Fill sample'**
  String get fillSampleText;

  /// No description provided for @focusField.
  ///
  /// In en, this message translates to:
  /// **'Focus field'**
  String get focusField;

  /// No description provided for @clearField.
  ///
  /// In en, this message translates to:
  /// **'Clear field'**
  String get clearField;

  /// No description provided for @livePreviewLabel.
  ///
  /// In en, this message translates to:
  /// **'Live preview'**
  String get livePreviewLabel;

  /// No description provided for @emptyPreviewText.
  ///
  /// In en, this message translates to:
  /// **'Your text will appear here with the shared component styling.'**
  String get emptyPreviewText;

  /// No description provided for @systemTheme.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get systemTheme;

  /// No description provided for @lightTheme.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get lightTheme;

  /// No description provided for @darkTheme.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get darkTheme;

  /// No description provided for @englishLanguage.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get englishLanguage;

  /// No description provided for @arabicLanguage.
  ///
  /// In en, this message translates to:
  /// **'Arabic'**
  String get arabicLanguage;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {


  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar': return AppLocalizationsAr();
    case 'en': return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
