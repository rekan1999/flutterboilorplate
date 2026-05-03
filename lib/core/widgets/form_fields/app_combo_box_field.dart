import 'package:flutter/material.dart';

import '../../theme/app_theme.dart';
import 'app_select_option.dart';

class AppComboBoxField<T> extends StatelessWidget {
  const AppComboBoxField({
    super.key,
    required this.options,
    this.initialText,
    this.labelText,
    this.hintText,
    this.helperText,
    this.prefixIcon,
    this.enabled = true,
    this.maxOptionsToShow = 6,
    this.textInputAction,
    this.autofillHints,
    this.validator,
    this.onChanged,
    this.onSelected,
  }) : assert(maxOptionsToShow > 0);

  final List<AppSelectOption<T>> options;
  final String? initialText;
  final String? labelText;
  final String? hintText;
  final String? helperText;
  final IconData? prefixIcon;
  final bool enabled;
  final int maxOptionsToShow;
  final TextInputAction? textInputAction;
  final Iterable<String>? autofillHints;
  final FormFieldValidator<String>? validator;
  final ValueChanged<String>? onChanged;
  final ValueChanged<AppSelectOption<T>>? onSelected;

  @override
  Widget build(BuildContext context) {
    return Autocomplete<AppSelectOption<T>>(
      initialValue: TextEditingValue(text: initialText ?? ''),
      displayStringForOption: (option) => option.label,
      optionsBuilder: (textEditingValue) {
        if (!enabled) {
          return Iterable<AppSelectOption<T>>.empty();
        }

        final query = textEditingValue.text.trim();
        return options
            .where((option) => option.matches(query))
            .take(maxOptionsToShow);
      },
      onSelected: (option) => onSelected?.call(option),
      fieldViewBuilder: (context, controller, focusNode, onFieldSubmitted) {
        return TextFormField(
          controller: controller,
          focusNode: focusNode,
          enabled: enabled,
          validator: validator,
          textInputAction: textInputAction,
          autofillHints: autofillHints,
          onChanged: onChanged,
          onTapOutside: (_) => FocusManager.instance.primaryFocus?.unfocus(),
          decoration: InputDecoration(
            labelText: labelText,
            hintText: hintText,
            helperText: helperText,
            prefixIcon: prefixIcon == null ? null : Icon(prefixIcon),
            suffixIcon: const Icon(Icons.unfold_more_rounded),
          ),
        );
      },
      optionsViewBuilder: (context, onSelected, availableOptions) {
        final entries = availableOptions.toList(growable: false);
        final colorScheme = context.colorScheme;
        final appColors = context.appColors;

        return Align(
          alignment: Alignment.topLeft,
          child: Material(
            color: Colors.transparent,
            child: Container(
              constraints: const BoxConstraints(maxWidth: 420, maxHeight: 280),
              margin: const EdgeInsets.only(top: 8),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: <Color>[
                    appColors.cardGradientStart,
                    appColors.cardGradientEnd,
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(
                  color: colorScheme.outlineVariant.withAlpha(120),
                ),
                boxShadow: [
                  BoxShadow(
                    color: appColors.cardShadow(
                      colorScheme.primary,
                      isHovered: false,
                    ),
                    blurRadius: 22,
                    offset: const Offset(0, 12),
                  ),
                ],
              ),
              child: ListView.separated(
                padding: const EdgeInsets.all(12),
                shrinkWrap: true,
                itemCount: entries.length,
                separatorBuilder: (_, _) => const SizedBox(height: 8),
                itemBuilder: (context, index) {
                  final option = entries[index];

                  return Material(
                    color: Colors.transparent,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(18),
                      onTap: () => onSelected(option),
                      child: Ink(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 12,
                        ),
                        decoration: BoxDecoration(
                          color: colorScheme.surface.withAlpha(210),
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Row(
                          children: [
                            if (option.leading != null) ...[
                              option.leading!,
                              const SizedBox(width: 12),
                            ],
                            Expanded(child: Text(option.label)),
                            if (option.trailing != null) ...[
                              const SizedBox(width: 12),
                              option.trailing!,
                            ],
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        );
      },
    );
  }
}
