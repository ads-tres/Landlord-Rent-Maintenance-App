import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';

import '../../../core/api/api_client.dart';
import '../../../core/utils/dates.dart';
import '../domain/charge.dart';
import '../domain/lease.dart';
import '../domain/renewal.dart';
import '../domain/rent_rules.dart';
import '../domain/statement.dart';

/// Amounts are sent and received in santim.
class LeasesRepository {
  LeasesRepository(this._api);

  final ApiClient _api;

  Future<RentRules> rules() async {
    final data = await _api.get('/rules') as Map<String, dynamic>;
    return RentRules.fromJson(data['data'] as Map<String, dynamic>);
  }

  Future<Lease> get(int id) async {
    final data = await _api.get('/leases/$id') as Map<String, dynamic>;
    return Lease.fromJson(data['data'] as Map<String, dynamic>);
  }

  Future<Lease> create({
    required int unitId,
    required int tenantId,
    required DateTime startDate,
    required DateTime endDate,
    required int monthlyRent,
    required int deposit,
    required int dueDay,
    required String conditionNotes,
    DateTime? registeredAt,
    String? paidThrough,
  }) async {
    final data = await _api.post(
      '/leases',
      data: {
        'unit_id': unitId,
        'tenant_id': tenantId,
        'start_date': ymd(startDate),
        'end_date': ymd(endDate),
        'monthly_rent': monthlyRent,
        'deposit': deposit,
        'due_day': dueDay,
        'condition_notes': conditionNotes,
        if (registeredAt != null) 'registered_at': ymd(registeredAt),
        'paid_through': ?paidThrough,
      },
    ) as Map<String, dynamic>;
    return Lease.fromJson(data['data'] as Map<String, dynamic>);
  }

  Future<Lease> changeRent(
    int leaseId, {
    required int newRent,
    required DateTime effectiveDate,
    bool tenantAgreed = false,
    bool notifyTenant = true,
  }) async {
    final data = await _api.post(
      '/leases/$leaseId/rent-change',
      data: {
        'new_rent': newRent,
        'effective_date': ymd(effectiveDate),
        'tenant_agreed': tenantAgreed,
        'notify_tenant': notifyTenant,
      },
    ) as Map<String, dynamic>;
    return Lease.fromJson(data['data'] as Map<String, dynamic>);
  }

  /// Cancels a rent change that hasn't started; a tenant who was told is texted.
  Future<Lease> cancelRentChange(int leaseId, int changeId) async =>
      _lease(await _api.delete('/leases/$leaseId/rent-changes/$changeId'));

  /// The notice letter for a rent change as a PDF: language is am, en or both.
  Future<String> downloadRentNotice(
    int leaseId,
    int changeId,
    String language,
  ) async {
    final bytes = await _api.getBytes(
      '/leases/$leaseId/rent-changes/$changeId/notice',
      query: {'lang': language},
    );
    final dir = await getTemporaryDirectory();
    final file = File(
      '${dir.path}/rent-notice-$leaseId-$changeId-$language.pdf',
    );
    await file.writeAsBytes(bytes, flush: true);
    return file.path;
  }

  /// Active leases ending within [days], soonest first.
  Future<List<Lease>> ending({int days = 60}) async {
    final data = await _api.get(
      '/leases',
      query: {'ending_within_days': days},
    ) as Map<String, dynamic>;
    return (data['data'] as List<dynamic>)
        .map((l) => Lease.fromJson(l as Map<String, dynamic>))
        .toList();
  }

  /// Statement of account; without dates, the whole lease up to today.
  Future<LeaseStatementData> statement(
    int leaseId, {
    DateTime? from,
    DateTime? to,
  }) async {
    final data = await _api.get(
      '/leases/$leaseId/statement',
      query: {
        if (from != null) 'from': ymd(from),
        if (to != null) 'to': ymd(to),
      },
    ) as Map<String, dynamic>;
    return LeaseStatementData.fromJson(data['data'] as Map<String, dynamic>);
  }

  Future<String> downloadStatement(
    int leaseId, {
    required DateTime from,
    required DateTime to,
    required String language,
  }) async {
    final bytes = await _api.getBytes(
      '/leases/$leaseId/statement',
      query: {
        'from': ymd(from),
        'to': ymd(to),
        'language': language,
        'format': 'pdf',
      },
    );
    final dir = await getTemporaryDirectory();
    final file = File(
      '${dir.path}/statement-$leaseId-${ymd(from)}-${ymd(to)}.pdf',
    );
    await file.writeAsBytes(bytes, flush: true);
    return file.path;
  }

  /// All active leases (with tenant name and phone), e.g. to match a payment SMS.
  Future<List<Lease>> active() async {
    final data = await _api.get(
      '/leases',
      query: {'status': 'active'},
    ) as Map<String, dynamic>;
    return (data['data'] as List<dynamic>)
        .map((l) => Lease.fromJson(l as Map<String, dynamic>))
        .toList();
  }

  /// Active leases not yet registered with the woreda or sub-city office.
  Future<List<Lease>> unregistered() async {
    final data = await _api.get(
      '/leases',
      query: {'unregistered': 1},
    ) as Map<String, dynamic>;
    return (data['data'] as List<dynamic>)
        .map((l) => Lease.fromJson(l as Map<String, dynamic>))
        .toList();
  }

