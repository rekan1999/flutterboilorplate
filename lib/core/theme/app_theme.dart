import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

@immutable
class AppThemeColors extends ThemeExtension<AppThemeColors> {
  const AppThemeColors({
    required this.inputFill,
    required this.chipFill,
    required this.softSurface,
    required this.cardGradientStart,
    required this.cardGradientEnd,
    required this.cardShadowBase,
    required this.cardShadowIdleTintAlpha,
    required this.cardShadowHoverTintAlpha,
    required this.heroGradientStart,
    required this.heroGradientEnd,
  });

  final Color inputFill;
  final Color chipFill;
  final Color softSurface;
  final Color cardGradientStart;
  final Color cardGradientEnd;
  final Color cardShadowBase;
  final int cardShadowIdleTintAlpha;
  final int cardShadowHoverTintAlpha;
  final Color heroGradientStart;
  final Color heroGradientEnd;

  @override
  AppThemeColors copyWith({
    Color? inputFill,
    Color? chipFill,
    Color? softSurface,
    Color? cardGradientStart,
    Color? cardGradientEnd,
    Color? cardShadowBase,
    int? cardShadowIdleTintAlpha,
    int? cardShadowHoverTintAlpha,
    Color? heroGradientStart,
    Color? heroGradientEnd,
  }) {
    return AppThemeColors(
      inputFill: inputFill ?? this.inputFill,
      chipFill: chipFill ?? this.chipFill,
      softSurface: softSurface ?? this.softSurface,
      cardGradientStart: cardGradientStart ?? this.cardGradientStart,
      cardGradientEnd: cardGradientEnd ?? this.cardGradientEnd,
      cardShadowBase: cardShadowBase ?? this.cardShadowBase,
      cardShadowIdleTintAlpha:
          cardShadowIdleTintAlpha ?? this.cardShadowIdleTintAlpha,
      cardShadowHoverTintAlpha:
          cardShadowHoverTintAlpha ?? this.cardShadowHoverTintAlpha,
      heroGradientStart: heroGradientStart ?? this.heroGradientStart,
      heroGradientEnd: heroGradientEnd ?? this.heroGradientEnd,
    );
  }

  @override
  AppThemeColors lerp(ThemeExtension<AppThemeColors>? other, double t) {
    if (other is! AppThemeColors) {
      return this;
    }

    return AppThemeColors(
      inputFill: Color.lerp(inputFill, other.inputFill, t) ?? inputFill,
      chipFill: Color.lerp(chipFill, other.chipFill, t) ?? chipFill,
      softSurface: Color.lerp(softSurface, other.softSurface, t) ?? softSurface,
      cardGradientStart:
          Color.lerp(cardGradientStart, other.cardGradientStart, t) ??
          cardGradientStart,
      cardGradientEnd:
          Color.lerp(cardGradientEnd, other.cardGradientEnd, t) ??
          cardGradientEnd,
      cardShadowBase:
          Color.lerp(cardShadowBase, other.cardShadowBase, t) ?? cardShadowBase,
      cardShadowIdleTintAlpha: _lerpAlpha(
        cardShadowIdleTintAlpha,
        other.cardShadowIdleTintAlpha,
        t,
      ),
      cardShadowHoverTintAlpha: _lerpAlpha(
        cardShadowHoverTintAlpha,
        other.cardShadowHoverTintAlpha,
        t,
      ),
      heroGradientStart:
          Color.lerp(heroGradientStart, other.heroGradientStart, t) ??
          heroGradientStart,
      heroGradientEnd:
          Color.lerp(heroGradientEnd, other.heroGradientEnd, t) ??
          heroGradientEnd,
    );
  }

  Color cardShadow(Color accentColor, {required bool isHovered}) {
    final tintAlpha = isHovered
        ? cardShadowHoverTintAlpha
        : cardShadowIdleTintAlpha;

    return Color.alphaBlend(accentColor.withAlpha(tintAlpha), cardShadowBase);
  }

  static int _lerpAlpha(int begin, int end, double t) {
    return (begin + ((end - begin) * t)).round().clamp(0, 255);
  }
}

extension AppThemeDataX on ThemeData {
  AppThemeColors get appColors {
    final colors = extension<AppThemeColors>();
    if (colors == null) {
      throw StateError(
        'AppThemeColors is not configured for the active theme.',
      );
    }

    return colors;
  }
}

extension AppThemeBuildContextX on BuildContext {
  ColorScheme get colorScheme => Theme.of(this).colorScheme;

  AppThemeColors get appColors => Theme.of(this).appColors;
}

