import 'package:flutter/material.dart';

import '../../../core/widgets/app_widgets.dart';

class FormFieldsLabPage extends StatefulWidget {
  const FormFieldsLabPage({super.key});

  @override
  State<FormFieldsLabPage> createState() => _FormFieldsLabPageState();
}

class _FormFieldsLabPageState extends State<FormFieldsLabPage> {
  final _formKey = GlobalKey<FormState>();

  int _formVersion = 0;
  String? _framework;
  String? _country;
  String _commandText = '';
  DateTime? _launchDate;
  TimeOfDay? _reminderTime;
  Set<String> _enabledModules = <String>{'analytics', 'offline'};
  Set<String> _permissions = <String>{'read'};
  String? _role = 'editor';

  static const List<AppSelectOption<String>> _frameworkOptions =
      <AppSelectOption<String>>[
        AppSelectOption<String>(
          value: 'flutter',
          label: 'Flutter',
          leading: Icon(Icons.phone_iphone_rounded),
          keywords: <String>['dart', 'mobile', 'web'],
        ),
        AppSelectOption<String>(
          value: 'react',
          label: 'React',
          leading: Icon(Icons.web_rounded),
          keywords: <String>['javascript', 'frontend'],
        ),
        AppSelectOption<String>(
          value: 'vue',
          label: 'Vue',
          leading: Icon(Icons.layers_rounded),
          keywords: <String>['spa', 'frontend'],
        ),
        AppSelectOption<String>(
          value: 'svelte',
          label: 'Svelte',
          leading: Icon(Icons.bolt_rounded),
          keywords: <String>['compiler', 'frontend'],
        ),
      ];

  static const List<AppSelectOption<String>> _countryOptions =
      <AppSelectOption<String>>[
        AppSelectOption<String>(
          value: 'eg',
          label: 'Egypt',
          leading: Icon(Icons.flag_circle_rounded),
          keywords: <String>['cairo', 'mena'],
        ),
        AppSelectOption<String>(
          value: 'ae',
          label: 'United Arab Emirates',
          leading: Icon(Icons.apartment_rounded),
          keywords: <String>['dubai', 'abu dhabi'],
        ),
        AppSelectOption<String>(
          value: 'sa',
          label: 'Saudi Arabia',
          leading: Icon(Icons.public_rounded),
          keywords: <String>['riyadh', 'ksa'],
        ),
        AppSelectOption<String>(
          value: 'jo',
          label: 'Jordan',
          leading: Icon(Icons.landscape_rounded),
          keywords: <String>['amman', 'levant'],
        ),
        AppSelectOption<String>(
          value: 'ma',
          label: 'Morocco',
          leading: Icon(Icons.map_rounded),
          keywords: <String>['rabat', 'casablanca'],
        ),
      ];

  static const List<AppSelectOption<String>> _commandOptions =
      <AppSelectOption<String>>[
        AppSelectOption<String>(
          value: 'dashboard',
          label: 'Open dashboard',
          leading: Icon(Icons.dashboard_customize_rounded),
          keywords: <String>['home', 'overview'],
        ),
        AppSelectOption<String>(
          value: 'billing',
          label: 'Billing settings',
          leading: Icon(Icons.credit_card_rounded),
          keywords: <String>['payments', 'invoices'],
        ),
        AppSelectOption<String>(
          value: 'support',
          label: 'Support inbox',
          leading: Icon(Icons.support_agent_rounded),
          keywords: <String>['tickets', 'helpdesk'],
        ),
        AppSelectOption<String>(
          value: 'team',
          label: 'Team workspace',
          leading: Icon(Icons.groups_rounded),
          keywords: <String>['members', 'collaboration'],
        ),
      ];

  static const List<AppSelectOption<String>> _moduleOptions =
      <AppSelectOption<String>>[
        AppSelectOption<String>(
          value: 'analytics',
          label: 'Analytics',
          leading: Icon(Icons.insights_rounded),
        ),
        AppSelectOption<String>(
          value: 'offline',
          label: 'Offline mode',
          leading: Icon(Icons.cloud_off_rounded),
        ),
        AppSelectOption<String>(
          value: 'push',
          label: 'Push notifications',
          leading: Icon(Icons.notifications_active_rounded),
        ),
        AppSelectOption<String>(
          value: 'automation',
          label: 'Automation rules',
          leading: Icon(Icons.auto_mode_rounded),
        ),
      ];

  static const List<AppSelectOption<String>> _permissionOptions =
      <AppSelectOption<String>>[
        AppSelectOption<String>(
          value: 'read',
          label: 'Read data',
          leading: Icon(Icons.visibility_rounded),
        ),
        AppSelectOption<String>(
          value: 'write',
          label: 'Write data',
          leading: Icon(Icons.edit_note_rounded),
        ),
        AppSelectOption<String>(
          value: 'export',
          label: 'Export reports',
          leading: Icon(Icons.ios_share_rounded),
        ),
        AppSelectOption<String>(
          value: 'billing',
          label: 'Manage billing',
          leading: Icon(Icons.account_balance_wallet_rounded),
        ),
      ];

