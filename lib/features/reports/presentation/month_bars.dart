import 'dart:math';

import 'package:flutter/material.dart';

import '../../../core/theme.dart';
import '../../../l10n/app_localizations.dart';

/// One month on [MonthBars], in santim.
typedef MonthBar = ({String label, int income, int costs});

/// Income per month as bars: what was kept in blue, what went on costs in orange on top.
/// The exact amounts are listed under the chart, so this is only the shape.
class MonthBars extends StatelessWidget {
  const MonthBars({super.key, required this.months, this.showCosts = true});

  final List<MonthBar> months;
  final bool showCosts;

  static const _height = 160.0;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final small = Theme.of(context).textTheme.labelSmall;
    final top = months.fold(0, (m, b) => max(m, max(b.income, b.costs)));
    if (top == 0) return const SizedBox.shrink();

    return ExcludeSemantics(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: _height,
            decoration: const BoxDecoration(
              border: Border(
                top: BorderSide(color: AppTheme.line),
                bottom: BorderSide(color: AppTheme.fieldEdge),
              ),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [for (final m in months) Expanded(child: _bar(m, top))],
            ),
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              for (final m in months)
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 1),
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        _short(m.label),
                        style: small,
                        textScaler: months.length > 6
                            ? TextScaler.noScaling
                            : null,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          if (showCosts) ...[
            const SizedBox(height: 12),
            Wrap(
              spacing: 20,
              children: [
                _legend(context, AppTheme.blue, l10n.reportKept),
                _legend(context, AppTheme.orange, l10n.reportCosts),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _bar(MonthBar m, int top) {
    const room = _height - 6;
    final costs = showCosts ? room * m.costs / top : 0.0;
    final kept = room * max(0, m.income - (showCosts ? m.costs : 0)) / top;
    return FractionallySizedBox(
      widthFactor: months.length > 6 ? .6 : .42,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            if (costs > 0)
              Container(
                height: max(2, costs),
                decoration: const BoxDecoration(
                  color: AppTheme.orange,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(4)),
                ),
              ),
            if (costs > 0 && kept > 0) const SizedBox(height: 2),
            if (kept > 0)
              Container(
                height: max(2, kept),
                decoration: BoxDecoration(
                  color: AppTheme.blue,
                  borderRadius: costs > 0
                      ? null
                      : const BorderRadius.vertical(top: Radius.circular(4)),
                ),
              ),
          ],
        ),
      ),
    );
  }

  /// "Tikimt 2019" → "Tikimt"; three letters when a whole year is shown.
  String _short(String label) {
    final word = label.split(' ').first;
    return months.length > 6 ? word.characters.take(3).toString() : word;
  }

  Widget _legend(BuildContext context, Color color, String label) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Container(
        width: 12,
        height: 12,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(3),
        ),
      ),
      const SizedBox(width: 8),
      Text(
        label,
        style: Theme.of(context).textTheme.bodySmall
            ?.copyWith(color: AppTheme.slate),
      ),
    ],
  );
}
