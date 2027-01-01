import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/api/api_exception.dart';
import '../../../core/locale_controller.dart';
import '../../../core/theme.dart';
import '../../../core/utils/app_dates.dart';
import '../../../core/utils/dates.dart';
import '../../../core/utils/money.dart';
import '../../../core/utils/phone_number.dart';
import '../../../core/widgets/async_views.dart';
import '../../../core/widgets/confirm_dialog.dart';
import '../../../core/widgets/scene_header.dart';
import '../../../core/widgets/scenes.dart';
import '../../../core/widgets/surfaces.dart';
import '../../../core/widgets/date_picker.dart';
import '../../../core/widgets/form_sheet.dart';
import '../../../l10n/app_localizations.dart';
import '../../listings/data/listings_repository.dart';
import '../../move_out/data/move_out_repository.dart';
import '../../online_rent/data/online_rent_repository.dart';
import '../../payments/application/pending_payments.dart';
import '../../payments/data/payments_repository.dart';
import '../../payments/presentation/pending_payment_tile.dart';
import '../../payments/presentation/payment_labels.dart';
import '../../properties/data/properties_repository.dart';
import '../../repairs/data/repairs_repository.dart';
import '../../rent/presentation/rent_screen.dart';
import '../data/leases_repository.dart';
import '../domain/lease.dart';
import '../domain/rent_rules.dart';
import 'charge_labels.dart';
import 'lease_agreement_card.dart';
import 'rent_change_tile.dart';
import 'renew_lease.dart';
import 'status_chips.dart';
import '../../auth/application/auth_controller.dart';

class LeaseDetailScreen extends ConsumerWidget {
  const LeaseDetailScreen({super.key, required this.leaseId});

  final int leaseId;

  void _refreshAll(WidgetRef ref, Lease lease) {
    ref.invalidate(leaseProvider(leaseId));
    ref.invalidate(leaseChargesProvider(leaseId));
    ref.invalidate(leasePaymentsProvider(leaseId));
    ref.invalidate(monthChargesProvider);
    ref.invalidate(currentMonthChargesProvider);
    ref.invalidate(dashboardProvider);
    ref.invalidate(propertiesProvider);
    if (lease.propertyId != null) {
      ref.invalidate(propertyProvider(lease.propertyId!));
    }
  }

