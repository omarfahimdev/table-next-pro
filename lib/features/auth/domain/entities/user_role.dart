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
  owner('Owner'),
  manager('Manager'),
  host('Host'),
  cashier('Cashier'),
  waiter('Waiter'),

  /// Platform owner. Not tied to a single business; manages every restaurant
  /// and can open any of them. Never assignable from the staff screen.
  superAdmin('Super Admin');

  const UserRole(this.label);

  final String label;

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
    UserRole.superAdmin => 'Platform owner: all restaurants and all settings',
    UserRole.owner => 'Full access except platform diagnostics',
    UserRole.manager => 'Everything except diagnostics',
    UserRole.host => 'Reservations, customers and opening tables',
    UserRole.cashier => 'Billing, payments, reservations and reports',
    UserRole.waiter => 'Taking orders and reservations',
  };
}
