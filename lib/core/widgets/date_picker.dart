import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../l10n/app_localizations.dart';
import '../utils/app_dates.dart';
import '../utils/dates.dart';
import '../utils/ethiopian_date.dart';

/// Asks for a date in the landlord's calendar (Settings → Calendar). Use this instead of
/// `showDatePicker`, which is always Gregorian. The result is a Gregorian date, as stored.
Future<DateTime?> pickDate({
  required BuildContext context,
  required DateTime initialDate,
  required DateTime firstDate,
  required DateTime lastDate,
  String? helpText,
}) {
  final first = dateOnly(firstDate);
  final last = dateOnly(lastDate).isBefore(first) ? first : dateOnly(lastDate);
  var initial = dateOnly(initialDate);
  if (initial.isBefore(first)) initial = first;
  if (initial.isAfter(last)) initial = last;

  final dates = ProviderScope.containerOf(
    context,
    listen: false,
  ).read(appDatesProvider);
  if (!dates.ethiopian) {
    return showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: first,
      lastDate: last,
      helpText: helpText,
    );
  }
  return showDialog<DateTime>(
    context: context,
    builder: (_) => EthiopianDatePicker(
      initialDate: initial,
      firstDate: first,
      lastDate: last,
      locale: dates.locale,
      helpText: helpText,
    ),
  );
}

/// Like [pickDate], for a first and last day. In the Ethiopian calendar it asks for one,
/// then the other.
Future<DateTimeRange?> pickDateRange({
  required BuildContext context,
  required DateTime firstDate,
  required DateTime lastDate,
  DateTimeRange? initialDateRange,
}) async {
  final dates = ProviderScope.containerOf(
    context,
    listen: false,
  ).read(appDatesProvider);
  if (!dates.ethiopian) {
    return showDateRangePicker(
      context: context,
      firstDate: firstDate,
      lastDate: lastDate,
      initialDateRange: initialDateRange,
    );
  }
  final l10n = AppLocalizations.of(context);
  final start = await pickDate(
    context: context,
    helpText: l10n.startDate,
    initialDate: initialDateRange?.start ?? lastDate,
    firstDate: firstDate,
    lastDate: lastDate,
  );
  if (start == null || !context.mounted) return null;
  final end = await pickDate(
    context: context,
    helpText: l10n.endDate,
    initialDate: initialDateRange?.end ?? lastDate,
    firstDate: start,
    lastDate: lastDate,
  );
  return end == null ? null : DateTimeRange(start: start, end: end);
}

/// A month grid in the Ethiopian calendar: 12 months of 30 days, then Pagume (5 or 6).
/// Shows the Gregorian date of the selected day too, for checking against other papers.
class EthiopianDatePicker extends StatefulWidget {
  const EthiopianDatePicker({
    super.key,
    required this.initialDate,
    required this.firstDate,
    required this.lastDate,
    required this.locale,
    this.helpText,
  });

  final DateTime initialDate;
  final DateTime firstDate;
  final DateTime lastDate;
  final String locale;
  final String? helpText;

  @override
  State<EthiopianDatePicker> createState() => _EthiopianDatePickerState();
}

class _EthiopianDatePickerState extends State<EthiopianDatePicker> {
  late DateTime _selected = widget.initialDate;
  late int _month = _index(EthiopianDate.fromGregorian(_selected));

  late final int _firstMonth = _index(
    EthiopianDate.fromGregorian(widget.firstDate),
  );
  late final int _lastMonth = _index(
    EthiopianDate.fromGregorian(widget.lastDate),
  );

  /// Months counted across years, 13 to a year.
  static int _index(EthiopianDate d) => d.year * 13 + d.month - 1;

  int get _year => _month ~/ 13;
  int get _monthOfYear => _month % 13 + 1;

  /// The day last tapped, kept while moving through shorter months.
  late int _day = EthiopianDate.fromGregorian(_selected).day;

  /// Moves the chosen date along with the month, so picking only a year and tapping OK
  /// doesn't quietly return the old date.
  void _show(int month) => setState(() {
    _month = month.clamp(_firstMonth, _lastMonth);
    final length = _daysIn(_year, _monthOfYear);
    var date = EthiopianDate(
      _year,
      _monthOfYear,
      _day > length ? length : _day,
    ).toGregorian();
    if (date.isBefore(widget.firstDate)) date = widget.firstDate;
    if (date.isAfter(widget.lastDate)) date = widget.lastDate;
    _selected = date;
  });

  void _pick(DateTime date, int day) => setState(() {
    _selected = date;
    _day = day;
  });

  static int _daysIn(int year, int month) => month < 13
      ? 30
      : EthiopianDate.isLeapYear(year)
      ? 6
      : 5;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final material = MaterialLocalizations.of(context);
    final selected = EthiopianDate.fromGregorian(_selected);

