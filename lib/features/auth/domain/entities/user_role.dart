import '../../../../core/l10n/app_l10n.dart';

/// Fine grained capabilities checked by the UI and controllers.
enum Permission {
  manageBusiness,
  manageStaff,
  editFloorPlan,
  manageReservations,
  manageCustomers,
  deleteCustomers,
  manageMenu,
  takeOrders,
  settleBills,
  voidBills,
  viewReports,
  viewLogs,
}

/// Staff roles. Each role maps to a fixed set of [Permission]s.
enum UserRole {
  owner,
  manager,
  host,
  cashier,
  waiter,

  /// Platform owner. Not tied to a single business; manages every restaurant
  /// and can open any of them. Never assignable from the staff screen.
  superAdmin;

  /// Localized display name.
  String get label => switch (this) {
    UserRole.owner => appL10n.owner,
    UserRole.manager => appL10n.manager,
    UserRole.host => appL10n.host,
    UserRole.cashier => appL10n.cashier,
    UserRole.waiter => appL10n.waiter,
    UserRole.superAdmin => appL10n.superAdmin2,
  };

  bool get isSuperAdmin => this == UserRole.superAdmin;

  Set<Permission> get permissions => switch (this) {
    UserRole.superAdmin => Permission.values.toSet(),
    UserRole.owner =>
      Permission.values.where((p) => p != Permission.viewLogs).toSet(),
    UserRole.manager =>
      Permission.values.where((p) => p != Permission.viewLogs).toSet(),
    UserRole.host => {
      Permission.manageReservations,
      Permission.manageCustomers,
      Permission.takeOrders,
    },
    UserRole.cashier => {
      Permission.manageReservations,
      Permission.manageCustomers,
      Permission.takeOrders,
      Permission.settleBills,
      Permission.viewReports,
    },
    UserRole.waiter => {Permission.takeOrders, Permission.manageReservations},
  };

  bool can(Permission permission) => permissions.contains(permission);

  String get description => switch (this) {
    UserRole.superAdmin => appL10n.platformOwnerAllRestaurantsAndAll,
    UserRole.owner => appL10n.fullAccessExceptPlatformDiagnostics,
    UserRole.manager => appL10n.everythingExceptDiagnostics,
    UserRole.host => appL10n.reservationsCustomersAndOpeningTables,
    UserRole.cashier => appL10n.billingPaymentsReservationsAndReports,
    UserRole.waiter => appL10n.takingOrdersAndReservations,
  };
}
