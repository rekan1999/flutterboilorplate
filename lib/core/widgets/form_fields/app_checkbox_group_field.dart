import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'app_select_option.dart';

class AppCheckboxGroupField<T> extends FormField<Set<T>> {
  AppCheckboxGroupField({
    super.key,
    required this.options,
    this.labelText,
    this.helperText,
    this.spacing = 10,
    this.runSpacing = 10,
    this.onChanged,
    Set<T>? initialValue,
    super.enabled = true,
    AutovalidateMode autovalidateMode = AutovalidateMode.disabled,
    super.validator,
  }) : super(
         initialValue: initialValue ?? <T>{},
         autovalidateMode: autovalidateMode,
         builder: (field) {
           final state = field as _AppCheckboxGroupFieldState<T>;
           return state.buildField();
         },
       );

  final List<AppSelectOption<T>> options;
  final String? labelText;
  final String? helperText;
  final double spacing;
  final double runSpacing;
  final ValueChanged<Set<T>>? onChanged;

  @override
  FormFieldState<Set<T>> createState() => _AppCheckboxGroupFieldState<T>();
}

class _AppCheckboxGroupFieldState<T> extends FormFieldState<Set<T>> {
  @override
  AppCheckboxGroupField<T> get widget =>
      super.widget as AppCheckboxGroupField<T>;

  @override
  void didUpdateWidget(covariant AppCheckboxGroupField<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!setEquals(widget.initialValue, oldWidget.initialValue) &&
        !setEquals(widget.initialValue, value)) {
      setValue(widget.initialValue ?? <T>{});
    }
  }

  Widget buildField() {
    final colorScheme = Theme.of(context).colorScheme;
    final currentValues = value ?? <T>{};

    return InputDecorator(
      isEmpty: currentValues.isEmpty,
      decoration: InputDecoration(
        enabled: widget.enabled,
        labelText: widget.labelText,
        helperText: widget.helperText,
        errorText: errorText,
        alignLabelWithHint: true,
        contentPadding: const EdgeInsets.all(18),
      ),
      child: Wrap(
        spacing: widget.spacing,
        runSpacing: widget.runSpacing,
        children: widget.options
            .map((option) {
              final isSelected = currentValues.contains(option.value);

              return _ChoiceGroupTile(
                label: option.label,
                leading: option.leading,
                trailing: option.trailing,
                selected: isSelected,
                enabled: widget.enabled && option.enabled,
                activeColor: colorScheme.primary,
                control: Checkbox(
                  value: isSelected,
                  onChanged: widget.enabled && option.enabled
                      ? (_) => _toggle(option.value)
                      : null,
                ),
                onTap: widget.enabled && option.enabled
                    ? () => _toggle(option.value)
                    : null,
              );
            })
            .toList(growable: false),
      ),
    );
  }

  void _toggle(T optionValue) {
    final nextValue = <T>{...(value ?? <T>{})};
    if (nextValue.contains(optionValue)) {
      nextValue.remove(optionValue);
    } else {
      nextValue.add(optionValue);
    }

    didChange(nextValue);
    widget.onChanged?.call(nextValue);
  }
}

class _ChoiceGroupTile extends StatelessWidget {
  const _ChoiceGroupTile({
    required this.label,
    required this.control,
    required this.selected,
    required this.enabled,
    required this.activeColor,
    this.leading,
    this.trailing,
    this.onTap,
  });

  final String label;
  final Widget control;
  final bool selected;
  final bool enabled;
  final Color activeColor;
  final Widget? leading;
  final Widget? trailing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Ink(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: selected
                ? activeColor.withAlpha(24)
                : colorScheme.surface.withAlpha(190),
            border: Border.all(
              color: selected
                  ? activeColor.withAlpha(90)
                  : colorScheme.outlineVariant.withAlpha(120),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              control,
              if (leading != null) ...[const SizedBox(width: 4), leading!],
              const SizedBox(width: 8),
              Flexible(child: Text(label)),
              if (trailing != null) ...[const SizedBox(width: 8), trailing!],
            ],
          ),
        ),
      ),
    );
  }
}
