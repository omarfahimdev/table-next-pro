import 'business.dart';
import '../../../../core/l10n/app_l10n.dart';

/// Restaurant-side permissions and quotas, set by the platform super admin.
///
/// A super admin is never limited: they can always edit the layout / menu and
/// see every floor, so they can fix a restaurant even when its plan is capped.
class BusinessAccess {
  const BusinessAccess({this.business, this.isSuperAdmin = false});

  final Business? business;
  final bool isSuperAdmin;

  /// Floor plan editing is allowed for restaurant staff.
  bool get canEditLayout =>
      isSuperAdmin || (business?.ownerCanEditLayout ?? true);

  /// Maximum floors the restaurant may add / access. 0 = unlimited.
  int get maxFloors => isSuperAdmin ? 0 : (business?.maxFloors ?? 0);

  bool canAddFloor(int currentFloors) =>
      maxFloors == 0 || currentFloors < maxFloors;

  /// Menu editing is allowed for restaurant staff.
  bool get canManageMenu =>
      isSuperAdmin || (business?.ownerCanManageMenu ?? true);

  /// Maximum menu categories. 0 = unlimited.
  int get maxMenuCategories =>
      isSuperAdmin ? 0 : (business?.maxMenuCategories ?? 0);

  bool canAddCategory(int currentCategories) =>
      maxMenuCategories == 0 || currentCategories < maxMenuCategories;

  /// Maximum menu items. 0 = unlimited.
  int get maxMenuItems => isSuperAdmin ? 0 : (business?.maxMenuItems ?? 0);

  bool canAddItem(int currentItems) =>
      maxMenuItems == 0 || currentItems < maxMenuItems;

  /// Maximum customer records. 0 = unlimited.
  int get maxCustomers => isSuperAdmin ? 0 : (business?.maxCustomers ?? 0);

  bool canAddCustomer(int currentCustomers) =>
      maxCustomers == 0 || currentCustomers < maxCustomers;

  /// Whether the owner may see and run the customer search-index rebuild.
  bool get canRebuildCustomerIndex =>
      isSuperAdmin || (business?.ownerCanRebuildCustomerIndex ?? true);

  String get floorLimitLabel => maxFloors == 0 ? appL10n.unlimited : '$maxFloors';
  String get categoryLimitLabel =>
      maxMenuCategories == 0 ? appL10n.unlimited : '$maxMenuCategories';
  String get itemLimitLabel =>
      maxMenuItems == 0 ? appL10n.unlimited : '$maxMenuItems';
  String get customerLimitLabel =>
      maxCustomers == 0 ? appL10n.unlimited : '$maxCustomers';
}
