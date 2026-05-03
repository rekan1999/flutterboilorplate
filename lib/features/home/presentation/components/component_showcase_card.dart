import 'package:flutter/material.dart';

import '../../../../core/widgets/app_widgets.dart';

class ComponentShowcaseCard extends StatefulWidget {
  const ComponentShowcaseCard({
    super.key,
    required this.title,
    required this.description,
    required this.fieldLabel,
    required this.fieldHint,
    required this.fieldHelper,
    required this.fillLabel,
    required this.focusLabel,
    required this.clearLabel,
    required this.previewLabel,
    required this.emptyPreviewText,
  });

  final String title;
  final String description;
  final String fieldLabel;
  final String fieldHint;
  final String fieldHelper;
  final String fillLabel;
  final String focusLabel;
  final String clearLabel;
  final String previewLabel;
  final String emptyPreviewText;

  @override
  State<ComponentShowcaseCard> createState() => _ComponentShowcaseCardState();
}

class _ComponentShowcaseCardState extends State<ComponentShowcaseCard> {
  late final TextEditingController _controller;
  late final FocusNode _focusNode;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
    _focusNode = FocusNode();
    _controller.addListener(_handleTextChanged);
  }

  @override
  void dispose() {
    _controller
      ..removeListener(_handleTextChanged)
      ..dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final previewText = _controller.text.trim();

    return AppCard(
      accentColor: colorScheme.secondary,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.title,
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          Text(widget.description, style: theme.textTheme.bodyLarge),
          const SizedBox(height: 24),
          AppTextField(
            controller: _controller,
            focusNode: _focusNode,
            labelText: widget.fieldLabel,
            hintText: widget.fieldHint,
            helperText: widget.fieldHelper,
            prefixIcon: Icons.auto_awesome_rounded,
            textInputAction: TextInputAction.done,
          ),
          const SizedBox(height: 20),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              AppButton.filled(
                onPressed: _fillSample,
                icon: Icons.bolt_rounded,
                label: widget.fillLabel,
              ),
              AppButton.outlined(
                onPressed: () => _focusNode.requestFocus(),
                icon: Icons.ads_click_rounded,
                label: widget.focusLabel,
              ),
              AppButton.text(
                onPressed: _clearField,
                icon: Icons.clear_rounded,
                label: widget.clearLabel,
              ),

              SizedBox(
                width: double.infinity,
                child: AppButton.filled(
                  onPressed: () => _showPreviewSheet(context, previewText),
                  icon: Icons.vertical_align_top_rounded,
                  label: widget.previewLabel,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              gradient: LinearGradient(
                colors: [
                  colorScheme.secondaryContainer.withAlpha(150),
                  colorScheme.surfaceContainerHighest.withAlpha(180),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.previewLabel,
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 8),
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 220),
                  switchInCurve: Curves.easeOutCubic,
                  switchOutCurve: Curves.easeInCubic,
                  child: Text(
                    previewText.isEmpty ? widget.emptyPreviewText : previewText,
                    key: ValueKey(previewText.isEmpty ? 'empty' : previewText),
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _handleTextChanged() {
    setState(() {});
  }

  void _fillSample() {
    _controller.text = 'Warm surfaces, smooth motion, reusable system.';
    _controller.selection = TextSelection.fromPosition(
      TextPosition(offset: _controller.text.length),
    );
  }

  void _clearField() {
    _controller.clear();
    _focusNode.unfocus();
  }

  Future<void> _showPreviewSheet(BuildContext context, String previewText) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final bodyText = previewText.isEmpty
        ? widget.emptyPreviewText
        : previewText;

    return showAppBottomSheet<void>(
      context: context,
      title: widget.previewLabel,
      subtitle: widget.description,
      accentColor: colorScheme.secondary,
      motion: const AppBottomSheetMotion(
        duration: Duration(milliseconds: 520),
        reverseDuration: Duration(milliseconds: 260),
        beginOffset: Offset(0, 0.1),
        initialScale: 0.94,
        initialOpacity: 0.68,
      ),
      builder: (sheetContext) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                gradient: LinearGradient(
                  colors: [
                    colorScheme.secondaryContainer.withAlpha(140),
                    colorScheme.surfaceContainerHighest.withAlpha(180),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: colorScheme.surface.withAlpha(210),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.auto_awesome_rounded,
                        color: colorScheme.secondary,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Text(
                        bodyText,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 18),
            Row(
              children: [
                Expanded(
                  child: AppButton.outlined(
                    onPressed: () {
                      Navigator.of(sheetContext).pop();
                      _clearField();
                    },
                    label: widget.clearLabel,
                    icon: Icons.clear_rounded,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: AppButton.filled(
                    onPressed: () {
                      Navigator.of(sheetContext).pop();
                      _fillSample();
                    },
                    label: widget.fillLabel,
                    icon: Icons.bolt_rounded,
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}