  Future<void> _removeDraft(
    BuildContext context,
    WidgetRef ref,
    Lease lease,
  ) async {
    final l10n = AppLocalizations.of(context);
    if (!await confirmDialog(
      context,
      message: l10n.removeDraftConfirm,
      action: l10n.removeDraft,
    )) {
      return;
    }
    if (!context.mounted) return;
    final messenger = ScaffoldMessenger.of(context);
    try {
      await ref.read(leasesRepositoryProvider).deleteDraft(leaseId);
      ref.invalidate(propertiesProvider);
      ref.invalidate(applicationsProvider);
      if (lease.propertyId != null) {
        ref.invalidate(propertyProvider(lease.propertyId!));
      }
      if (context.mounted) {
        context.canPop() ? context.pop() : context.go('/properties');
      }
    } on ApiException catch (e) {
      if (context.mounted) {
        messenger.showSnackBar(
          SnackBar(content: Text(friendlyError(context, e))),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final locale = ref.watch(localeControllerProvider).languageCode;
    final caretaker = ref.watch(isCaretakerProvider);
    final lease = ref.watch(leaseProvider(leaseId));

    final l = lease.value;
    final owed = l?.balance?.outstanding ?? 0;

    return Scaffold(
      extendBodyBehindAppBar: true,
      bottomNavigationBar: l != null && l.isActive
          ? ActionBar(
              title: formatBirr(
                owed > 0 ? owed : l.monthlyRent,
                locale: locale,
              ),
              subtitle: owed > 0 ? l10n.stillOwing : l10n.rentShort,
              owing: owed > 0,
              action: FilledButton(
                key: const Key('logPaymentFab'),
                style: FilledButton.styleFrom(minimumSize: const Size(64, 52)),
                onPressed: () => context.push('/payments/new?leaseId=$leaseId'),
                child: Text(l10n.logPayment),
              ),
            )
          : null,
      appBar: sceneAppBar(
        actions: [
          if (l?.tenantPhone != null)
            CircleAction(
              key: const Key('callTenant'),
              tooltip: l10n.callTenant,
              icon: Icons.call_outlined,
              onPressed: () =>
                  launchUrl(Uri(scheme: 'tel', path: l!.tenantPhone)),
            ),
          CircleAction(
            key: const Key('openStatement'),
            tooltip: l10n.statement,
            icon: Icons.receipt_long_outlined,
            onPressed: () => context.push('/leases/$leaseId/statement'),
          ),
          if (lease.value?.isActive ?? false)
            PopupMenuButton<String>(
              style: CircleAction.circleStyle(),
              onSelected: (action) async {
                final l = lease.requireValue;
                if (action == 'moveout') {
                  await _startMoveOut(context, ref, l);
                  return;
                }
                if (await _changeRent(context, ref, l)) _refreshAll(ref, l);
              },
              // Moving out is the only way to end a lease: it settles the deposit and
              // prepaid rent, which can't be done once the lease has ended.
              itemBuilder: (_) => [
                PopupMenuItem(
                  key: const Key('moveOutMenuItem'),
                  value: 'moveout',
                  child: Text(l10n.moveOut),
                ),
                if (!caretaker)
                  PopupMenuItem(value: 'rent', child: Text(l10n.changeRent)),
              ],
            ),
        ],
      ),
      body: lease.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => ErrorView(
          error: e,
          onRetry: () => ref.invalidate(leaseProvider(leaseId)),
        ),
        data: (l) => RefreshIndicator(
          onRefresh: () async => _refreshAll(ref, l),
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              SceneHeader(
                scene: Scene.building,
                badge: InitialsAvatar(l.tenantName ?? '', size: 68),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppTheme.edgeSpace,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: 12),
                    _Header(lease: l, locale: locale),
                    const SizedBox(height: 12),
                    if (l.status == LeaseStatus.draft) ...[
                      Card(
                        color: Theme.of(context).colorScheme.tertiaryContainer,
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Text(l10n.leaseDraftBanner),
                              const SizedBox(height: 8),
                              if (!caretaker) ...[
                                FilledButton(
                                  key: const Key('activateLeaseButton'),
                                  onPressed: () async {
                                    if (await _activate(context, ref, l)) {
                                      _refreshAll(ref, l);
                                    }
                                  },
                                  child: Text(l10n.activateLease),
                                ),
                                TextButton(
                                  key: const Key('removeDraftButton'),
                                  onPressed: () =>
                                      _removeDraft(context, ref, l),
                                  child: Text(l10n.removeDraft),
                                ),
                              ],
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 2),
                    ],
                    if (l.moveOutId != null) ...[
                      Card(
                        color: l.moveOutSettled
                            ? null
                            : Theme.of(context).colorScheme.tertiaryContainer,
                        child: ListTile(
                          key: const Key('moveOutCard'),
                          leading: Icon(
                            l.moveOutSettled
                                ? Icons.receipt_long_outlined
                                : Icons.moving_outlined,
                          ),
                          title: Text(
                            l.moveOutSettled
                                ? l10n.depositStatement
                                : l10n.moveOutInProgress,
                          ),
                          trailing: const Icon(Icons.chevron_right),
                          onTap: () async {
                            await context.push('/move-outs/${l.moveOutId}');
                            _refreshAll(ref, l);
                          },
                        ),
                      ),
                      const SizedBox(height: 2),
                    ],
                    if (l.isActive &&
                        !caretaker &&
                        l.moveOutId == null &&
                        l.daysUntilEnd != null &&
                        l.daysUntilEnd! <= 180) ...[
                      RenewLeaseCard(
                        lease: l,
                        onRenewed: () => _refreshAll(ref, l),
                      ),
                      const SizedBox(height: 2),
                    ],
                    if (!caretaker &&
                        l.status != LeaseStatus.ended &&
                        l.missingFields.isNotEmpty) ...[
                      const SizedBox(height: 2),
                      _DirectiveWarning(missing: l.missingFields),
                    ],
                    // Money first: it is what landlords open this page for.
                    if (l.balance != null) ...[
                      const SizedBox(height: 2),
                      _BalanceRow(balance: l.balance!, locale: locale),
                    ],
                    const SizedBox(height: 16),
                    Text(
                      l10n.charges,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 4),
                    _LeaseCharges(leaseId: leaseId, locale: locale),
                    const SizedBox(height: 16),
                    Text(
                      l10n.payments,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    _LeasePayments(
                      leaseId: leaseId,
                      locale: locale,
                      onChanged: () => _refreshAll(ref, l),
                    ),
                    const SizedBox(height: 20),
                    _Terms(lease: l),
                    if (l.rentChanges.isNotEmpty) ...[
                      const SizedBox(height: 16),
                      Text(
                        l10n.rentHistory,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      for (final c in l.rentChanges)
                        RentChangeTile(
                          lease: l,
                          change: c,
                          onChanged: () => _refreshAll(ref, l),
                        ),
                    ],
                    const SizedBox(height: 16),
                    if (!caretaker) ...[
                      LeaseAgreementCard(
                        lease: l,
                        onChanged: () => _refreshAll(ref, l),
                      ),
                    ],
                    if (l.portalUrl != null) ...[
                      const SizedBox(height: 2),
                      _PortalLinkCard(
                        lease: l,
                        onReset: () => _refreshAll(ref, l),
                      ),
                    ],
                    if (l.payUrl != null) ...[
                      const SizedBox(height: 2),
                      _PayLinkCard(lease: l),
                    ],
                    if (l.repairUrl != null) ...[
                      const SizedBox(height: 2),
                      _RepairLinkCard(
                        lease: l,
                        onReset: () => _refreshAll(ref, l),
                      ),
                    ],
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<bool> _activate(BuildContext context, WidgetRef ref, Lease lease) {
    final l10n = AppLocalizations.of(context);
    final notes = TextEditingController();
    final deposit = TextEditingController();
    var start = lease.startDate;
    var end = lease.endDate;

    return showFormSheet(
      context,
      FormSheet(
        title: l10n.activateLease,
        onSave: () => ref
            .read(listingsRepositoryProvider)
            .activateLease(
              lease.id,
              conditionNotes: notes.text.trim(),
              startDate: start,
              endDate: end,
              deposit: parseBirr(deposit.text),
            ),
        fieldsBuilder: (context, errors) => [
          TextFormField(
            key: const Key('activateConditionField'),
            controller: notes,
            minLines: 3,
            maxLines: 5,
            decoration: InputDecoration(
              labelText: l10n.conditionNotes,
              hintText: l10n.conditionNotesHint,
              errorText: errors['condition_notes'],
            ),
            validator: (v) =>
                (v == null || v.trim().isEmpty) ? l10n.required : null,
          ),
          fieldGap,
          StatefulBuilder(
            builder: (context, setState) {
              final dates = ref.read(appDatesProvider);
              return Column(
                children: [
                  InkWell(
                    onTap: () async {
                      final picked = await pickDate(
                        context: context,
                        initialDate: start,
                        firstDate: DateTime(2020),
                        lastDate: DateTime(2100),
                      );
                      if (picked != null) {
                        setState(() {
                          start = picked;
                          end = minimumLeaseEnd(picked, 2);
                        });
                      }
                    },
                    child: InputDecorator(
                      decoration: InputDecoration(labelText: l10n.startDate),
                      child: Text(dates.date(start)),
                    ),
                  ),
                  fieldGap,
                  InputDecorator(
                    decoration: InputDecoration(
                      labelText: l10n.endDate,
                      errorText: errors['end_date'],
                    ),
                    child: Text(dates.date(end)),
                  ),
                ],
              );
            },
          ),
          fieldGap,
          TextFormField(
            controller: deposit,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(
              labelText: l10n.deposit,
              errorText: errors['deposit'],
            ),
          ),
        ],
      ),
    );
  }

  Future<bool> _changeRent(
    BuildContext context,
    WidgetRef ref,
    Lease lease,
  ) async {
    final rules = await ref.read(rentRulesProvider.future);
    if (!context.mounted) return false;
    return showFormSheet(context, _rentChangeSheet(context, ref, lease, rules));
  }

  FormSheet _rentChangeSheet(
    BuildContext context,
    WidgetRef ref,
    Lease lease,
    RentRules rules,
  ) {
    final l10n = AppLocalizations.of(context);
    final locale = ref.read(localeControllerProvider).languageCode;
    final dates = ref.read(appDatesProvider);
    final amount = TextEditingController(
      text: santimToInput(lease.monthlyRent),
    );
    final today = dateOnly(DateTime.now());
    final earliest = rules.earliestIncreaseDate(today);
    // Most changes are increases, so start at the first date that needs no agreement.
    var effective = earliest.isAfter(lease.endDate) ? lease.endDate : earliest;
    if (effective.isBefore(lease.startDate)) effective = lease.startDate;
    var agreed = false;
    var notify = true;

    return FormSheet(
      title: l10n.changeRent,
      onSave: () => ref
          .read(leasesRepositoryProvider)
          .changeRent(
            lease.id,
            newRent: parseBirr(amount.text)!,
            effectiveDate: effective,
            tenantAgreed: agreed,
            notifyTenant: notify && effective.isAfter(today),
          ),
      fieldsBuilder: (context, errors) => [
        Text(l10n.currentRent(formatBirr(lease.monthlyRent, locale: locale))),
        fieldGap,
        StatefulBuilder(
          builder: (context, setState) {
            final newRent = parseBirr(amount.text);
            final over =
                newRent != null && rules.exceedsCap(lease.monthlyRent, newRent);
            final increase = newRent != null && newRent > lease.monthlyRent;
            final shortNotice = increase && effective.isBefore(earliest);
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextFormField(
                  key: const Key('newRentField'),
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  controller: amount,
                  autofocus: true,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
                  ],
                  onChanged: (_) => setState(() {}),
                  decoration: InputDecoration(
                    labelText: l10n.newRent,
                    errorText:
                        errors['new_rent'] ??
                        (over
                            ? l10n.aboveCap(
                                rules.capLabel,
                                formatBirr(
                                  rules.maxAllowedRent(lease.monthlyRent),
                                  locale: locale,
                                ),
                              )
                            : null),
                    helperText: increase && !over
                        ? l10n.withinCap(
                            RentRules.increasePercent(
                              lease.monthlyRent,
                              newRent,
                            ).toString(),
                            rules.capLabel,
                          )
                        : null,
                  ),
                  validator: (v) {
                    final value = parseBirr(v ?? '');
                    if (value == null || value < 100) return l10n.amountInvalid;
                    if (rules.exceedsCap(lease.monthlyRent, value)) {
                      return l10n.aboveCap(
                        rules.capLabel,
                        formatBirr(
                          rules.maxAllowedRent(lease.monthlyRent),
                          locale: locale,
                        ),
                      );
                    }
                    return null;
                  },
                ),
                fieldGap,
                InkWell(
                  onTap: () async {
                    final picked = await pickDate(
                      context: context,
                      initialDate: effective,
                      firstDate: lease.startDate,
                      lastDate: lease.endDate,
                    );
                    if (picked != null) setState(() => effective = picked);
                  },
                  child: InputDecorator(
                    decoration: InputDecoration(
                      labelText: l10n.effectiveDate,
                      errorText: errors['effective_date'],
                      suffixIcon: const Icon(Icons.calendar_today_outlined),
                    ),
                    child: Text(dates.date(effective)),
                  ),
                ),
                if (increase)
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(
                      l10n.rentNoticeHint(
                        rules.noticeDays,
                        dates.date(earliest),
                      ),
                      key: const Key('rentNoticeHint'),
                      style: TextStyle(
                        color: shortNotice && !agreed
                            ? Theme.of(context).colorScheme.error
                            : null,
                      ),
                    ),
                  ),
                if (shortNotice)
                  SwitchListTile(
                    key: const Key('tenantAgreedSwitch'),
                    contentPadding: EdgeInsets.zero,
                    value: agreed,
                    onChanged: (v) => setState(() => agreed = v),
                    title: Text(l10n.tenantAgreedInWriting),
                    subtitle: Text(l10n.tenantAgreedHelp),
                  ),
                if (effective.isAfter(today))
                  SwitchListTile(
                    key: const Key('notifyTenantSwitch'),
                    contentPadding: EdgeInsets.zero,
                    value: notify,
                    onChanged: (v) => setState(() => notify = v),
                    title: Text(l10n.textTenantAboutRent),
                    subtitle: Text(l10n.textTenantAboutRentHelp),
                  ),
              ],
            );
          },
        ),
      ],
    );
  }

  Future<void> _startMoveOut(
    BuildContext context,
    WidgetRef ref,
    Lease lease,
  ) async {
    final l10n = AppLocalizations.of(context);
    if (lease.moveOutId != null) {
      await context.push('/move-outs/${lease.moveOutId}');
      _refreshAll(ref, lease);
      return;
    }
    final today = dateOnly(DateTime.now());
    final initial = today.isBefore(lease.startDate)
        ? lease.startDate
        : (today.isAfter(lease.endDate) ? lease.endDate : today);
    final movedOutOn = await pickDate(
      context: context,
      helpText: l10n.movedOutOn,
      initialDate: initial,
      firstDate: lease.startDate,
      lastDate: lastMoveOutDate(lease),
    );
    if (movedOutOn == null || !context.mounted) return;

    try {
      final m = await ref
          .read(moveOutRepositoryProvider)
          .start(lease.id, movedOutOn: movedOutOn);
      if (!context.mounted) return;
      await context.push('/move-outs/${m.id}');
      _refreshAll(ref, lease);
    } on ApiException catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(friendlyError(context, e))));
      }
    }
  }
}

