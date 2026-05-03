import 'package:flutter/material.dart';

class AppDateField extends FormField<DateTime> {
  AppDateField({
    super.key,
    this.labelText,
    this.hintText,
    this.helperText,
    this.prefixIcon = Icons.calendar_month_rounded,
    required this.firstDate,
    required this.lastDate,
    this.currentDate,
    this.initialDatePickerMode = DatePickerMode.day,
    this.selectableDayPredicate,
    this.locale,
    this.onChanged,
    super.validator,
    super.initialValue,
    super.enabled = true,
    super.autovalidateMode = AutovalidateMode.disabled,
  }) : super(
         builder: (field) {
           final state = field as _AppDateFieldState;
           return state.buildField();
         },
       );

  final String? labelText;
  final String? hintText;
  final String? helperText;
  final IconData prefixIcon;
  final DateTime firstDate;
  final DateTime lastDate;
  final DateTime? currentDate;
  final DatePickerMode initialDatePickerMode;
  final SelectableDayPredicate? selectableDayPredicate;
  final Locale? locale;
  final ValueChanged<DateTime?>? onChanged;

  @override
  FormFieldState<DateTime> createState() => _AppDateFieldState();
}

class _AppDateFieldState extends FormFieldState<DateTime> {
  @override
  AppDateField get widget => super.widget as AppDateField;

  @override
  void didUpdateWidget(covariant AppDateField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.initialValue != oldWidget.initialValue &&
        widget.initialValue != value) {
      setValue(widget.initialValue);
    }
  }

  Widget buildField() {
    final context = this.context;
    final theme = Theme.of(context);
    final selectedDate = value;
    final displayText = selectedDate == null
        ? (widget.hintText ?? '')
        : MaterialLocalizations.of(context).formatMediumDate(selectedDate);

    return InkWell(
      onTap: widget.enabled ? _pickDate : null,
      borderRadius: BorderRadius.circular(22),
      child: InputDecorator(
        isEmpty: selectedDate == null,
        decoration: InputDecoration(
          enabled: widget.enabled,
          labelText: widget.labelText,
          hintText: widget.hintText,
          helperText: widget.helperText,
          errorText: errorText,
          prefixIcon: Icon(widget.prefixIcon),
          suffixIcon: const Icon(Icons.edit_calendar_rounded),
        ),
        child: Text(
          displayText,
          style: selectedDate == null
              ? theme.textTheme.bodyLarge?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                )
              : theme.textTheme.bodyLarge,
        ),
      ),
    );
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final initialDate = _clampDate(
      value ?? widget.initialValue ?? widget.currentDate ?? now,
    );

    final pickedDate = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: widget.firstDate,
      lastDate: widget.lastDate,
      currentDate: widget.currentDate,
      initialDatePickerMode: widget.initialDatePickerMode,
      selectableDayPredicate: widget.selectableDayPredicate,
      locale: widget.locale,
    );

    if (pickedDate != value) {
      didChange(pickedDate);
      widget.onChanged?.call(pickedDate);
    }
  }

  DateTime _clampDate(DateTime value) {
    if (value.isBefore(widget.firstDate)) {
      return widget.firstDate;
    }
    if (value.isAfter(widget.lastDate)) {
      return widget.lastDate;
    }
    return value;
  }
}