  /// The written lease as a PDF: language is am, en or both.
  Future<String> downloadAgreement(int leaseId, String language) async {
    final bytes = await _api.getBytes(
      '/leases/$leaseId/agreement',
      query: {'language': language},
    );
    final dir = await getTemporaryDirectory();
    final file = File('${dir.path}/lease-agreement-$leaseId-$language.pdf');
    await file.writeAsBytes(bytes, flush: true);
    return file.path;
  }

  Lease _lease(dynamic data) => Lease.fromJson(
    (data as Map<String, dynamic>)['data'] as Map<String, dynamic>,
  );

  Future<Lease> setExtraTerms(int leaseId, String? terms) async => _lease(
    await _api.put(
      '/leases/$leaseId/extra-terms',
      data: {
        'extra_terms': (terms ?? '').trim().isEmpty ? null : terms!.trim(),
      },
    ),
  );

  Future<Lease> recordRegistration(
    int leaseId, {
    required DateTime registeredAt,
    String? number,
    String? office,
  }) async => _lease(
    await _api.put(
      '/leases/$leaseId/registration',
      data: {
        'registered_at': ymd(registeredAt),
        'registration_number': (number ?? '').trim().isEmpty
            ? null
            : number!.trim(),
        'registration_office': (office ?? '').trim().isEmpty
            ? null
            : office!.trim(),
      },
    ),
  );

  Future<Lease> clearRegistration(int leaseId) async =>
      _lease(await _api.delete('/leases/$leaseId/registration'));

  /// A photo of a page of the signed agreement.
  Future<Lease> addDocument(int leaseId, String path) async => _lease(
    await _api.post(
      '/leases/$leaseId/documents',
      data: FormData.fromMap({'photo': await MultipartFile.fromFile(path)}),
    ),
  );

  Future<RenewalCheck> renewalCheck(int leaseId) async {
    final data = await _api.get(
      '/leases/$leaseId/renewal-check',
    ) as Map<String, dynamic>;
    return RenewalCheck.fromJson(data['data'] as Map<String, dynamic>);
  }

  /// Extends the lease; a rent change applies from the day after the old end.
  Future<LeaseRenewal> renew(
    int leaseId, {
    required DateTime newEndDate,
    required int newRent,
    bool notifyTenant = true,
  }) async {
    final data = await _api.post(
      '/leases/$leaseId/renew',
      data: {
        'new_end_date': ymd(newEndDate),
        'new_rent': newRent,
        'notify_tenant': notifyTenant,
      },
    ) as Map<String, dynamic>;
    return LeaseRenewal.fromJson(data['data'] as Map<String, dynamic>);
  }

  /// The renewal addendum PDF, saved to a temporary file for sharing.
  Future<String> downloadAddendum(int renewalId) async {
    final bytes = await _api.getBytes('/lease-renewals/$renewalId/addendum');
    final dir = await getTemporaryDirectory();
    final file = File('${dir.path}/lease-renewal-$renewalId.pdf');
    await file.writeAsBytes(bytes, flush: true);
    return file.path;
  }

  /// Texts the tenant their page link.
  Future<void> sendPortalLink(int leaseId) =>
      _api.post('/leases/$leaseId/portal-link/send');

  /// Replaces the tenant page link; the old one stops working.
  Future<void> resetPortalLink(int leaseId) =>
      _api.post('/leases/$leaseId/portal-link/reset');

  Future<Lease> end(int leaseId, {required DateTime endedOn}) async {
    final data = await _api.post(
      '/leases/$leaseId/end',
      data: {'ended_on': ymd(endedOn)},
    ) as Map<String, dynamic>;
    return Lease.fromJson(data['data'] as Map<String, dynamic>);
  }

  /// [status] is one of due, partial, paid, late or unpaid.
  Future<List<Charge>> charges({
    String? period,
    String? status,
    int? leaseId,
  }) async {
    final data = await _api.get(
      '/charges',
      query: {'period': ?period, 'status': ?status, 'lease_id': ?leaseId},
    ) as Map<String, dynamic>;
    return (data['data'] as List<dynamic>)
        .map((c) => Charge.fromJson(c as Map<String, dynamic>))
        .toList();
  }
}

final leasesRepositoryProvider = Provider<LeasesRepository>(
  (ref) => LeasesRepository(ref.watch(apiClientProvider)),
);

/// Cap and minimum term; falls back to known values if offline.
final rentRulesProvider = FutureProvider<RentRules>((ref) async {
  try {
    return await ref.watch(leasesRepositoryProvider).rules();
  } catch (_) {
    return RentRules.fallback;
  }
});

final leaseProvider = FutureProvider.autoDispose.family<Lease, int>(
  (ref, id) => ref.watch(leasesRepositoryProvider).get(id),
);

final leaseChargesProvider = FutureProvider.autoDispose
    .family<List<Charge>, int>(
      (ref, leaseId) =>
          ref.watch(leasesRepositoryProvider).charges(leaseId: leaseId),
    );

final endingLeasesProvider = FutureProvider.autoDispose<List<Lease>>(
  (ref) => ref.watch(leasesRepositoryProvider).ending(),
);

final unregisteredLeasesProvider = FutureProvider.autoDispose<List<Lease>>(
  (ref) => ref.watch(leasesRepositoryProvider).unregistered(),
);