    return Dialog(
      key: const Key('ethiopianDatePicker'),
      insetPadding: const EdgeInsets.all(16),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 360),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(8, 4, 8, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.helpText ?? material.datePickerHelpText,
                      style: theme.textTheme.labelLarge,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      selected.format(widget.locale),
                      key: const Key('ethiopianSelected'),
                      style: theme.textTheme.headlineSmall,
                    ),
                    Text(
                      formatDate(_selected, widget.locale),
                      key: const Key('gregorianSelected'),
                      style: TextStyle(color: theme.colorScheme.outline),
                    ),
                  ],
                ),
              ),
              const Divider(height: 1),
              _monthBar(material),
              _grid(theme, material),
              Align(
                alignment: AlignmentDirectional.centerEnd,
                child: OverflowBar(
                  spacing: 8,
                  children: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: Text(material.cancelButtonLabel),
                    ),
                    TextButton(
                      key: const Key('datePickerOk'),
                      onPressed: () => Navigator.pop(context, _selected),
                      child: Text(material.okButtonLabel),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _monthBar(MaterialLocalizations material) {
    Widget fit(String text) => FittedBox(
      fit: BoxFit.scaleDown,
      alignment: AlignmentDirectional.centerStart,
      child: Text(text),
    );

    return Row(
      children: [
        IconButton(
          key: const Key('previousMonth'),
          tooltip: material.previousMonthTooltip,
          onPressed: _month > _firstMonth ? () => _show(_month - 1) : null,
          icon: const Icon(Icons.chevron_left),
        ),
        Expanded(
          flex: 3,
          child: DropdownButton<int>(
            key: const Key('ethiopianMonth'),
            isExpanded: true,
            underline: const SizedBox.shrink(),
            value: _monthOfYear,
            items: [
              for (var m = 1; m <= 13; m++)
                if (_year * 13 + m - 1 >= _firstMonth &&
                    _year * 13 + m - 1 <= _lastMonth)
                  DropdownMenuItem(
                    value: m,
                    child: fit(EthiopianDate.monthName(m, widget.locale)),
                  ),
            ],
            onChanged: (m) => _show(_year * 13 + m! - 1),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          flex: 2,
          child: DropdownButton<int>(
            key: const Key('ethiopianYear'),
            isExpanded: true,
            underline: const SizedBox.shrink(),
            value: _year,
            items: [
              for (var y = _firstMonth ~/ 13; y <= _lastMonth ~/ 13; y++)
                DropdownMenuItem(value: y, child: fit('$y')),
            ],
            onChanged: (y) => _show(y! * 13 + _monthOfYear - 1),
          ),
        ),
        IconButton(
          key: const Key('nextMonth'),
          tooltip: material.nextMonthTooltip,
          onPressed: _month < _lastMonth ? () => _show(_month + 1) : null,
          icon: const Icon(Icons.chevron_right),
        ),
      ],
    );
  }

  Widget _grid(ThemeData theme, MaterialLocalizations material) {
    final first = EthiopianDate(_year, _monthOfYear, 1).toGregorian();
    final days = _daysIn(_year, _monthOfYear);
    final blanks = (first.weekday % 7 - material.firstDayOfWeekIndex + 7) % 7;

    final cells = <Widget>[
      for (var i = 0; i < 7; i++)
        ExcludeSemantics(
          child: Center(
            child: Text(
              material.narrowWeekdays[(material.firstDayOfWeekIndex + i) % 7],
              style: TextStyle(color: theme.colorScheme.outline),
            ),
          ),
        ),
      for (var i = 0; i < blanks; i++) const SizedBox.shrink(),
      for (var d = 1; d <= days; d++) _dayCell(theme, material, first, d),
      // Always six weeks, so the buttons don't move from month to month.
      for (var i = blanks + days; i < 42; i++) const SizedBox.shrink(),
    ];

    return Column(
      children: [
        for (var row = 0; row < cells.length; row += 7)
          SizedBox(
            height: 42,
            child: Row(
              children: [
                for (final cell in cells.sublist(row, row + 7))
                  Expanded(child: cell),
              ],
            ),
          ),
      ],
    );
  }

  Widget _dayCell(
    ThemeData theme,
    MaterialLocalizations material,
    DateTime first,
    int day,
  ) {
    final colors = theme.colorScheme;
    final date = DateTime(first.year, first.month, first.day + day - 1);
    final enabled =
        !date.isBefore(widget.firstDate) && !date.isAfter(widget.lastDate);
    final selected = date == _selected;
    final today = date == dateOnly(DateTime.now());
    final label = EthiopianDate(_year, _monthOfYear, day);

    return Semantics(
      label: label.format(widget.locale),
      button: true,
      selected: selected,
      enabled: enabled,
      excludeSemantics: true,
      onTap: enabled ? () => _pick(date, day) : null,
      child: InkResponse(
        key: Key('day-${label.year}-${label.month}-$day'),
        onTap: enabled ? () => _pick(date, day) : null,
        radius: 22,
        child: Center(
          child: Container(
            width: 36,
            height: 36,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: selected ? colors.primary : null,
              border: today && !selected
                  ? Border.all(color: colors.primary)
                  : null,
            ),
            child: FittedBox(
              child: Text(
                '$day',
                style: TextStyle(
                  color: selected
                      ? colors.onPrimary
                      : enabled
                      ? colors.onSurface
                      : theme.disabledColor,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
