import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';
import '../theme.dart';

enum Tone { good, notice, bad, neutral }

extension ToneColors on Tone {
  (Color background, Color foreground) get colors => switch (this) {
    Tone.good => (AppTheme.mint, const Color(0xFF0B5A41)),
    Tone.notice => (const Color(0xFFEAF1FF), AppTheme.skyInk),
    Tone.bad => (AppTheme.peach, const Color(0xFF8F2F06)),
    Tone.neutral => (AppTheme.fog, AppTheme.slate),
  };
}

/// A small rounded label for a status. Not a button.
class StatusPill extends StatelessWidget {
  const StatusPill(this.label, {super.key, this.tone = Tone.neutral});

  final String label;
  final Tone tone;

  @override
  Widget build(BuildContext context) {
    final (background, foreground) = tone.colors;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(8),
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
    final (background, foreground) = tone.colors;
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(icon, size: 21, color: foreground),
    );
  }
}

/// Rows that belong together, straight on the page with thin lines between them.
/// Rows start and end at the page edge, so tiles inside need no padding of their own.
class RowsCard extends StatelessWidget {
  const RowsCard({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) => children.isEmpty
      ? const SizedBox.shrink()
      : ListTileTheme.merge(
          contentPadding: EdgeInsets.zero,
          horizontalTitleGap: 12,
          minVerticalPadding: 12,
          child: Material(
            type: MaterialType.transparency,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final (i, row) in children.indexed) ...[
                  if (i > 0) const Divider(height: 1),
                  row,
                ],
              ],
            ),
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

/// A person's initials on a soft colour that stays the same for that person.
class InitialsAvatar extends StatelessWidget {
  const InitialsAvatar(this.name, {super.key, this.size = 44});

  final String name;
  final double size;

  static const _colors = [
    (AppTheme.sky, AppTheme.skyInk),
    (Color(0xFFCDEBDB), Color(0xFF0B5A41)),
    (Color(0xFFFFDCC8), Color(0xFF7A2A06)),
    (Color(0xFFFFE9B8), Color(0xFF6B4700)),
  ];

  @override
  Widget build(BuildContext context) {
    final words = name.trim().split(RegExp(r'\s+')).where((w) => w.isNotEmpty);
    final initials = words
        .take(2)
        .map((w) => w.characters.first.toUpperCase())
        .join();
    final hash = name.codeUnits.fold(0, (h, c) => (h * 31 + c) & 0xFFFF);
    final (background, foreground) = _colors[hash % _colors.length];
    return ExcludeSemantics(
      child: Container(
        width: size,
        height: size,
        alignment: Alignment.center,
        decoration: BoxDecoration(color: background, shape: BoxShape.circle),
        child: Text(
          initials,
          textScaler: TextScaler.noScaling,
          style: TextStyle(
            fontSize: size * .34,
            fontWeight: FontWeight.w600,
            color: foreground,
          ),
        ),
      ),
    );
  }
}

/// A round button for the top of a page.
class CircleAction extends StatelessWidget {
  const CircleAction({
    super.key,
    required this.icon,
    required this.tooltip,
    required this.onPressed,
    this.filled = false,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback? onPressed;

  /// Blue, for the page's main action.
  final bool filled;

  @override
  Widget build(BuildContext context) => IconButton(
    tooltip: tooltip,
    onPressed: onPressed,
    icon: Icon(icon, size: 22),
    style: circleStyle(filled: filled),
  );

  static ButtonStyle circleStyle({bool filled = false}) => IconButton.styleFrom(
    fixedSize: const Size.square(44),
    shape: const CircleBorder(),
    backgroundColor: filled ? AppTheme.blue : Colors.white,
    foregroundColor: filled ? Colors.white : AppTheme.ink,
    side: filled ? null : const BorderSide(color: AppTheme.line),
  );
}

/// The top of a tab: a large title on the left, round buttons on the right.
class TabAppBar extends StatelessWidget implements PreferredSizeWidget {
  const TabAppBar({super.key, required this.title, this.actions = const []});

  final String title;
  final List<Widget> actions;

  @override
  Size get preferredSize => const Size.fromHeight(72);

  @override
  Widget build(BuildContext context) => AppBar(
    toolbarHeight: 72,
    centerTitle: false,
    titleSpacing: AppTheme.edgeSpace,
    title: FittedBox(
      fit: BoxFit.scaleDown,
      child: Text(title, style: Theme.of(context).textTheme.headlineMedium),
    ),
    actions: actions,
    actionsPadding: const EdgeInsets.only(right: AppTheme.edgeSpace - 4),
  );
}

/// Tabs with a line under the chosen one. They share the width when they fit and
/// scroll when they don't.
class LineTabs<T> extends StatelessWidget {
  const LineTabs({
    super.key,
    required this.tabs,
    required this.selected,
    required this.onSelected,
  });

  final List<LineTab<T>> tabs;
  final T selected;
  final ValueChanged<T> onSelected;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: const BoxDecoration(
      border: Border(bottom: BorderSide(color: AppTheme.line)),
    ),
    child: LayoutBuilder(
      builder: (context, box) => SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: ConstrainedBox(
          constraints: BoxConstraints(minWidth: box.maxWidth),
          child: Row(
            mainAxisAlignment: tabs.length > 2
                ? MainAxisAlignment.spaceBetween
                : MainAxisAlignment.start,
            spacing: tabs.length > 2 ? 0 : 20,
            children: [for (final t in tabs) _tab(context, t)],
          ),
        ),
      ),
    ),
  );

