import 'package:flutter_test/flutter_test.dart';
import 'package:table_next_pro/app/shell/nav_destinations.dart';
import 'package:table_next_pro/core/router/app_routes.dart';

String _pathAt(String location) =>
    NavDestination.all[NavDestination.indexOf(location)].path;

void main() {
  test('reservations lead the navigation and the floor is not a destination', () {
    expect(NavDestination.all.first.path, AppRoutes.reservations);
    expect(
      NavDestination.all.map((d) => d.path),
      isNot(contains(AppRoutes.floor)),
    );
  });

  test('sub-routes resolve to their parent destination', () {
    expect(_pathAt('/reservations/new'), AppRoutes.reservations);
    expect(_pathAt('/reservations/abc'), AppRoutes.reservations);
    expect(_pathAt('/'), AppRoutes.dashboard);
  });

  test('home is the reservations workspace', () {
    expect(AppRoutes.home, AppRoutes.reservations);
  });
}
