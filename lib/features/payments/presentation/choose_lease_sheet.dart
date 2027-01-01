import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/locale_controller.dart';
import '../../../core/utils/money.dart';
import '../../../core/widgets/async_views.dart';
import '../../../core/widgets/surfaces.dart';
import '../../../l10n/app_localizations.dart';
import '../../leases/data/leases_repository.dart';
import '../../leases/domain/lease.dart';

final _activeLeasesProvider = FutureProvider.autoDispose<List<Lease>>(
  (ref) => ref.watch(leasesRepositoryProvider).active(),
);

/// Asks who paid, then opens the payment form for their lease.
Future<void> recordPayment(BuildContext context) async {
  final lease = await showModalBottomSheet<Lease>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => const _ChooseLeaseSheet(),
  );
  if (lease != null && context.mounted) {
    await context.push('/payments/new?leaseId=${lease.id}');
  }
}

class _ChooseLeaseSheet extends ConsumerStatefulWidget {
  const _ChooseLeaseSheet();

  @override
  ConsumerState<_ChooseLeaseSheet> createState() => _ChooseLeaseSheetState();
}

class _ChooseLeaseSheetState extends ConsumerState<_ChooseLeaseSheet> {
  String _query = '';

  bool _matches(Lease l) => [
    l.tenantName,
    l.unitLabel,
    l.propertyName,
  ].whereType<String>().any((v) => v.toLowerCase().contains(_query));

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = ref.watch(localeControllerProvider).languageCode;
    final leases = ref.watch(_activeLeasesProvider);

    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: .8,
      maxChildSize: .95,
      builder: (context, scroll) => leases.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => ErrorView(
          error: e,
          onRetry: () => ref.invalidate(_activeLeasesProvider),
        ),
        data: (all) {
          final shown = all.where(_matches).toList();
          return ListView(
            controller: scroll,
            padding: EdgeInsets.fromLTRB(
              20,
              0,
              20,
              24 + MediaQuery.viewInsetsOf(context).bottom,
            ),
            children: [
              Text(l10n.whoPaid, style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 16),
              if (all.isEmpty)
                EmptyView(
                  message: l10n.noActiveLeases,
                  icon: Icons.description_outlined,
                )
              else ...[
                TextField(
                  key: const Key('whoPaidSearch'),
                  onChanged: (v) =>
                      setState(() => _query = v.trim().toLowerCase()),
                  decoration: InputDecoration(
                    hintText: l10n.findTenantOrUnit,
                    prefixIcon: const Icon(Icons.search),
                  ),
                ),
                const SizedBox(height: 8),
                if (shown.isEmpty)
                  Padding(
                    padding: const EdgeInsets.all(24),
                    child: Text(l10n.noMatches, textAlign: TextAlign.center),
                  ),
                RowsCard(
                  children: [
                    for (final l in shown)
                      ListTile(
                        key: Key('payFor-${l.id}'),
                        leading: InitialsAvatar(l.tenantName ?? ''),
                        title: Text(l.tenantName ?? ''),
                        subtitle: Text(
                          [
                            l.unitLabel,
                            l.propertyName,
                          ].whereType<String>().join(', '),
                        ),
                        trailing: Text(
                          formatBirr(l.monthlyRent, locale: locale),
                        ),
                        onTap: () => Navigator.pop(context, l),
                      ),
                  ],
                ),
              ],
            ],
          );
        },
      ),
    );
  }
}
