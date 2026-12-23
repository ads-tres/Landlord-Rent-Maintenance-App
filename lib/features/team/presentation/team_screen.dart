import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_exception.dart';
import '../../../core/utils/phone_number.dart';
import '../../../core/widgets/async_views.dart';
import '../../../core/widgets/form_sheet.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/application/auth_controller.dart';
import '../data/team_repository.dart';

/// Who shares this account: the second owner, with nearly the same rights, and
/// caretakers, who log payments and handle repairs but can't see reports or
/// change money settings.
class TeamScreen extends ConsumerWidget {
  const TeamScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final team = ref.watch(teamProvider);
    final mainOwner = ref.watch(isMainOwnerProvider);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.team)),
      floatingActionButton: FloatingActionButton.extended(
        key: const Key('inviteCaretaker'),
        onPressed: () => _invite(context, ref, coOwner: false),
        icon: const Icon(Icons.person_add_alt_1),
        label: Text(l10n.addCaretaker),
      ),
      body: team.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) =>
            ErrorView(error: e, onRetry: () => ref.invalidate(teamProvider)),
        data: (members) => ListView(
          padding: const EdgeInsets.only(bottom: 96),
          children: [
            _Section(title: l10n.secondOwner, help: l10n.secondOwnerCan),
            for (final m in members.where((m) => m.isCoOwner))
              _MemberTile(
                member: m,
                onRemove: mainOwner ? () => _remove(context, ref, m) : null,
              ),
            if (mainOwner && !members.any((m) => m.isCoOwner))
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: OutlinedButton.icon(
                    key: const Key('inviteCoOwner'),
                    onPressed: () => _invite(context, ref, coOwner: true),
                    icon: const Icon(Icons.group_add_outlined),
                    label: Text(l10n.addSecondOwner),
                  ),
                ),
              ),
            const Divider(height: 32),
            _Section(title: l10n.caretakers, help: l10n.caretakerCan),
            if (!members.any((m) => !m.isCoOwner))
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  l10n.teamEmpty,
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.outline,
                  ),
                ),
              ),
            for (final m in members.where((m) => !m.isCoOwner))
              _MemberTile(member: m, onRemove: () => _remove(context, ref, m)),
          ],
        ),
      ),
    );
  }

  Future<void> _invite(
    BuildContext context,
    WidgetRef ref, {
    required bool coOwner,
  }) async {
    final l10n = AppLocalizations.of(context);
    final name = TextEditingController();
    final phone = TextEditingController();

    final saved = await showFormSheet(
      context,
      FormSheet(
        title: coOwner ? l10n.addSecondOwner : l10n.addCaretaker,
        saveLabel: l10n.sendInvite,
        onSave: () => ref
            .read(teamRepositoryProvider)
            .invite(
              name: name.text.trim(),
              phone: phone.text.trim(),
              coOwner: coOwner,
            ),
        fieldsBuilder: (context, errors) => [
          TextFormField(
            key: const Key('caretakerNameField'),
            controller: name,
            autofocus: true,
            decoration: InputDecoration(
              labelText: l10n.caretakerName,
              errorText: errors['name'],
            ),
            validator: (v) =>
                (v == null || v.trim().isEmpty) ? l10n.required : null,
          ),
          fieldGap,
          TextFormField(
            key: const Key('caretakerPhoneField'),
            controller: phone,
            keyboardType: TextInputType.phone,
            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp(r'[0-9+ ]')),
            ],
            decoration: InputDecoration(
              labelText: l10n.phoneLabel,
              hintText: '09XX XXX XXX',
              errorText: errors['phone'],
            ),
            validator: (v) =>
                (v == null || v.trim().isEmpty) ? l10n.required : null,
          ),
          fieldGap,
          Text(
            coOwner
                ? '${l10n.secondOwnerInviteHelp}\n\n${l10n.inviteHelp}'
                : l10n.inviteHelp,
            style: TextStyle(color: Theme.of(context).colorScheme.outline),
          ),
        ],
      ),
    );
    if (saved) ref.invalidate(teamProvider);
  }

  Future<void> _remove(
    BuildContext context,
    WidgetRef ref,
    TeamMember member,
  ) async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        content: Text(l10n.removeCaretakerConfirm(member.name ?? member.phone)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            key: const Key('confirmRemoveMember'),
            onPressed: () => Navigator.pop(context, true),
            child: Text(l10n.removeCaretaker),
          ),
        ],
      ),
    );
    if (ok != true) return;
    try {
      await ref.read(teamRepositoryProvider).remove(member.id);
      ref.invalidate(teamProvider);
    } on ApiException catch (e) {
      if (context.mounted) {
        messenger.showSnackBar(
          SnackBar(content: Text(friendlyError(context, e))),
        );
      }
    }
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.help});

  final String title;
  final String help;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 4),
        Text(help),
      ],
    ),
  );
}

class _MemberTile extends StatelessWidget {
  const _MemberTile({required this.member, required this.onRemove});

  final TeamMember member;

  /// Null when this user may not remove them.
  final VoidCallback? onRemove;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return ListTile(
      key: Key('member-${member.id}'),
      leading: Icon(
        member.isCoOwner ? Icons.people_outline : Icons.badge_outlined,
      ),
      title: Text(member.name ?? formatEthiopianPhone(member.phone)),
      subtitle: Text(
        [
          formatEthiopianPhone(member.phone),
          member.joined ? l10n.caretakerJoined : l10n.caretakerInvited,
        ].join(' · '),
      ),
      trailing: onRemove == null
          ? null
          : IconButton(
              key: Key('removeMember-${member.id}'),
              tooltip: l10n.removeCaretaker,
              icon: const Icon(Icons.person_remove_outlined),
              onPressed: onRemove,
            ),
    );
  }
}
