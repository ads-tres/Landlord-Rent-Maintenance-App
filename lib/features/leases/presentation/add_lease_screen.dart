import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_exception.dart';
import '../../../core/utils/app_dates.dart';
import '../../../core/utils/dates.dart';
import '../../../core/utils/money.dart';
import '../../../core/widgets/async_views.dart';
import '../../../core/widgets/date_picker.dart';
import '../../../core/widgets/form_sheet.dart';
import '../../../l10n/app_localizations.dart';
import '../../properties/data/properties_repository.dart';
import '../../tenants/data/tenants_repository.dart';
import '../../tenants/domain/tenant.dart';
import '../../tenants/presentation/add_tenant_screen.dart';
import '../data/leases_repository.dart';

/// Guided lease form with the fields Addis directive 7/2024 asks for.
class AddLeaseScreen extends ConsumerStatefulWidget {
  const AddLeaseScreen({
    super.key,
    required this.unitId,
    required this.unitLabel,
    this.propertyId,
    this.start,
  });

  final int unitId;
  final String unitLabel;
  final int? propertyId;

  /// First value of the start date; today when null.
  final DateTime? start;

  @override
  ConsumerState<AddLeaseScreen> createState() => _AddLeaseScreenState();
}

class _AddLeaseScreenState extends ConsumerState<AddLeaseScreen> {
  final _formKey = GlobalKey<FormState>();
  final _rent = TextEditingController();
  final _deposit = TextEditingController();
  final _condition = TextEditingController();

  int? _tenantId;
  late DateTime _start = widget.start ?? dateOnly(DateTime.now());
  DateTime? _end;
  late int _dueDay = _start.day > 30 ? 30 : _start.day;
  bool _dueDayEdited = false;
  DateTime? _registeredAt;

  /// Last month already paid (`YYYY-MM`), or [_nothingPaid], for a lease that began in an
  /// earlier month. Null until the landlord answers.
  String? _paidThrough;
  static const _nothingPaid = 'none';

  static String _month(DateTime d) =>
      '${d.year}-${d.month.toString().padLeft(2, '0')}';

  /// Months from the start of the lease up to this one, newest first.
  /// Empty when the lease begins this month or later.
  List<String> get _pastMonths {
    final now = DateTime.now();
    final count = (now.year - _start.year) * 12 + now.month - _start.month;
    if (count <= 0) return const [];
    return [
      for (var i = 0; i <= count; i++)
        _month(DateTime(now.year, now.month - i)),
    ];
  }

  bool _saving = false;
  Map<String, String> _errors = const {};
  String? _error;

  @override
  void dispose() {
    _rent.dispose();
    _deposit.dispose();
    _condition.dispose();
    super.dispose();
  }

  DateTime _minEnd(int years) => minimumLeaseEnd(_start, years);

  /// The end suggested: the shortest allowed term, or for a tenant who has stayed longer
  /// than that, the next term that is still running. Rent stops at the end date.
  DateTime _suggestedEnd(int years) {
    final today = dateOnly(DateTime.now());
    var term = years;
    while (minimumLeaseEnd(_start, term).isBefore(today)) {
      term += years;
    }
    return minimumLeaseEnd(_start, term);
  }

  Future<DateTime?> _pickDate(
    DateTime initial, {
    DateTime? first,
    DateTime? last,
  }) {
    return pickDate(
      context: context,
      initialDate: initial,
      firstDate: first ?? DateTime(2015),
      lastDate: last ?? DateTime(2100),
    );
  }

  Future<void> _addTenant() async {
    final tenant = await Navigator.of(
      context,
    ).push<Tenant>(MaterialPageRoute(builder: (_) => const AddTenantScreen()));
    if (tenant != null) {
      ref.invalidate(tenantsProvider);
      setState(() => _tenantId = tenant.id);
    }
  }

