import 'package:flutter/material.dart';

import '../../../../core/widgets/app_widgets.dart';
import 'home_config_row.dart';

class RuntimeConfigCard extends StatelessWidget {
  const RuntimeConfigCard({
    super.key,
    required this.title,
    required this.description,
    required this.projectNameLabel,
    required this.projectNameValue,
    required this.defaultLocaleLabel,
    required this.defaultLocaleValue,
    required this.supportedLocalesLabel,
    required this.supportedLocalesValue,
    required this.seedColorLabel,
    required this.seedColorValue,
    required this.hint,
  });

  final String title;
  final String description;
  final String projectNameLabel;
  final String projectNameValue;
  final String defaultLocaleLabel;
  final String defaultLocaleValue;
  final String supportedLocalesLabel;
  final String supportedLocalesValue;
  final String seedColorLabel;
  final String seedColorValue;
  final String hint;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          Text(description, style: theme.textTheme.bodyLarge),
          const SizedBox(height: 24),
          HomeConfigRow(label: projectNameLabel, value: projectNameValue),
          const SizedBox(height: 14),
          HomeConfigRow(label: defaultLocaleLabel, value: defaultLocaleValue),
          const SizedBox(height: 14),
          HomeConfigRow(
            label: supportedLocalesLabel,
            value: supportedLocalesValue,
          ),
          const SizedBox(height: 14),
          HomeConfigRow(label: seedColorLabel, value: seedColorValue),
          const SizedBox(height: 20),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              color: colorScheme.primaryContainer.withAlpha(120),
            ),
            child: Text(hint, style: theme.textTheme.bodyLarge),
          ),
        ],
      ),
    );
  }
}