class _Header extends ConsumerWidget {
  const _Header({required this.lease, required this.locale});

  final Lease lease;
  final String locale;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dates = ref.watch(appDatesProvider);
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final statusText = switch (lease.status) {
      LeaseStatus.active =>
        lease.daysUntilEnd != null && lease.daysUntilEnd! <= 60
            ? leaseEndText(l10n, lease.daysUntilEnd!)
            : l10n.leaseActive,
      LeaseStatus.ended =>
        lease.terminatedOn != null
            ? l10n.endedOn(dates.date(lease.terminatedOn!))
            : l10n.leaseEnded,
      LeaseStatus.draft => l10n.leaseDraft,
    };

    final days = lease.daysUntilEnd;

    Widget stat(String value, String label) => Expanded(
      child: Column(
        children: [
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              value,
              style: theme.textTheme.titleSmall?.copyWith(
                fontSize: 18,
                height: 1.3,
              ),
            ),
          ),
          Text(
            label,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodySmall?.copyWith(color: AppTheme.slate),
          ),
        ],
      ),
    );
    const divider = SizedBox(
      height: 40,
      child: VerticalDivider(width: 17, color: AppTheme.line),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(lease.tenantName ?? '', style: theme.textTheme.headlineMedium),
        Text(
          [lease.unitLabel, lease.propertyName].whereType<String>().join(', '),
          style: theme.textTheme.bodyMedium?.copyWith(color: AppTheme.slate),
        ),
        if (lease.tenantPhone != null)
          Text(
            formatEthiopianPhone(lease.tenantPhone!),
            style: theme.textTheme.bodyMedium?.copyWith(color: AppTheme.slate),
          ),
        const SizedBox(height: 10),
        Align(
          alignment: Alignment.centerLeft,
          child: StatusPill(
            statusText,
            tone: switch (lease.status) {
              LeaseStatus.active when (days ?? 999) <= 60 => Tone.notice,
              LeaseStatus.active => Tone.good,
              LeaseStatus.ended => Tone.neutral,
              LeaseStatus.draft => Tone.notice,
            },
          ),
        ),
        const SizedBox(height: 18),
        Row(
          children: [
            stat(formatBirr(lease.monthlyRent, locale: locale), l10n.rentShort),
            divider,
            stat(formatBirr(lease.deposit, locale: locale), l10n.depositShort),
            if (lease.isActive && days != null && days >= 0) ...[
              divider,
              stat('$days', l10n.daysLeft),
            ],
          ],
        ),
      ],
    );
  }
}