  Future<void> _save(int minYears) async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _saving = true;
      _errors = const {};
      _error = null;
    });
    try {
      final lease = await ref
          .read(leasesRepositoryProvider)
          .create(
            unitId: widget.unitId,
            tenantId: _tenantId!,
            startDate: _start,
            endDate: _end ?? _suggestedEnd(minYears),
            monthlyRent: parseBirr(_rent.text)!,
            deposit: parseBirr(_deposit.text) ?? 0,
            dueDay: _dueDay,
            conditionNotes: _condition.text.trim(),
            registeredAt: _registeredAt,
            paidThrough: _pastMonths.contains(_paidThrough)
                ? _paidThrough
                : null,
          );
      ref.invalidate(propertiesProvider);
      if (widget.propertyId != null) {
        ref.invalidate(propertyProvider(widget.propertyId!));
      }
      if (mounted) Navigator.of(context).pop(lease);
    } on ApiException catch (e) {
      if (!mounted) return;
      setState(() {
        _errors = e.fieldErrors;
        _error = e.fieldErrors.isEmpty ? friendlyError(context, e) : null;
      });
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final dates = ref.watch(appDatesProvider);
    final rules = ref.watch(rentRulesProvider).value;
    final minYears = rules?.minLeaseYears ?? 2;
    final minEnd = _minEnd(minYears);
    final end = _end ?? _suggestedEnd(minYears);
    final tenants = ref.watch(tenantsProvider);
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.leaseFor(widget.unitLabel))),
      body: SafeArea(
        child: Form(
          autovalidateMode: AutovalidateMode.onUserInteractionIfError,
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              tenants.when(
                loading: () => const LinearProgressIndicator(),
                error: (e, _) => ErrorView(
                  error: e,
                  onRetry: () => ref.invalidate(tenantsProvider),
                ),
                data: (items) => items.isEmpty
                    ? FormField<int>(
                        validator: (_) => l10n.noTenantsYet,
                        builder: (field) => Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Text(
                              l10n.noTenantsYet,
                              style: field.hasError
                                  ? TextStyle(color: scheme.error)
                                  : null,
                            ),
                            const SizedBox(height: 8),
                            FilledButton.tonalIcon(
                              key: const Key('firstTenantButton'),
                              onPressed: _addTenant,
                              icon: const Icon(Icons.person_add_alt),
                              label: Text(l10n.newTenant),
                            ),
                          ],
                        ),
                      )
                    : Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: DropdownButtonFormField<int>(
                              key: const Key('tenantDropdown'),
                              initialValue: items.any((t) => t.id == _tenantId)
                                  ? _tenantId
                                  : null,
                              isExpanded: true,
                              decoration: InputDecoration(
                                labelText: l10n.tenant,
                                hintText: l10n.selectTenant,
                                errorText: _errors['tenant_id'],
                              ),
                              items: [
                                for (final t in items)
                                  DropdownMenuItem(
                                    value: t.id,
                                    child: Text(
                                      t.fullName,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                              ],
                              onChanged: (v) => setState(() => _tenantId = v),
                              validator: (v) =>
                                  v == null ? l10n.required : null,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Padding(
                            padding: const EdgeInsets.only(top: 4),
                            child: IconButton.filledTonal(
                              tooltip: l10n.newTenant,
                              onPressed: _addTenant,
                              icon: const Icon(Icons.person_add_alt),
                            ),
                          ),
                        ],
                      ),
              ),
              fieldGap,
              _DateField(
                label: l10n.startDate,
                value: dates.date(_start),
                error: _errors['start_date'],
                onTap: () async {
                  final picked = await _pickDate(_start);
                  if (picked == null) return;
                  setState(() {
                    _start = picked;
                    // The months to choose from change with the start.
                    _paidThrough = null;
                    if (_end != null && _end!.isBefore(_minEnd(minYears))) {
                      _end = null;
                    }
                    if (!_dueDayEdited) {
                      _dueDay = picked.day > 30 ? 30 : picked.day;
                    }
                  });
                },
              ),
              fieldGap,
              _DateField(
                label: l10n.endDate,
                value: dates.date(end),
                helper: end.isBefore(dateOnly(DateTime.now()))
                    ? l10n.endDatePassed
                    : _end == null && end.isAfter(minEnd)
                    ? l10n.endDateExtended(minYears)
                    : l10n.endDateHelp(minYears),
                error:
                    _errors['end_date'] ??
                    (end.isBefore(minEnd)
                        ? l10n.endDateTooEarly(dates.date(minEnd))
                        : null),
                onTap: () async {
                  final picked = await _pickDate(end, first: minEnd);
                  if (picked != null) setState(() => _end = picked);
                },
              ),
              fieldGap,
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: TextFormField(
                      key: const Key('rentField'),
                      controller: _rent,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
                      ],
                      decoration: InputDecoration(
                        labelText: l10n.monthlyRent,
                        errorText: _errors['monthly_rent'],
                      ),
                      validator: (v) => (parseBirr(v ?? '') ?? 0) < 100
                          ? l10n.amountInvalid
                          : null,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextFormField(
                      controller: _deposit,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
                      ],
                      decoration: InputDecoration(
                        labelText: l10n.deposit,
                        errorText: _errors['deposit'],
                        errorMaxLines: 3,
                      ),
                      validator: (v) {
                        if (v == null || v.isEmpty) return null;
                        final deposit = parseBirr(v);
                        if (deposit == null) return l10n.amountInvalid;
                        final max = rules?.maxDeposit(
                          parseBirr(_rent.text) ?? 0,
                        );
                        return max != null && deposit > max
                            ? l10n.depositTooHigh(
                                formatBirr(max, locale: l10n.localeName),
                              )
                            : null;
                      },
                    ),
                  ),
                ],
              ),
              fieldGap,
              DropdownButtonFormField<int>(
                initialValue: _dueDay,
                decoration: InputDecoration(
                  labelText: l10n.dueDay,
                  helperText: dates.ethiopian
                      ? l10n.dueDayGregorian(
                          dates.date(nextDueDate(_dueDay, _start)),
                        )
                      : l10n.dueDayHelp,
                  helperMaxLines: 3,
                  errorText: _errors['due_day'],
                ),
                items: [
                  for (var d = 1; d <= 30; d++)
                    DropdownMenuItem(value: d, child: Text('$d')),
                ],
                onChanged: (v) => setState(() {
                  _dueDay = v ?? _dueDay;
                  _dueDayEdited = true;
                }),
              ),
              if (_pastMonths.isNotEmpty) ...[
                fieldGap,
                DropdownButtonFormField<String>(
                  key: const Key('paidThroughField'),
                  initialValue: _paidThrough,
                  isExpanded: true,
                  decoration: InputDecoration(
                    labelText: l10n.paidThrough,
                    helperText: l10n.paidThroughHelp,
                    helperMaxLines: 4,
                    errorText: _errors['paid_through'],
                  ),
                  items: [
                    for (final m in _pastMonths)
                      DropdownMenuItem(value: m, child: Text(dates.period(m))),
                    DropdownMenuItem(
                      value: _nothingPaid,
                      child: Text(l10n.paidThroughNone),
                    ),
                  ],
                  onChanged: (v) => setState(() => _paidThrough = v),
                  validator: (v) => v == null ? l10n.required : null,
                ),
              ],
              fieldGap,
              TextFormField(
                key: const Key('conditionField'),
                controller: _condition,
                minLines: 3,
                maxLines: 6,
                decoration: InputDecoration(
                  labelText: l10n.conditionNotes,
                  hintText: l10n.conditionNotesHint,
                  alignLabelWithHint: true,
                  errorText: _errors['condition_notes'],
                ),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? l10n.required : null,
              ),
              fieldGap,
              _DateField(
                label: l10n.registeredOn,
                value: _registeredAt == null
                    ? l10n.notRegistered
                    : dates.date(_registeredAt!),
                error: _errors['registered_at'],
                trailing: _registeredAt == null
                    ? null
                    : IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () => setState(() => _registeredAt = null),
                      ),
                onTap: () async {
                  final picked = await _pickDate(
                    _registeredAt ?? DateTime.now(),
                    last: DateTime.now(),
                  );
                  if (picked != null) setState(() => _registeredAt = picked);
                },
              ),
              if (_error != null) ...[
                const SizedBox(height: 12),
                Text(_error!, style: TextStyle(color: scheme.error)),
              ],
              const SizedBox(height: 20),
              FilledButton(
                key: const Key('saveLeaseButton'),
                onPressed: _saving || end.isBefore(minEnd)
                    ? null
                    : () => _save(minYears),
                child: _saving
                    ? const SizedBox.square(
                        dimension: 22,
                        child: CircularProgressIndicator(),
                      )
                    : Text(l10n.addLease),
              ),
              const SizedBox(height: 8),
              Text(
                l10n.disclaimer,
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DateField extends StatelessWidget {
  const _DateField({
    required this.label,
    required this.value,
    required this.onTap,
    this.helper,
    this.error,
    this.trailing,
  });

  final String label;
  final String value;
  final VoidCallback onTap;
  final String? helper;
  final String? error;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(4),
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: label,
          helperText: helper,
          helperMaxLines: 4,
          errorText: error,
          suffixIcon: trailing ?? const Icon(Icons.calendar_today_outlined),
        ),
        child: Text(value),
      ),
    );
  }
}
