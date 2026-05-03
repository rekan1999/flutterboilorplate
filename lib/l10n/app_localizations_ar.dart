// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get boilerplateReady => 'قالب جاهز لإعادة الاستخدام';

  @override
  String get currentThemeLabel => 'المظهر';

  @override
  String get currentLanguageLabel => 'اللغة';

  @override
  String get switchTheme => 'تبديل المظهر';

  @override
  String get switchLanguage => 'تبديل اللغة';

  @override
  String get demoLogicTitle => 'منطق جاهز';

  @override
  String get demoLogicDescription => 'عداد بسيط باستخدام Riverpod ومفصول عن الواجهة حتى تستبدله بميزة المشروع بدون لمس غلاف التطبيق.';

  @override
  String get counterValueLabel => 'قيمة العداد';

  @override
  String get increment => 'زيادة';

  @override
  String get decrement => 'إنقاص';

  @override
  String get reset => 'إعادة ضبط';

  @override
  String get runtimeConfigTitle => 'إعدادات ديناميكية';

  @override
  String get runtimeConfigDescription => 'غيّر ملف JSON واحد لتحديث اسم المشروع واللغة الافتراضية ولون الثيم.';

  @override
  String get projectNameLabel => 'اسم المشروع';

  @override
  String get defaultLocaleLabel => 'اللغة الافتراضية';

  @override
  String get supportedLocalesLabel => 'اللغات المدعومة';

  @override
  String get seedColorLabel => 'لون الثيم';

  @override
  String get editConfigHint => 'عدّل ملف assets/config/app_config.json عند بدء مشروع جديد وسيقرأ غلاف التطبيق الإعدادات الجديدة تلقائيًا.';

  @override
  String get starterFeaturesTitle => 'الأجزاء الجاهزة';

  @override
  String get starterFeaturesDescription => 'احتفظ بهذه الطبقات وبدّل وحدات الميزات حسب احتياج المشروع.';

  @override
  String get boilerplateFeatureTheme => 'أوضاع مظهر فاتح وداكن والنظام';

  @override
  String get boilerplateFeatureRtl => 'دعم العربية والإنجليزية مع اتجاه RTL تلقائي';

  @override
  String get boilerplateFeatureFont => 'خط Cairo مطبق من مكان واحد';

  @override
  String get boilerplateFeatureDynamic => 'إعدادات تشغيل من ملف JSON واحد';

  @override
  String get boilerplateFeaturePersistence => 'حفظ اللغة والمظهر محليًا';

  @override
  String get globalWidgetsTitle => 'نظام مكونات عام';

  @override
  String get globalWidgetsDescription => 'هذه عناصر مشتركة على مستوى المشروع بالكامل داخل core/widgets. استخدمها في أي ميزة جديدة بدل إعادة تنسيق البطاقات وحقول الإدخال والأزرار كل مرة.';

  @override
  String get componentFieldLabel => 'نص معاينة المكون';

  @override
  String get componentFieldHint => 'اكتب أي شيء لتجربة حقل الإدخال المشترك';

  @override
  String get componentFieldHelper => 'أزرار التركيز والملء والمسح بالأسفل تستخدم نفس مكون الزر المشترك.';

  @override
  String get fillSampleText => 'املأ المثال';

  @override
  String get focusField => 'ركّز الحقل';

  @override
  String get clearField => 'امسح الحقل';

  @override
  String get livePreviewLabel => 'معاينة مباشرة';

  @override
  String get emptyPreviewText => 'سيظهر النص هنا باستخدام تنسيق المكونات المشتركة.';

  @override
  String get systemTheme => 'النظام';

  @override
  String get lightTheme => 'فاتح';

  @override
  String get darkTheme => 'داكن';

  @override
  String get englishLanguage => 'الإنجليزية';

  @override
  String get arabicLanguage => 'العربية';
}
