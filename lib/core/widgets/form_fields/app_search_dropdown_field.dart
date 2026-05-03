import 'package:flutter/material.dart';

import '../app_bottom_sheet.dart';
import '../app_text_field.dart';
import '../../theme/app_theme.dart';
import 'app_select_option.dart';

class AppSearchDropdownField<T> extends FormField<T> {
  AppSearchDropdownField({
    super.key,
    required this.options,
    this.labelText,
    this.hintText,
    this.helperText,
    this.sheetTitle,
    this.sheetSubtitle,
    this.searchHintText,
    this.emptyStateText = 'No results found.',
    this.prefixIcon,
    this.onChanged,
    super.validator,
    super.initialValue,
    super.enabled = true,
    super.autovalidateMode = AutovalidateMode.disabled,
  }) : super(
         builder: (field) {
           final state = field as _AppSearchDropdownFieldState<T>;
           return state.buildField();
         },
       );

  final List<AppSelectOption<T>> options;
  final String? labelText;
  final String? hintText;
  final String? helperText;
  final String? sheetTitle;
  final String? sheetSubtitle;
  final String? searchHintText;
  final String emptyStateText;
  final IconData? prefixIcon;
  final ValueChanged<T?>? onChanged;

  @override
  FormFieldState<T> createState() => _AppSearchDropdownFieldState<T>();
}

class _AppSearchDropdownFieldState<T> extends FormFieldState<T> {
  @override
  AppSearchDropdownField<T> get widget =>
      super.widget as AppSearchDropdownField<T>;

  @override
  void didUpdateWidget(covariant AppSearchDropdownField<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.initialValue != oldWidget.initialValue &&
        widget.initialValue != value) {
      setValue(widget.initialValue);
    }
  }

  Widget buildField() {
    final context = this.context;
    final theme = Theme.of(context);
    final selectedOption = _selectedOption;
    final hasSelection = selectedOption != null;

    return InkWell(
      onTap: widget.enabled ? _showSelector : null,
      borderRadius: BorderRadius.circular(22),
      child: InputDecorator(
        isEmpty: !hasSelection,
        decoration: InputDecoration(
          enabled: widget.enabled,
          labelText: widget.labelText,
          hintText: widget.hintText,
          helperText: widget.helperText,
          errorText: errorText,
          prefixIcon: widget.prefixIcon == null
              ? null
              : Icon(widget.prefixIcon),
          suffixIcon: const Icon(Icons.keyboard_arrow_down_rounded),
        ),
        child: Row(
          children: [
            if (selectedOption?.leading != null) ...[
              selectedOption!.leading!,
              const SizedBox(width: 12),
            ],
            Expanded(
              child: Text(
                selectedOption?.label ?? (widget.hintText ?? ''),
                style: hasSelection
                    ? theme.textTheme.bodyLarge
                    : theme.textTheme.bodyLarge?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
              ),
            ),
            if (selectedOption?.trailing != null) ...[
              const SizedBox(width: 12),
              selectedOption!.trailing!,
            ],
          ],
        ),
      ),
    );
  }

  AppSelectOption<T>? get _selectedOption {
    final currentValue = value;
    if (currentValue == null) {
      return null;
    }

    for (final option in widget.options) {
      if (option.value == currentValue) {
        return option;
      }
    }

    return null;
  }

  Future<void> _showSelector() async {
    final searchController = TextEditingController();

    try {
      final selectedValue = await showAppBottomSheet<T>(
        context: context,
        title: widget.sheetTitle ?? widget.labelText ?? 'Choose an option',
        subtitle: widget.sheetSubtitle,
        builder: (sheetContext) {
          return StatefulBuilder(
            builder: (context, setModalState) {
              final filteredOptions = widget.options
                  .where((option) {
                    return option.matches(searchController.text);
                  })
                  .toList(growable: false);

              return Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppTextField(
                    controller: searchController,
                    hintText: widget.searchHintText ?? 'Search',
                    prefixIcon: Icons.search_rounded,
                    onChanged: (_) => setModalState(() {}),
                  ),
                  const SizedBox(height: 18),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxHeight: 320),
                    child: filteredOptions.isEmpty
                        ? Center(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 24),
                              child: Text(widget.emptyStateText),
                            ),
                          )
                        : ListView.separated(
                            shrinkWrap: true,
                            itemCount: filteredOptions.length,
                            separatorBuilder: (_, _) =>
                                const SizedBox(height: 8),
                            itemBuilder: (context, index) {
                              final option = filteredOptions[index];
                              final isSelected = option.value == value;

                              return _SearchDropdownOptionTile<T>(
                                option: option,
                                isSelected: isSelected,
                                onTap: option.enabled
                                    ? () => Navigator.of(
                                        sheetContext,
                                      ).pop(option.value)
                                    : null,
                              );
                            },
                          ),
                  ),
                ],
              );
            },
          );
        },
      );

      if (selectedValue != value) {
        didChange(selectedValue);
        widget.onChanged?.call(selectedValue);
      }
    } finally {
      searchController.dispose();
    }
  }
}

class _SearchDropdownOptionTile<T> extends StatelessWidget {
  const _SearchDropdownOptionTile({
    required this.option,
    required this.isSelected,
    required this.onTap,
  });

  final AppSelectOption<T> option;
  final bool isSelected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Ink(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: isSelected
                ? colorScheme.primaryContainer.withAlpha(180)
                : colorScheme.surface.withAlpha(220),
          ),
          padding: const EdgeInsets.all(16),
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
              if (isSelected) ...[
                const SizedBox(width: 12),
                Icon(Icons.check_circle_rounded, color: colorScheme.primary),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
