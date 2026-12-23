import '../../../core/utils/dates.dart';

/// Legal values from `GET /rules`. They change yearly, so they come from the server.
class RentRules {
  const RentRules({
    required this.capPercent,
    required this.minLeaseYears,
    this.noticeDays = 30,
    this.maxDepositMonths,
    this.noCashFrom,
  });

  factory RentRules.fromJson(Map<String, dynamic> json) => RentRules(
    capPercent: (json['rent_cap_percent'] as num).toDouble(),
    minLeaseYears: json['min_lease_years'] as int,
    noticeDays: json['rent_notice_days'] as int? ?? 30,
    maxDepositMonths: (json['max_deposit_months'] as num?)?.toDouble(),
    noCashFrom: json['no_cash_from'] == null
        ? null
        : parseYmd(json['no_cash_from'] as String),
  );

  /// Used until the server answers: 2026/27 cap and the directive's minimum term.
  static const fallback = RentRules(capPercent: 11.5, minLeaseYears: 2);

  final double capPercent;
  final int minLeaseYears;

  /// Days of written notice an increase needs, unless the tenant agreed in writing.
  final int noticeDays;

  /// Largest deposit in months of rent; null while there is no limit.
  final double? maxDepositMonths;

  /// First day rent can't be paid in cash; null while cash is allowed.
  final DateTime? noCashFrom;

  /// Largest deposit for [monthlyRent] in santim, or null without a limit.
  int? maxDeposit(int monthlyRent) => maxDepositMonths == null
      ? null
      : (monthlyRent * maxDepositMonths!).floor();

  bool cashAllowedOn(DateTime day) =>
      noCashFrom == null || day.isBefore(noCashFrom!);

  /// First day an increase saved [today] may start without the tenant's agreement.
  DateTime earliestIncreaseDate(DateTime today) =>
      DateTime(today.year, today.month, today.day + noticeDays);

  static double increasePercent(int oldRent, int newRent) =>
      oldRent > 0 ? ((newRent - oldRent) / oldRent * 1000).round() / 10 : 0;

  bool exceedsCap(int oldRent, int newRent) =>
      oldRent > 0 && (newRent - oldRent) / oldRent * 100 > capPercent + 1e-9;

  int maxAllowedRent(int oldRent) => (oldRent * (1 + capPercent / 100)).floor();

  /// `11.5` → `"11.5"`, `15.0` → `"15"`.
  String get capLabel => capPercent == capPercent.roundToDouble()
      ? capPercent.toStringAsFixed(0)
      : '$capPercent';
}