/// How far the lease has run, and its dates and terms.
class _Terms extends ConsumerWidget {
  const _Terms({required this.lease});

  final Lease lease;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dates = ref.watch(appDatesProvider);
    final l10n = AppLocalizations.of(context);
    final text = Theme.of(context).textTheme;
    final muted = text.bodySmall?.copyWith(color: AppTheme.slate);

    Widget row(String label, String value) => Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Text(label, style: const TextStyle(color: AppTheme.slate)),
          ),
          const SizedBox(width: 12),
          Expanded(
            flex: 3,
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );

    final length = lease.endDate.difference(lease.startDate).inDays;
    final gone = DateTime.now().difference(lease.startDate).inDays;
    const parts = 12;
    final done = length <= 0
        ? 0
        : (parts * gone / length).round().clamp(0, parts);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l10n.leaseTitle, style: text.titleMedium),
        const SizedBox(height: 12),
        if (lease.isActive) ...[
          ExcludeSemantics(
            child: Row(
              children: [
                for (var i = 0; i < parts; i++) ...[
                  if (i > 0) const SizedBox(width: 4),
                  Expanded(
                    child: Container(
                      height: 8,
                      decoration: BoxDecoration(
                        color: i < done ? AppTheme.ink : AppTheme.line,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 8),
        ],
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          spacing: 12,
          children: [
            Text(
              dates.date(lease.startDate),
              semanticsLabel:
                  '${l10n.startDate} ${dates.date(lease.startDate)}',
              style: muted,
            ),
            Text(
              dates.date(lease.endDate),
              semanticsLabel: '${l10n.endDate} ${dates.date(lease.endDate)}',
              style: muted,
            ),
          ],
        ),
        const SizedBox(height: 4),
        RowsCard(
          children: [
            row(
              l10n.dueDay,
              // The day is of the Gregorian month, so say which Ethiopian date that is.
              dates.ethiopian && lease.status != LeaseStatus.ended
                  ? l10n.dueDayValue(
                      lease.dueDay,
                      dates.date(nextDueDate(lease.dueDay, DateTime.now())),
                    )
                  : '${lease.dueDay}',
            ),
            row(
              l10n.registeredOn,
              lease.registeredAt == null
                  ? l10n.notRegistered
                  : dates.date(lease.registeredAt!),
            ),
            if ((lease.conditionNotes ?? '').isNotEmpty)
              row(l10n.conditionNotes, lease.conditionNotes!),
          ],
        ),
      ],
    );
  }
}

class _DirectiveWarning extends StatelessWidget {
  const _DirectiveWarning({required this.missing});

  final List<String> missing;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final labels = missing.map(
      (m) => switch (m) {
        'landlord_name' => l10n.missingLandlordName,
        'tenant_address' => l10n.missingTenantAddress,
        'condition_notes' => l10n.missingConditionNotes,
        _ => m,
      },
    );
    return Card(
      color: scheme.tertiaryContainer,
      child: ListTile(
        leading: Icon(Icons.info_outline, color: scheme.onTertiaryContainer),
        title: Text(
          l10n.missingLeaseFields(labels.join(', ')),
          style: TextStyle(color: scheme.onTertiaryContainer),
        ),
      ),
    );
  }
}

