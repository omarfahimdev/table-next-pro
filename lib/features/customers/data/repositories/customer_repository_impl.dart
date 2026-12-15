import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/config/app_config.dart';
import '../../../../core/domain/page_result.dart';
import '../../../../core/errors/app_exception.dart';
import '../../../../core/services/firebase_providers.dart';
import '../../../../core/utils/phone_utils.dart';
import '../../../auth/presentation/controllers/business_region_provider.dart';
import '../../../auth/presentation/controllers/session_controller.dart';
import '../../domain/entities/customer.dart';
import '../../domain/repositories/customer_repository.dart';
import '../datasources/customer_maintenance_data_source.dart';
import '../datasources/customer_remote_data_source.dart';
import '../models/customer_model.dart';
import '../../../../core/l10n/app_l10n.dart';

part 'customer_repository_impl.g.dart';

class CustomerRepositoryImpl implements CustomerRepository {
  CustomerRepositoryImpl(this._remote, {required this._defaultRegion});

  final CustomerRemoteDataSource _remote;

  /// Country that numbers typed without a `+` are read as.
  final String _defaultRegion;

  @override
  Future<PageResult<Customer>> fetchPage({
    required int limit,
    Object? cursor,
  }) async {
    final page = await _remote.fetchPage(limit: limit, cursor: cursor);
    return PageResult(
      items: page.items.map((m) => m.toEntity()).toList(),
      cursor: page.cursor,
      hasMore: page.hasMore,
    );
  }

  @override
  Future<List<Customer>> search(
    String query, {
    int limit = AppConfig.searchResultLimit,
    String? region,
  }) async {
    final q = query.trim();
    if (q.isEmpty) return const [];
    final List<CustomerModel> results;
    if (PhoneUtils.looksLikePhone(q)) {
      final keys = PhoneUtils.searchKeys(q, region: region ?? _defaultRegion);
      if (keys.isEmpty) return const [];
      // One query per key: the E.164 key, plus the legacy local-format key
      // for Bangladeshi numbers saved before multi-country support.
      final seen = <String>{};
      final merged = <CustomerModel>[];
      for (final key in keys) {
        final hits = await _remote.prefixSearch(
          field: 'phoneNormalized',
          prefix: key,
          limit: limit,
        );
        merged.addAll(hits.where((m) => seen.add(m.id)));
      }
      results = merged.take(limit).toList();
    } else {
      results = await _remote.prefixSearch(
        field: 'nameLower',
        prefix: q.toLowerCase(),
        limit: limit,
      );
    }
    return results.map((m) => m.toEntity()).toList();
  }

  @override
  Future<Customer?> getById(String id) async =>
      (await _remote.fetchById(id))?.toEntity();

  @override
  Stream<Customer?> watchById(String id) =>
      _remote.watchById(id).map((m) => m?.toEntity());

  @override
  Future<Customer?> findByPhone(String phone) async {
    final keys = PhoneUtils.lookupKeys(phone, region: _defaultRegion);
    if (keys.isEmpty) return null;
    return (await _remote.findByPhoneKeys(keys))?.toEntity();
  }

  @override
  Future<int> count() => _remote.count();

  void _validate(Customer c) {
    if (c.name.trim().isEmpty) {
      throw ValidationException(appL10n.customerNameIsRequired);
    }
    if (!PhoneUtils.isValid(c.phone, region: _defaultRegion)) {
      throw ValidationException(appL10n.enterAValidPhoneNumber);
    }
  }

  /// [c] with its phone rewritten as E.164, the stored format.
  Customer _canonical(Customer c) => c.copyWith(
    phone: PhoneUtils.toE164(c.phone, region: _defaultRegion) ?? c.phone,
  );

  @override
  Future<Customer> create(Customer customer) async {
    _validate(customer);
    final canonical = _canonical(customer);
    final existing = await findByPhone(canonical.phone);
    if (existing != null) {
      throw ConflictException(
        appL10n.aCustomerWithThisPhoneAlready(existing.name),
      );
    }
    final id = canonical.id.isEmpty ? _remote.newId() : canonical.id;
    final now = DateTime.now();
    final entity = canonical.copyWith(id: id, createdAt: now, updatedAt: now);
    await _remote.create(CustomerModel.fromEntity(entity));
    return entity;
  }

  @override
  Future<void> update(Customer customer) async {
    _validate(customer);
    final canonical = _canonical(customer);
    final existing = await findByPhone(canonical.phone);
    if (existing != null && existing.id != canonical.id) {
      throw ConflictException(appL10n.phoneAlreadyBelongsTo(existing.name));
    }
    await _remote.update(CustomerModel.fromEntity(canonical));
  }

  @override
  Future<void> delete(String id) => _remote.delete(id);

  @override
  Future<Customer> upsertByPhone({
    required String name,
    required String phone,
    String email = '',
  }) async {
    final existing = await findByPhone(phone);
    if (existing != null) {
      // Fill in missing details without overwriting what staff entered.
      final needsUpdate =
          (existing.email.isEmpty && email.trim().isNotEmpty) ||
          (existing.name.trim().isEmpty && name.trim().isNotEmpty);
      if (needsUpdate) {
        final updated = existing.copyWith(
          email: existing.email.isEmpty ? email.trim() : existing.email,
          name: existing.name.trim().isEmpty ? name.trim() : existing.name,
        );
        await update(updated);
        return updated;
      }
      return existing;
    }
    return create(Customer(id: '', name: name, phone: phone, email: email));
  }
}

@Riverpod(keepAlive: true)
CustomerRepository customerRepository(Ref ref) => CustomerRepositoryImpl(
  CustomerRemoteDataSource(
    ref.watch(firestoreProvider),
    ref.watch(requireBusinessIdProvider),
  ),
  defaultRegion: ref.watch(defaultPhoneRegionProvider),
);

@riverpod
CustomerMaintenanceDataSource customerMaintenance(Ref ref) =>
    CustomerMaintenanceDataSource(
      ref.watch(firestoreProvider),
      ref.watch(requireBusinessIdProvider),
      defaultRegion: ref.watch(defaultPhoneRegionProvider),
    );
