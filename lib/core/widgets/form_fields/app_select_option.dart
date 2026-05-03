import 'package:flutter/material.dart';

@immutable
class AppSelectOption<T> {
  const AppSelectOption({
    required this.value,
    required this.label,
    this.leading,
    this.trailing,
    this.enabled = true,
    this.keywords = const <String>[],
  });

  final T value;
  final String label;
  final Widget? leading;
  final Widget? trailing;
  final bool enabled;
  final List<String> keywords;

  bool matches(String query) {
    final normalizedQuery = query.trim().toLowerCase();
    if (normalizedQuery.isEmpty) {
      return true;
    }

    if (label.toLowerCase().contains(normalizedQuery)) {
      return true;
    }

    return keywords.any(
      (keyword) => keyword.toLowerCase().contains(normalizedQuery),
    );
  }
}