  static const List<AppSelectOption<String>> _roleOptions =
      <AppSelectOption<String>>[
        AppSelectOption<String>(
          value: 'viewer',
          label: 'Viewer',
          leading: Icon(Icons.remove_red_eye_rounded),
        ),
        AppSelectOption<String>(
          value: 'editor',
          label: 'Editor',
          leading: Icon(Icons.edit_rounded),
        ),
        AppSelectOption<String>(
          value: 'admin',
          label: 'Administrator',
          leading: Icon(Icons.admin_panel_settings_rounded),
        ),
      ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Form Fields Lab')),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1120),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Reusable form field playground',
                      style: theme.textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Test dropdowns, searchable selectors, combo boxes, pickers, and grouped inputs on one dedicated screen.',
                      style: theme.textTheme.bodyLarge,
                    ),
                    const SizedBox(height: 24),
                    LayoutBuilder(
                      builder: (context, constraints) {
                        final isWide = constraints.maxWidth >= 920;
                        final sectionWidth = isWide
                            ? (constraints.maxWidth - 20) / 2
                            : constraints.maxWidth;

                        return Wrap(
                          spacing: 20,
                          runSpacing: 20,
                          children: [
                            SizedBox(
                              width: sectionWidth,
                              child: _SectionCard(
                                title: 'Select Inputs',
                                description:
                                    'Single select, searchable select, and freeform combo entry.',
                                child: Column(
                                  children: [
                                    AppDropdownField<String>(
                                      key: ValueKey('framework-$_formVersion'),
                                      options: _frameworkOptions,
                                      value: _framework,
                                      labelText: 'Framework',
                                      hintText: 'Select a framework',
                                      helperText: 'Classic dropdown field',
                                      prefixIcon: Icons.widgets_rounded,
                                      validator: (value) => value == null
                                          ? 'Please choose a framework.'
                                          : null,
                                      onChanged: (value) =>
                                          setState(() => _framework = value),
                                    ),
                                    const SizedBox(height: 16),
                                    AppSearchDropdownField<String>(
                                      key: ValueKey('country-$_formVersion'),
                                      options: _countryOptions,
                                      initialValue: _country,
                                      labelText: 'Country',
                                      hintText: 'Search and select a country',
                                      helperText:
                                          'Uses the shared bottom sheet with search.',
                                      prefixIcon: Icons.travel_explore_rounded,
                                      validator: (value) => value == null
                                          ? 'Please select a country.'
                                          : null,
                                      onChanged: (value) =>
                                          setState(() => _country = value),
                                    ),
                                    const SizedBox(height: 16),
                                    AppComboBoxField<String>(
                                      key: ValueKey('combo-$_formVersion'),
                                      options: _commandOptions,
                                      initialText: _commandText,
                                      labelText: 'Command palette',
                                      hintText: 'Type or choose a command',
                                      helperText:
                                          'Supports free text with suggested options.',
                                      prefixIcon: Icons.terminal_rounded,
                                      onChanged: (value) =>
                                          setState(() => _commandText = value),
                                      onSelected: (option) => setState(
                                        () => _commandText = option.label,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            SizedBox(
                              width: sectionWidth,
                              child: _SectionCard(
                                title: 'Date & Time',
                                description:
                                    'Picker-based fields for structured scheduling input.',
                                child: Column(
                                  children: [
                                    AppDateField(
                                      key: ValueKey('date-$_formVersion'),
                                      initialValue: _launchDate,
                                      labelText: 'Launch date',
                                      hintText: 'Pick a release date',
                                      helperText:
                                          'Backed by the system date picker.',
                                      firstDate: DateTime(2020),
                                      lastDate: DateTime(2035),
                                      onChanged: (value) =>
                                          setState(() => _launchDate = value),
                                      validator: (value) => value == null
                                          ? 'Please choose a date.'
                                          : null,
                                    ),
                                    const SizedBox(height: 16),
                                    AppTimeField(
                                      key: ValueKey('time-$_formVersion'),
                                      initialValue: _reminderTime,
                                      labelText: 'Reminder time',
                                      hintText: 'Pick a reminder time',
                                      helperText:
                                          'Backed by the system time picker.',
                                      onChanged: (value) =>
                                          setState(() => _reminderTime = value),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            SizedBox(
                              width: sectionWidth,
                              child: _SectionCard(
                                title: 'Grouped Choices',
                                description:
                                    'Multiple selection flows using searchable and inline controls.',
                                child: Column(
                                  children: [
                                    AppMultiSelectField<String>(
                                      key: ValueKey('modules-$_formVersion'),
                                      options: _moduleOptions,
                                      initialValue: _enabledModules,
                                      labelText: 'Enabled modules',
                                      hintText: 'Select one or more modules',
                                      helperText:
                                          'Search, toggle, then apply the selection.',
                                      prefixIcon: Icons.grid_view_rounded,
                                      onChanged: (value) => setState(
                                        () => _enabledModules = value,
                                      ),
                                      validator: (value) =>
                                          value == null || value.isEmpty
                                          ? 'Pick at least one module.'
                                          : null,
                                    ),
                                    const SizedBox(height: 16),
                                    AppCheckboxGroupField<String>(
                                      key: ValueKey(
                                        'permissions-$_formVersion',
                                      ),
                                      options: _permissionOptions,
                                      initialValue: _permissions,
                                      labelText: 'Workspace permissions',
                                      helperText:
                                          'Inline checkbox group for additive choices.',
                                      onChanged: (value) =>
                                          setState(() => _permissions = value),
                                    ),
                                    const SizedBox(height: 16),
                                    AppRadioGroupField<String>(
                                      key: ValueKey('role-$_formVersion'),
                                      options: _roleOptions,
                                      initialValue: _role,
                                      labelText: 'Primary role',
                                      helperText:
                                          'Single required role selection.',
                                      onChanged: (value) =>
                                          setState(() => _role = value),
                                      validator: (value) => value == null
                                          ? 'Select a primary role.'
                                          : null,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            SizedBox(
                              width: sectionWidth,
                              child: _SectionCard(
                                title: 'Live Summary',
                                description:
                                    'Check how the current field state looks and reset everything quickly.',
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    _SummaryRow(
                                      label: 'Framework',
                                      value: _singleLabel(
                                        _framework,
                                        _frameworkOptions,
                                      ),
                                    ),
                                    _SummaryRow(
                                      label: 'Country',
                                      value: _singleLabel(
                                        _country,
                                        _countryOptions,
                                      ),
                                    ),
                                    _SummaryRow(
                                      label: 'Command',
                                      value: _commandText.isEmpty
                                          ? 'Nothing typed yet'
                                          : _commandText,
                                    ),
                                    _SummaryRow(
                                      label: 'Launch date',
                                      value: _launchDate == null
                                          ? 'No date chosen'
                                          : MaterialLocalizations.of(
                                              context,
                                            ).formatMediumDate(_launchDate!),
                                    ),
                                    _SummaryRow(
                                      label: 'Reminder time',
                                      value: _reminderTime == null
                                          ? 'No time chosen'
                                          : MaterialLocalizations.of(
                                              context,
                                            ).formatTimeOfDay(
                                              _reminderTime!,
                                              alwaysUse24HourFormat:
                                                  MediaQuery.alwaysUse24HourFormatOf(
                                                    context,
                                                  ),
                                            ),
                                    ),
                                    _SummaryRow(
                                      label: 'Modules',
                                      value: _labelsFor(
                                        _enabledModules,
                                        _moduleOptions,
                                      ),
                                    ),
                                    _SummaryRow(
                                      label: 'Permissions',
                                      value: _labelsFor(
                                        _permissions,
                                        _permissionOptions,
                                      ),
                                    ),
                                    _SummaryRow(
                                      label: 'Role',
                                      value: _singleLabel(_role, _roleOptions),
                                    ),
                                    const SizedBox(height: 20),
                                    Row(
                                      children: [
                                        Expanded(
                                          child: AppButton.outlined(
                                            onPressed: _resetForm,
                                            icon: Icons.restart_alt_rounded,
                                            label: 'Reset sample',
                                          ),
                                        ),
                                        const SizedBox(width: 12),
                                        Expanded(
                                          child: AppButton.filled(
                                            onPressed: _validateForm,
                                            icon: Icons.task_alt_rounded,
                                            label: 'Validate form',
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _resetForm() {
    setState(() {
      _formVersion += 1;
      _framework = null;
      _country = null;
      _commandText = '';
      _launchDate = null;
      _reminderTime = null;
      _enabledModules = <String>{'analytics', 'offline'};
      _permissions = <String>{'read'};
      _role = 'editor';
    });
  }

  void _validateForm() {
    final isValid = _formKey.currentState?.validate() ?? false;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          isValid
              ? 'Form looks good. All required fields are valid.'
              : 'Some required fields still need input.',
        ),
      ),
    );
  }

  String _singleLabel(String? value, List<AppSelectOption<String>> options) {
    if (value == null) {
      return 'Not selected';
    }

    for (final option in options) {
      if (option.value == value) {
        return option.label;
      }
    }

    return value;
  }

  String _labelsFor(Set<String> values, List<AppSelectOption<String>> options) {
    if (values.isEmpty) {
      return 'Nothing selected';
    }

    final labels = options
        .where((option) => values.contains(option.value))
        .map((option) => option.label)
        .toList(growable: false);

    return labels.join(', ');
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({
    required this.title,
    required this.description,
    required this.child,
  });

  final String title;
  final String description;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          Text(description, style: theme.textTheme.bodyMedium),
          const SizedBox(height: 20),
          child,
        ],
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(label, style: theme.textTheme.labelLarge),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              value,
              style: theme.textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
