import 'package:flutter/material.dart';

import '../../../../core/widgets/app_widgets.dart';

class StarterFeaturesCard extends StatelessWidget {
  const StarterFeaturesCard({
    super.key,
    required this.title,
    required this.description,
    required this.features,
  });

  final String title;
  final String description;
  final List<String> features;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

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
          const SizedBox(height: 20),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: features
                .map((feature) => Chip(label: Text(feature)))
                .toList(growable: false),
          ),
        ],
      ),
    );
  }
}
