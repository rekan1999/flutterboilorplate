import 'package:flutter/material.dart';

import '../../../../core/widgets/app_widgets.dart';

class DemoLogicCard extends StatelessWidget {
  const DemoLogicCard({
    super.key,
    required this.title,
    required this.description,
    required this.counterValueLabel,
    required this.incrementLabel,
    required this.decrementLabel,
    required this.resetLabel,
    required this.counterValue,
    required this.onIncrement,
    required this.onDecrement,
    required this.onReset,
  });

  final String title;
  final String description;
  final String counterValueLabel;
  final String incrementLabel;
  final String decrementLabel;
  final String resetLabel;
  final int counterValue;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;
  final VoidCallback onReset;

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
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: colorScheme.surfaceContainerHighest.withAlpha(140),
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(counterValueLabel, style: theme.textTheme.titleMedium),
                const SizedBox(height: 8),
                Text(
                  '$counterValue',
                  style: theme.textTheme.displaySmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              AppButton.filled(
                onPressed: onIncrement,
                icon: Icons.add,
                label: incrementLabel,
              ),
              AppButton.outlined(
                onPressed: onDecrement,
                icon: Icons.remove,
                label: decrementLabel,
              ),
              AppButton.text(
                onPressed: onReset,
                icon: Icons.refresh_outlined,
                label: resetLabel,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
