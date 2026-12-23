import 'package:flutter/material.dart';

import '../../../core/widgets/surfaces.dart';
import '../../../l10n/app_localizations.dart';
import '../domain/charge.dart';

class ChargeStatusChip extends StatelessWidget {
  const ChargeStatusChip({super.key, required this.status});

  final ChargeStatus status;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final (label, tone) = switch (status) {
      ChargeStatus.paid => (l10n.statusPaid, Tone.good),
      ChargeStatus.partial => (l10n.statusPartial, Tone.notice),
      ChargeStatus.late => (l10n.statusLate, Tone.bad),
      ChargeStatus.due => (l10n.statusDue, Tone.neutral),
    };
    return StatusPill(label, tone: tone);
  }
}
