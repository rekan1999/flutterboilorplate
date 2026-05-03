import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../app_bottom_sheet.dart';
import '../app_button.dart';
import '../app_text_field.dart';
import 'app_select_option.dart';

class AppMultiSelectField<T> extends FormField<Set<T>> {
  AppMultiSelectField({
    super.key,
    required this.options,
    this.labelText,
    this.hintText,
    this.helperText,
    this.sheetTitle,
    this.sheetSubtitle,
    this.searchHintText,
    this.emptyStateText = 'No results found.',
    this.applyLabel = 'Apply',
    this.clearLabel = 'Clear',
    this.prefixIcon,
    this.onChanged,
    Set<T>? initialValue,
    super.enabled = true,
    AutovalidateMode autovalidateMode = AutovalidateMode.disabled,
    super.validator,
  }) : super(
         initialValue: initialValue ?? <T>{},
         autovalidateMode: autovalidateMode,
         builder: (field) {
           final state = field as _AppMultiSelectFieldState<T>;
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
  final String applyLabel;
  final String clearLabel;
  final IconData? prefixIcon;
  final ValueChanged<Set<T>>? onChanged;

  @override
  FormFieldState<Set<T>> createState() => _AppMultiSelectFieldState<T>();
}

class _AppMultiSelectFieldState<T> extends FormFieldState<Set<T>> {
  @override
  AppMultiSelectField<T> get widget => super.widget as AppMultiSelectField<T>;

  @override
  void didUpdateWidget(covariant AppMultiSelectField<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!setEquals(widget.initialValue, oldWidget.initialValue) &&
        !setEquals(widget.initialValue, value)) {
      setValue(widget.initialValue ?? <T>{});
    }
  }

  Widget buildField() {
    final context = this.context;
    final theme = Theme.of(context);
    final selectedOptions = widget.options
        .where((option) => (value ?? <T>{}).contains(option.value))
        .toList(growable: false);
    final hasSelection = selectedOptions.isNotEmpty;
    final displayText = hasSelection
        ? selectedOptions.map((option) => option.label).join(', ')
        : (widget.hintText ?? '');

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
        child: Text(
          displayText,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: hasSelection
              ? theme.textTheme.bodyLarge
              : theme.textTheme.bodyLarge?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
        ),
      ),
    );
  }

  Future<void> _showSelector() async {
    final searchController = TextEditingController();
    final currentSelection = <T>{...(value ?? <T>{})};

    try {
      final selectedValues = await showAppBottomSheet<Set<T>>(
        context: context,
        title: widget.sheetTitle ?? widget.labelText ?? 'Choose options',
        subtitle: widget.sheetSubtitle,
        builder: (sheetContext) {
          return StatefulBuilder(
            builder: (context, setModalState) {
              final filteredOptions = widget.options
                  .where((option) => option.matches(searchController.text))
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
                              final isSelected = currentSelection.contains(
                                option.value,
                              );

                              return _MultiSelectOptionTile<T>(
                                option: option,
                                isSelected: isSelected,
                                onTap: option.enabled
                                    ? () {
                                        if (isSelected) {
                                          currentSelection.remove(option.value);
                                        } else {
                                          currentSelection.add(option.value);
                                        }
                                        setModalState(() {});
                                      }
                                    : null,
                              );
                            },
                          ),
                  ),
                  const SizedBox(height: 18),
                  Row(
                    children: [
                      Expanded(
                        child: AppButton.text(
                          onPressed: () {
                            currentSelection.clear();
                            setModalState(() {});
                          },
                          label: widget.clearLabel,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: AppButton.filled(
                          onPressed: () => Navigator.of(
                            sheetContext,
                          ).pop(Set<T>.from(currentSelection)),
                          label: widget.applyLabel,
                        ),
                      ),
                    ],
                  ),
                ],
              );
            },
          );
        },
      );

      if (selectedValues != null &&
          !setEquals(selectedValues, value ?? <T>{})) {
        didChange(selectedValues);
        widget.onChanged?.call(selectedValues);
      }
    } finally {
      searchController.dispose();
    }
  }
}

class _MultiSelectOptionTile<T> extends StatelessWidget {
  const _MultiSelectOptionTile({
    required this.option,
    required this.isSelected,
    required this.onTap,
  });

  final AppSelectOption<T> option;
  final bool isSelected;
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
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: isSelected
                ? colorScheme.primaryContainer.withAlpha(180)
                : colorScheme.surface.withAlpha(220),
          ),
          child: Row(
            children: [
              Checkbox(
                value: isSelected,
                onChanged: onTap == null ? null : (_) => onTap!(),
              ),
              if (option.leading != null) ...[
                const SizedBox(width: 8),
                option.leading!,
              ],
              const SizedBox(width: 12),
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
  }
}