class AppTheme {
  const AppTheme._();

  static ThemeData light(Color seedColor) {
    final base = ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(seedColor: seedColor),
      scaffoldBackgroundColor: const Color(0xFFF5F3EE),
    );

    return _applyBranding(base, _lightAppColors(base.colorScheme));
  }

  static ThemeData dark(Color seedColor) {
    final base = ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: ColorScheme.fromSeed(
        seedColor: seedColor,
        brightness: Brightness.dark,
      ),
      scaffoldBackgroundColor: const Color(0xFF101514),
    );

    return _applyBranding(base, _darkAppColors(base.colorScheme));
  }

  static ThemeData _applyBranding(
    ThemeData baseTheme,
    AppThemeColors appColors,
  ) {
    final colorScheme = baseTheme.colorScheme;

    return baseTheme.copyWith(
      extensions: baseTheme.extensions.values.followedBy([appColors]),
      visualDensity: VisualDensity.standard,
      textTheme: GoogleFonts.cairoTextTheme(baseTheme.textTheme),
      primaryTextTheme: GoogleFonts.cairoTextTheme(baseTheme.primaryTextTheme),
      appBarTheme: AppBarTheme(
        centerTitle: false,
        backgroundColor: Colors.transparent,
        foregroundColor: colorScheme.onSurface,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        margin: EdgeInsets.zero,
        clipBehavior: Clip.antiAlias,
        color: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: appColors.inputFill,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 18,
        ),
        hintStyle: TextStyle(
          color: colorScheme.onSurfaceVariant.withAlpha(190),
        ),
        labelStyle: TextStyle(
          color: colorScheme.onSurfaceVariant,
          fontWeight: FontWeight.w600,
        ),
        floatingLabelStyle: TextStyle(
          color: colorScheme.primary,
          fontWeight: FontWeight.w700,
        ),
        prefixIconColor: colorScheme.onSurfaceVariant,
        suffixIconColor: colorScheme.onSurfaceVariant,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(22),
          borderSide: BorderSide(
            color: colorScheme.outlineVariant.withAlpha(140),
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(22),
          borderSide: BorderSide(
            color: colorScheme.outlineVariant.withAlpha(140),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(22),
          borderSide: BorderSide(color: colorScheme.primary, width: 1.6),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(22),
          borderSide: BorderSide(color: colorScheme.error),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(22),
          borderSide: BorderSide(color: colorScheme.error, width: 1.6),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(0, 56),
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
          backgroundColor: colorScheme.primary,
          foregroundColor: colorScheme.onPrimary,
          textStyle: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.1,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(0, 56),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
          foregroundColor: colorScheme.onSurface,
          side: BorderSide(color: colorScheme.outlineVariant.withAlpha(180)),
          textStyle: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.1,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          minimumSize: const Size(0, 48),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          foregroundColor: colorScheme.primary,
          textStyle: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.1,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
        ),
      ),
      chipTheme: baseTheme.chipTheme.copyWith(
        backgroundColor: appColors.chipFill,
        side: BorderSide(color: colorScheme.outlineVariant.withAlpha(80)),
        labelStyle: TextStyle(
          color: colorScheme.onSurface,
          fontWeight: FontWeight.w600,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(40)),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      ),
    );
  }

  static AppThemeColors _lightAppColors(ColorScheme colorScheme) {
    return AppThemeColors(
      inputFill: Colors.white,
      chipFill: colorScheme.surface,
      softSurface: colorScheme.surface.withAlpha(210),
      cardGradientStart: Colors.white,
      cardGradientEnd: const Color(0xFFF7F3EA),
      cardShadowBase: Colors.transparent,
      cardShadowIdleTintAlpha: 12,
      cardShadowHoverTintAlpha: 28,
      heroGradientStart: colorScheme.primaryContainer,
      heroGradientEnd: const Color(0xFFF2E8D8),
    );
  }

  static AppThemeColors _darkAppColors(ColorScheme colorScheme) {
    return AppThemeColors(
      inputFill: colorScheme.surfaceContainerLow,
      chipFill: colorScheme.surfaceContainerHigh,
      softSurface: colorScheme.surface.withAlpha(210),
      cardGradientStart: colorScheme.surface,
      cardGradientEnd: colorScheme.surfaceContainerLow,
      cardShadowBase: Colors.black.withAlpha(45),
      cardShadowIdleTintAlpha: 0,
      cardShadowHoverTintAlpha: 0,
      heroGradientStart: colorScheme.primaryContainer,
      heroGradientEnd: colorScheme.surfaceContainerHighest,
    );
  }
}