class _BalanceRow extends StatelessWidget {
  const _BalanceRow({required this.balance, required this.locale});

  final LeaseBalance balance;
  final String locale;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    Widget tile(String label, int amount, {Color? color}) => Expanded(
      child: Column(
        children: [
          FittedBox(
            child: Text(
              formatBirr(amount, locale: locale),
              style: Theme.of(context).textTheme.titleMedium
                  ?.copyWith(color: color),
            ),
          ),
          Text(
            label,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );

    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
        child: Row(
          spacing: 14,
          children: [
            tile(l10n.balanceCharged, balance.charged),
            tile(l10n.balancePaid, balance.paid),
            tile(
              l10n.balanceOutstanding,
              balance.outstanding,
              color: balance.outstanding > 0
                  ? Theme.of(context).colorScheme.error
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}

class _LeaseCharges extends ConsumerWidget {
  const _LeaseCharges({required this.leaseId, required this.locale});

  final int leaseId;
  final String locale;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dates = ref.watch(appDatesProvider);
    final l10n = AppLocalizations.of(context);
    final charges = ref.watch(leaseChargesProvider(leaseId));
    // With large text the status moves under the date, to leave room for the month.
    final large = MediaQuery.textScalerOf(context).scale(10) > 12;

    return charges.when(
      loading: () => const Padding(
        padding: EdgeInsets.all(16),
        child: LinearProgressIndicator(),
      ),
      error: (e, _) => ErrorView(
        error: e,
        onRetry: () => ref.invalidate(leaseChargesProvider(leaseId)),
      ),
      data: (items) => ShortRowsCard(
        children: [
          for (final c in items.reversed)
            ListTile(
              title: Text(
                c.isUtility
                    ? '${utilityLabel(l10n, c.utilityKind)} · ${dates.period(c.period)}'
                    : dates.period(c.period),
              ),
              subtitle: large
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(l10n.dueOn(dates.date(c.dueDate))),
                        ChargeStatusChip(status: c.status),
                      ],
                    )
                  : Text(l10n.dueOn(dates.date(c.dueDate))),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                spacing: 8,
                children: [
                  Text(
                    formatBirr(c.amountDue, locale: locale),
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                  if (!large) ChargeStatusChip(status: c.status),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _LeasePayments extends ConsumerWidget {
  const _LeasePayments({
    required this.leaseId,
    required this.locale,
    required this.onChanged,
  });

  final int leaseId;
  final String locale;
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dates = ref.watch(appDatesProvider);
    final l10n = AppLocalizations.of(context);
    final pending = (ref.watch(pendingPaymentsProvider).value ?? const [])
        .where((p) => p.leaseId == leaseId)
        .toList();
    final payments = ref.watch(leasePaymentsProvider(leaseId));

    return payments.when(
      loading: () => const Padding(
        padding: EdgeInsets.all(16),
        child: LinearProgressIndicator(),
      ),
      error: (e, _) => ErrorView(
        error: e,
        onRetry: () => ref.invalidate(leasePaymentsProvider(leaseId)),
      ),
      data: (items) {
        if (items.isEmpty && pending.isEmpty) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Text(l10n.paymentsEmpty),
          );
        }
        return ShortRowsCard(
          children: [
            for (final p in pending)
              PendingPaymentTile(payment: p, showTenant: false),
            for (final p in items)
              ListTile(
                leading: IconBadge(
                  p.isManual ? Icons.receipt_outlined : Icons.bolt,
                ),
                title: Row(
                  children: [
                    Text(formatBirr(p.amount, locale: locale)),
                    if (!p.isManual) ...[
                      const SizedBox(width: 8),
                      StatusPill(
                        p.source == 'deposit'
                            ? l10n.methodDeposit
                            : l10n.paidOnline,
                      ),
                    ],
                  ],
                ),
                subtitle: Text(
                  [
                    dates.date(p.paidAt),
                    p.method.label(l10n),
                    if (p.reference != null) p.reference!,
                    if (p.recordedByName != null)
                      l10n.loggedBy(p.recordedByName!),
                  ].join(' · '),
                ),
                trailing: PopupMenuButton<String>(
                  onSelected: (action) async {
                    if (action == 'share' && p.receiptUrl != null) {
                      await SharePlus.instance.share(
                        ShareParams(
                          text:
                              '${l10n.receiptNumber(p.receiptNumber)}: ${p.receiptUrl}',
                        ),
                      );
                    } else if (action == 'remove') {
                      final ok = await _confirmRemove(context, p.amount);
                      if (ok != true) return;
                      try {
                        await ref.read(paymentsRepositoryProvider).remove(p.id);
                        onChanged();
                      } on ApiException catch (e) {
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text(friendlyError(context, e))),
                          );
                        }
                      }
                    }
                  },
                  itemBuilder: (_) => [
                    if (p.receiptUrl != null)
                      PopupMenuItem(
                        value: 'share',
                        child: Text(l10n.shareReceipt),
                      ),
                    if (p.isManual && !ref.watch(isCaretakerProvider))
                      PopupMenuItem(
                        value: 'remove',
                        child: Text(l10n.removePayment),
                      ),
                  ],
                ),
              ),
          ],
        );
      },
    );
  }

  Future<bool?> _confirmRemove(BuildContext context, int amount) {
    final l10n = AppLocalizations.of(context);
    return showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.removePayment),
        content: Text(
          l10n.removePaymentConfirm(formatBirr(amount, locale: locale)),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(l10n.removePayment),
          ),
        ],
      ),
    );
  }
}

/// The tenant page card on its own, for the setup list: on the lease it is far down the page.
Future<void> showTenantPageSheet(BuildContext context, int leaseId) =>
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (sheet) => SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
          child: Consumer(
            builder: (_, ref, _) => ref
                .watch(leaseProvider(leaseId))
                .when(
                  loading: () => const Padding(
                    padding: EdgeInsets.all(32),
                    child: Center(child: CircularProgressIndicator()),
                  ),
                  error: (e, _) => ErrorView(
                    error: e,
                    onRetry: () => ref.invalidate(leaseProvider(leaseId)),
                  ),
                  data: (lease) => lease.portalUrl == null
                      ? const SizedBox.shrink()
                      : _PortalLinkCard(
                          lease: lease,
                          onReset: () => ref.invalidate(leaseProvider(leaseId)),
                          // The message shows on the screen below.
                          onSent: () => Navigator.of(sheet).pop(),
                        ),
                ),
          ),
        ),
      ),
    );

