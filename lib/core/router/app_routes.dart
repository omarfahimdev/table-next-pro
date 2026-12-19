/// Route paths used across the app.
abstract final class AppRoutes {
  static const String splash = '/splash';
  static const String activate = '/activate';
  static const String lock = '/lock';

  // Platform super admin
  static const String admin = '/admin';
  static const String adminNewRestaurant = '/admin/new';

  /// Settings hub for one restaurant (super admin).
  static String adminRestaurantSettings(String businessId) =>
      '/admin/restaurants/$businessId/settings';

  /// Data & backup tools for one restaurant (super admin).
  static String adminRestaurantData(String businessId) =>
      '/admin/restaurants/$businessId/data';

  static const String dashboard = '/';

  /// Where signed-in users land: the reservations workspace.
  static const String home = reservations;
  /// Legacy path; redirects to the reservations workspace's floor view.
  static const String floor = '/floor';
  static const String floorEditor = '/floor-editor';
  static const String reservations = '/reservations';
  static const String newReservation = '/reservations/new';
  static const String customers = '/customers';
  static const String billing = '/billing';
  static const String menu = '/menu';
  static const String settings = '/settings';
  static const String businessProfile = '/settings/business';
  static const String staff = '/settings/staff';
  static const String logs = '/settings/logs';

  static String reservation(String id) => '$reservations/$id';
  static String customer(String id) => '$customers/$id';
  static String bill(String id) => '$billing/$id';

  static String newReservationWith({
    String? tableId,
    DateTime? date,
    String? customerId,
  }) {
    final params = <String, String>{
      'table': ?tableId,
      if (date != null) 'date': date.toIso8601String(),
      'customer': ?customerId,
    };
    return Uri(
      path: newReservation,
      queryParameters: params.isEmpty ? null : params,
    ).toString();
  }

  static const Set<String> publicRoutes = {activate};

  static bool isAdminRoute(String location) =>
      location == admin || location.startsWith('$admin/');
}
