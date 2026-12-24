import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';

enum Tone { good, notice, bad, neutral }

extension ToneColors on Tone {
  (Color background, Color foreground) colors(ColorScheme s) => switch (this) {
    Tone.good => (s.primaryContainer, s.onPrimaryContainer),
    Tone.notice => (s.tertiaryContainer, s.onTertiaryContainer),
    Tone.bad => (s.errorContainer, s.onErrorContainer),
    Tone.neutral => (s.surfaceContainerHighest, s.onSurfaceVariant),
  };
}

/// A small rounded label for a status. Not a button.
class StatusPill extends StatelessWidget {
  const StatusPill(this.label, {super.key, this.tone = Tone.neutral});

  final String label;
  final Tone tone;

  @override
  Widget build(BuildContext context) {
    final (background, foreground) = tone.colors(Theme.of(context).colorScheme);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
      decoration: ShapeDecoration(
        color: background,
        shape: const StadiumBorder(),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelMedium
            ?.copyWith(color: foreground, fontWeight: FontWeight.w600),
      ),
    );
  }
}

/// An icon on a soft tinted square, used at the start of rows and tiles.
class IconBadge extends StatelessWidget {
  const IconBadge(this.icon, {super.key, this.tone = Tone.good});

  final IconData icon;
  final Tone tone;

  @override
  Widget build(BuildContext context) {
    final (background, foreground) = tone.colors(Theme.of(context).colorScheme);
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(icon, size: 21, color: foreground),
    );
  }
}

/// Rows that belong together, on one white card with thin lines between them.
class RowsCard extends StatelessWidget {
  const RowsCard({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) => children.isEmpty
      ? const SizedBox.shrink()
      : Card(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final (i, row) in children.indexed) ...[
                if (i > 0) const Divider(height: 1, indent: 16, endIndent: 16),
                row,
              ],
            ],
          ),
        );
}

/// A [RowsCard] that starts with the first few rows, so a long list
/// doesn't bury what follows it on the page.
class ShortRowsCard extends StatefulWidget {
  const ShortRowsCard({super.key, required this.children, this.visible = 3});

  final List<Widget> children;
  final int visible;

  @override
  State<ShortRowsCard> createState() => _ShortRowsCardState();
}

class _ShortRowsCardState extends State<ShortRowsCard> {
  bool _all = false;

  @override
  Widget build(BuildContext context) {
    final rows = widget.children;
    // Never hide just one row: the button would take its place.
    if (_all || rows.length <= widget.visible + 1) {
      return RowsCard(children: rows);
    }
    return RowsCard(
      children: [
        ...rows.take(widget.visible),
        TextButton(
          onPressed: () => setState(() => _all = true),
          child: Text(AppLocalizations.of(context).showAll(rows.length)),
        ),
      ],
    );
  }
}