/// The tenant's own page: send, share, copy or replace the link.
class _PortalLinkCard extends ConsumerWidget {
  const _PortalLinkCard({
    required this.lease,
    required this.onReset,
    this.onSent,
  });

  final Lease lease;
  final VoidCallback onReset;
  final VoidCallback? onSent;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final repo = ref.read(leasesRepositoryProvider);
    final url = lease.portalUrl!;

    Future<void> run(Future<void> Function() action, {String? done}) async {
      final messenger = ScaffoldMessenger.of(context);
      try {
        await action();
        if (done != null) messenger.showSnackBar(SnackBar(content: Text(done)));
      } on ApiException catch (e) {
        if (context.mounted) {
          messenger.showSnackBar(
            SnackBar(content: Text(friendlyError(context, e))),
          );
        }
      }
    }

    return Card(
      key: const Key('portalLinkCard'),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 8, 4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.tenantPage,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 4),
            Text(l10n.tenantPageHelp),
            const SizedBox(height: 4),
            SelectableText(
              url,
              style: TextStyle(color: Theme.of(context).colorScheme.primary),
            ),
            Wrap(
              spacing: 4,
              children: [
                if (lease.isActive)
                  TextButton.icon(
                    key: const Key('sendPortalLink'),
                    onPressed: () => run(() async {
                      await repo.sendPortalLink(lease.id);
                      onSent?.call();
                    }, done: l10n.tenantPageSent),
                    icon: const Icon(Icons.sms_outlined),
                    label: Text(l10n.sendToTenant),
                  ),
                TextButton.icon(
                  onPressed: () =>
                      SharePlus.instance.share(ShareParams(text: url)),
                  icon: const Icon(Icons.share),
                  label: Text(l10n.share),
                ),
                TextButton.icon(
                  key: const Key('copyPortalLink'),
                  onPressed: () => run(
                    () => Clipboard.setData(ClipboardData(text: url)),
                    done: l10n.linkCopied,
                  ),
                  icon: const Icon(Icons.copy),
                  label: Text(l10n.copy),
                ),
                TextButton.icon(
                  key: const Key('resetPortalLink'),
                  onPressed: () async {
                    final ok = await showDialog<bool>(
                      context: context,
                      builder: (context) => AlertDialog(
                        content: Text(l10n.resetTenantPageConfirm),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context, false),
                            child: Text(l10n.cancel),
                          ),
                          FilledButton(
                            key: const Key('confirmResetPortalLink'),
                            onPressed: () => Navigator.pop(context, true),
                            child: Text(l10n.resetLink),
                          ),
                        ],
                      ),
                    );
                    if (ok == true) {
                      await run(() => repo.resetPortalLink(lease.id));
                      onReset();
                    }
                  },
                  icon: const Icon(Icons.refresh),
                  label: Text(l10n.resetLink),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _RepairLinkCard extends ConsumerWidget {
  const _RepairLinkCard({required this.lease, required this.onReset});

  final Lease lease;
  final VoidCallback onReset;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final repo = ref.read(repairsRepositoryProvider);

    Future<void> run(Future<void> Function() action, {String? done}) async {
      try {
        await action();
        if (done != null && context.mounted) {
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text(done)));
        }
      } on ApiException catch (e) {
        if (context.mounted) {
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text(friendlyError(context, e))));
        }
      }
    }

    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 8, 4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.repairLink,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 4),
            Text(l10n.repairLinkHelp),
            const SizedBox(height: 4),
            SelectableText(
              lease.repairUrl!,
              style: TextStyle(color: Theme.of(context).colorScheme.primary),
            ),
            Wrap(
              spacing: 4,
              children: [
                TextButton.icon(
                  key: const Key('sendRepairLink'),
                  onPressed: () => run(
                    () => repo.sendRepairLink(lease.id),
                    done: l10n.repairLinkSent,
                  ),
                  icon: const Icon(Icons.sms_outlined),
                  label: Text(l10n.sendRepairLink),
                ),
                TextButton.icon(
                  onPressed: () => SharePlus.instance.share(
                    ShareParams(text: lease.repairUrl!),
                  ),
                  icon: const Icon(Icons.share),
                  label: Text(l10n.shareRepairLink),
                ),
                TextButton.icon(
                  onPressed: () async {
                    final ok = await showDialog<bool>(
                      context: context,
                      builder: (context) => AlertDialog(
                        content: Text(l10n.resetRepairLinkConfirm),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context, false),
                            child: Text(l10n.cancel),
                          ),
                          FilledButton(
                            onPressed: () => Navigator.pop(context, true),
                            child: Text(l10n.resetRepairLink),
                          ),
                        ],
                      ),
                    );
                    if (ok == true) {
                      await run(() => repo.resetRepairLink(lease.id));
                      onReset();
                    }
                  },
                  icon: const Icon(Icons.refresh),
                  label: Text(l10n.resetRepairLink),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _PayLinkCard extends ConsumerWidget {
  const _PayLinkCard({required this.lease});

  final Lease lease;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    return Card(
      key: const Key('payLinkCard'),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 8, 4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.payLink, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 4),
            Text(l10n.payLinkHelp),
            SelectableText(
              lease.payUrl!,
              style: TextStyle(color: Theme.of(context).colorScheme.primary),
            ),
            Wrap(
              spacing: 4,
              children: [
                TextButton.icon(
                  key: const Key('sendPayLink'),
                  onPressed: () async {
                    try {
                      await ref
                          .read(onlineRentRepositoryProvider)
                          .sendPayLink(lease.id);
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text(l10n.payLinkSent)),
                        );
                      }
                    } on ApiException catch (e) {
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text(friendlyError(context, e))),
                        );
                      }
                    }
                  },
                  icon: const Icon(Icons.sms_outlined),
                  label: Text(l10n.sendPayLink),
                ),
                TextButton.icon(
                  onPressed: () => SharePlus.instance.share(
                    ShareParams(text: lease.payUrl!),
                  ),
                  icon: const Icon(Icons.share),
                  label: Text(l10n.shareRepairLink),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
