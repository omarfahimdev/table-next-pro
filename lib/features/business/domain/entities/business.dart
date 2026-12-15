import 'package:freezed_annotation/freezed_annotation.dart';

part 'business.freezed.dart';

/// A restaurant (tenant). Every piece of operational data lives under
/// `businesses/{id}` in Firestore.
@freezed
abstract class Business with _$Business {
  const Business._();

  const factory Business({
    required String id,
    required String name,
    @Default('') String phone,
    @Default('') String email,
    @Default('') String address,
    @Default('USD') String currencyCode,
    @Default('\$') String currencySymbol,

    // ISO 3166-1 alpha-2 country; empty on restaurants saved before countries
    // were stored (see PhoneRegions.forBusiness).
    @Default('') String countryCode,

    /// VAT / tax percentage applied to bills (e.g. 5 = 5%).
    @Default(0.0) double taxRate,

    /// Service charge percentage applied to bills.
    @Default(0.0) double serviceChargeRate,

    /// Default reservation length in minutes.
    @Default(90) int defaultReservationMinutes,

    /// Opening / closing hour (0-24) used to build time slots.
    @Default(10) int openingHour,
    @Default(23) int closingHour,
    @Default('Thank you for dining with us!') String billFooter,
    @Default(true) bool active,

    // ---------------------------------------------------------------------
    // Restaurant-side access & quotas, controlled by the platform super admin.
    // A limit of 0 means unlimited.
    // ---------------------------------------------------------------------

    /// Whether restaurant staff may open the floor plan editor.
    @Default(true) bool ownerCanEditLayout,
    @Default(0) int maxFloors,

    /// Whether restaurant staff may add / edit menu categories and items.
    @Default(true) bool ownerCanManageMenu,
    @Default(0) int maxMenuCategories,
    @Default(0) int maxMenuItems,

    /// Maximum number of customer records. 0 = unlimited.
    @Default(0) int maxCustomers,

    /// Whether the owner may see and run "Rebuild customer search index".
    @Default(true) bool ownerCanRebuildCustomerIndex,

    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _Business;

  String money(num value) {
    final fixed = value.toStringAsFixed(2);
    final parts = fixed.split('.');
    final whole = parts[0].replaceAllMapped(
      RegExp(r'(\d)(?=(\d{3})+(?!\d))'),
      (m) => '${m[1]},',
    );
    return '$currencySymbol$whole.${parts[1]}';
  }
}
