import 'package:flutter/material.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/app_widgets.dart';
import 'home_status_tile.dart';

class HomeHeroSection extends StatelessWidget {
  const HomeHeroSection({
    super.key,
    required this.readyLabel,
    required this.appName,
    required this.headline,
    required this.description,
    required this.currentThemeLabel,
    required this.currentThemeValue,
    required this.currentLanguageLabel,
    required this.currentLanguageValue,
    required this.switchThemeLabel,
    required this.switchLanguageLabel,
    required this.onSwitchTheme,
    required this.onSwitchLanguage,
  });

  final String readyLabel;
  final String appName;
  final String headline;
  final String description;
  final String currentThemeLabel;
  final String currentThemeValue;
  final String currentLanguageLabel;
  final String currentLanguageValue;
  final String switchThemeLabel;
  final String switchLanguageLabel;
  final VoidCallback onSwitchTheme;
  final VoidCallback onSwitchLanguage;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appColors = context.appColors;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: <Color>[
            appColors.heroGradientStart,
            appColors.heroGradientEnd,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(32),
      ),
      child: Wrap(
        spacing: 24,
        runSpacing: 24,
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: appColors.softSurface,
                    borderRadius: BorderRadius.circular(99),
                  ),
                  child: Text(readyLabel, style: theme.textTheme.labelLarge),
                ),
                const SizedBox(height: 18),
                Text(
                  appName,
                  style: theme.textTheme.displaySmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  headline,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 12),
                Text(description, style: theme.textTheme.titleMedium),
              ],
            ),
          ),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 320),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                HomeStatusTile(
                  label: currentThemeLabel,
                  value: currentThemeValue,
                  icon: Icons.color_lens_outlined,
                ),
                const SizedBox(height: 12),
                HomeStatusTile(
                  label: currentLanguageLabel,
                  value: currentLanguageValue,
                  icon: Icons.language_outlined,
                ),
                const SizedBox(height: 16),
                AppButton.filled(
                  onPressed: onSwitchTheme,
                  icon: Icons.brightness_6_outlined,
                  label: switchThemeLabel,
                ),
                const SizedBox(height: 12),
                AppButton.outlined(
                  onPressed: onSwitchLanguage,
                  icon: Icons.swap_horiz_outlined,
                  label: switchLanguageLabel,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
