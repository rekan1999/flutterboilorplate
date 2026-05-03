import 'package:flutter/material.dart';

class AppTimeField extends FormField<TimeOfDay> {
  AppTimeField({
    super.key,
    this.labelText,
    this.hintText,
    this.helperText,
    this.prefixIcon = Icons.schedule_rounded,
    this.onChanged,
    this.timePickerBuilder,
    super.validator,
    super.initialValue,
    super.enabled = true,
    super.autovalidateMode = AutovalidateMode.disabled,
  }) : super(
         builder: (field) {
           final state = field as _AppTimeFieldState;
           return state.buildField();
         },
       );

  final String? labelText;
  final String? hintText;
  final String? helperText;
  final IconData prefixIcon;
  final TransitionBuilder? timePickerBuilder;
  final ValueChanged<TimeOfDay?>? onChanged;

  @override
  FormFieldState<TimeOfDay> createState() => _AppTimeFieldState();
}

class _AppTimeFieldState extends FormFieldState<TimeOfDay> {
  @override
  AppTimeField get widget => super.widget as AppTimeField;

  @override
  void didUpdateWidget(covariant AppTimeField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.initialValue != oldWidget.initialValue &&
        widget.initialValue != value) {
      setValue(widget.initialValue);
    }
  }

  Widget buildField() {
    final context = this.context;
    final theme = Theme.of(context);
    final selectedTime = value;
    final displayText = selectedTime == null
        ? (widget.hintText ?? '')
        : MaterialLocalizations.of(context).formatTimeOfDay(
            selectedTime,
            alwaysUse24HourFormat: MediaQuery.alwaysUse24HourFormatOf(context),
          );

    return InkWell(
      onTap: widget.enabled ? _pickTime : null,
      borderRadius: BorderRadius.circular(22),
      child: InputDecorator(
        isEmpty: selectedTime == null,
        decoration: InputDecoration(
          enabled: widget.enabled,
          labelText: widget.labelText,
          hintText: widget.hintText,
          helperText: widget.helperText,
          errorText: errorText,
          prefixIcon: Icon(widget.prefixIcon),
          suffixIcon: const Icon(Icons.access_time_filled_rounded),
        ),
        child: Text(
          displayText,
          style: selectedTime == null
              ? theme.textTheme.bodyLarge?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                )
              : theme.textTheme.bodyLarge,
        ),
      ),
    );
  }

  Future<void> _pickTime() async {
    final pickedTime = await showTimePicker(
      context: context,
      initialTime: value ?? widget.initialValue ?? TimeOfDay.now(),
      builder: widget.timePickerBuilder,
    );

    if (pickedTime != value) {
      didChange(pickedTime);
      widget.onChanged?.call(pickedTime);
    }
  }
}