  Widget _tab(BuildContext context, LineTab<T> t) {
    final on = t.value == selected;
    final style = Theme.of(context).textTheme.titleSmall
        ?.copyWith(fontSize: 15, color: on ? AppTheme.ink : AppTheme.slate);
    return Semantics(
      selected: on,
      button: true,
      child: InkWell(
        key: t.key,
        onTap: () => onSelected(t.value),
        child: Container(
          constraints: const BoxConstraints(minHeight: 48, minWidth: 56),
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                width: 2,
                color: on ? AppTheme.ink : Colors.transparent,
              ),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (t.icon != null)
                Icon(
                  t.icon,
                  size: 24,
                  color: on ? AppTheme.ink : AppTheme.slate,
                ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(t.label, style: style),
                  if (t.count != null) Text(' ${t.count}', style: style),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class LineTab<T> {
  const LineTab(this.value, this.label, {this.key, this.icon, this.count});

  final T value;
  final String label;
  final Key? key;
  final IconData? icon;
  final int? count;
}

/// A few choices side by side; the chosen one has a dark outline.
class ChoiceTiles<T> extends StatelessWidget {
  const ChoiceTiles({
    super.key,
    required this.choices,
    required this.selected,
    required this.onSelected,
  });

  final Map<T, String> choices;
  final T selected;
  final ValueChanged<T> onSelected;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      for (final (i, e) in choices.entries.indexed) ...[
        if (i > 0) const SizedBox(width: 8),
        Expanded(child: _tile(context, e.key, e.value)),
      ],
    ],
  );

  Widget _tile(BuildContext context, T value, String label) {
    final on = value == selected;
    return Semantics(
      selected: on,
      button: true,
      child: Material(
        color: on ? AppTheme.fog : Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(
            color: on ? AppTheme.ink : AppTheme.edge,
            width: on ? 2 : 1,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () => onSelected(value),
          child: Container(
            constraints: const BoxConstraints(minHeight: 48),
            padding: const EdgeInsets.symmetric(horizontal: 6),
            alignment: Alignment.center,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                label,
                style: Theme.of(context).textTheme.titleSmall
                    ?.copyWith(fontSize: 15),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Fields that belong together inside one outline, with a thin line between them.
class JoinedFields extends StatelessWidget {
  const JoinedFields({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Theme(
    data: Theme.of(context).copyWith(
      inputDecorationTheme: const InputDecorationTheme(
        border: InputBorder.none,
        contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      ),
    ),
    child: DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppTheme.fieldEdge),
      ),
      child: Column(
        children: [
          for (final (i, field) in children.indexed) ...[
            if (i > 0)
              const Divider(height: 1, thickness: 1, color: AppTheme.edge),
            field,
          ],
        ],
      ),
    ),
  );
}

/// The bar at the bottom of a page: what it is about on the left, the action on the right.
class ActionBar extends StatelessWidget {
  const ActionBar({
    super.key,
    required this.title,
    this.subtitle,
    this.owing = false,
    required this.action,
  });

  final String title;
  final String? subtitle;
  final bool owing;
  final Widget action;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    // With large text the button would squeeze the amount: it goes underneath.
    final large = MediaQuery.textScalerOf(context).scale(10) > 12;
    final about = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: text.titleSmall,
        ),
        if (subtitle != null)
          Text(
            subtitle!,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: text.bodySmall?.copyWith(
              color: owing ? AppTheme.owing : AppTheme.slate,
            ),
          ),
      ],
    );
    return DecoratedBox(
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: AppTheme.line)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppTheme.edgeSpace,
            vertical: 14,
          ),
          child: large
              ? Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: 8,
                  children: [about, action],
                )
              : Row(
                  spacing: 12,
                  children: [
                    Expanded(child: about),
                    action,
                  ],
                ),
        ),
      ),
    );
  }
}
