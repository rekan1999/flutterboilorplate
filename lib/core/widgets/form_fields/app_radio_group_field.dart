import 'package:flutter/material.dart';

import 'app_select_option.dart';

class AppRadioGroupField<T> extends FormField<T> {
  AppRadioGroupField({
    super.key,
    required this.options,
    this.labelText,
    this.helperText,
    this.spacing = 10,
    this.runSpacing = 10,
    this.onChanged,
    super.validator,
    super.initialValue,
    super.enabled = true,
    super.autovalidateMode = AutovalidateMode.disabled,
  }) : super(
         builder: (field) {
           final state = field as _AppRadioGroupFieldState<T>;
           return state.buildField();
         },
       );

  final List<AppSelectOption<T>> options;
  final String? labelText;
  final String? helperText;
  final double spacing;
  final double runSpacing;
  final ValueChanged<T?>? onChanged;

  @override
  FormFieldState<T> createState() => _AppRadioGroupFieldState<T>();
}

class _AppRadioGroupFieldState<T> extends FormFieldState<T> {
  @override
  AppRadioGroupField<T> get widget => super.widget as AppRadioGroupField<T>;

  @override
  void didUpdateWidget(covariant AppRadioGroupField<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.initialValue != oldWidget.initialValue &&
        widget.initialValue != value) {
      setValue(widget.initialValue);
    }
  }

  Widget buildField() {
    final colorScheme = Theme.of(context).colorScheme;

    return InputDecorator(
      isEmpty: value == null,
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
              final isSelected = option.value == value;

              return _RadioChoiceTile<T>(
                option: option,
                selected: isSelected,
                enabled: widget.enabled && option.enabled,
                activeColor: colorScheme.primary,
                onTap: widget.enabled && option.enabled
                    ? () => _select(option.value)
                    : null,
              );
            })
            .toList(growable: false),
      ),
    );
  }

  void _select(T nextValue) {
    didChange(nextValue);
    widget.onChanged?.call(nextValue);
  }
}

class _RadioChoiceTile<T> extends StatelessWidget {
  const _RadioChoiceTile({
    required this.option,
    required this.selected,
    required this.enabled,
    required this.activeColor,
    this.onTap,
  });

  final AppSelectOption<T> option;
  final bool selected;
  final bool enabled;
  final Color activeColor;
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
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: 22,
                height: 22,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: selected
                        ? activeColor
                        : colorScheme.outlineVariant.withAlpha(180),
                    width: 2,
                  ),
                ),
                child: Center(
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    width: selected ? 10 : 0,
                    height: selected ? 10 : 0,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: selected ? activeColor : Colors.transparent,
                    ),
                  ),
                ),
              ),
              if (option.leading != null) ...[
                const SizedBox(width: 4),
                option.leading!,
              ],
              const SizedBox(width: 8),
              Flexible(child: Text(option.label)),
              if (option.trailing != null) ...[
                const SizedBox(width: 8),
                option.trailing!,
              ],
            ],
          ),
        ),
      ),
    );
  }
}
