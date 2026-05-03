import 'package:flutter/material.dart';

import 'app_select_option.dart';

class AppDropdownField<T> extends StatelessWidget {
  const AppDropdownField({
    super.key,
    required this.options,
    this.value,
    this.labelText,
    this.hintText,
    this.helperText,
    this.prefixIcon,
    this.enabled = true,
    this.isExpanded = true,
    this.autovalidateMode,
    this.validator,
    this.onChanged,
  });

  final List<AppSelectOption<T>> options;
  final T? value;
  final String? labelText;
  final String? hintText;
  final String? helperText;
  final IconData? prefixIcon;
  final bool enabled;
  final bool isExpanded;
  final AutovalidateMode? autovalidateMode;
  final FormFieldValidator<T>? validator;
  final ValueChanged<T?>? onChanged;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<T>(
      initialValue: value,
      isExpanded: isExpanded,
      autovalidateMode: autovalidateMode,
      validator: validator,
      onChanged: enabled ? onChanged : null,
      decoration: InputDecoration(
        labelText: labelText,
        hintText: hintText,
        helperText: helperText,
        prefixIcon: prefixIcon == null ? null : Icon(prefixIcon),
      ),
      icon: const Icon(Icons.keyboard_arrow_down_rounded),
      items: options
          .map((option) {
            return DropdownMenuItem<T>(
              value: option.value,
              enabled: option.enabled,
              child: _AppSelectOptionContent(option: option),
            );
          })
          .toList(growable: false),
    );
  }
}

class _AppSelectOptionContent<T> extends StatelessWidget {
  const _AppSelectOptionContent({required this.option});

  final AppSelectOption<T> option;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      children: [
        if (option.leading != null) ...[
          option.leading!,
          const SizedBox(width: 12),
        ],
        Expanded(
          child: Text(
            option.label,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.bodyLarge,
          ),
        ),
        if (option.trailing != null) ...[
          const SizedBox(width: 12),
          option.trailing!,
        ],
      ],
    );
  }
}
