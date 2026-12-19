// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get more => 'More';

  @override
  String get lock => 'Lock';

  @override
  String get superAdmin => 'Super admin';

  @override
  String superAdminViewing(Object businessName) {
    return 'Super admin · viewing $businessName';
  }

  @override
  String get allRestaurants => 'All restaurants';

  @override
  String get lockScreen => 'Lock screen';

  @override
  String get dashboard => 'Dashboard';

  @override
  String get floor => 'Floor';

  @override
  String get reservations => 'Reservations';

  @override
  String get billing => 'Billing';

  @override
  String get customers => 'Customers';

  @override
  String get menu => 'Menu';

  @override
  String get settings => 'Settings';

  @override
  String get youAppearToBeOfflineChanges =>
      'You appear to be offline. Changes will sync when the connection is back.';

  @override
  String get theRequestedRecordWasNotFound =>
      'The requested record was not found.';

  @override
  String get youDoNotHavePermissionTo =>
      'You do not have permission to perform this action.';

  @override
  String get invalidCredentials => 'Invalid credentials.';

  @override
  String get somethingWentWrongPleaseTryAgain =>
      'Something went wrong. Please try again.';

  @override
  String get thisRecordAlreadyExists => 'This record already exists.';

  @override
  String get theDatabaseRejectedTheRequestFailed =>
      'The database rejected the request (failed precondition).';

  @override
  String aDatabaseErrorOccurred(Object code) {
    return 'A database error occurred ($code).';
  }

  @override
  String get unknownError => 'Unknown error';

  @override
  String pinMustBeDigits(Object pinLength) {
    return 'PIN must be $pinLength digits';
  }

  @override
  String get pinCannotBeTheSameDigit => 'PIN cannot be the same digit repeated';

  @override
  String get pinCannotBeASimpleSequence => 'PIN cannot be a simple sequence';

  @override
  String get clear => 'Clear';

  @override
  String get close => 'Close';

  @override
  String get confirm => 'Confirm';

  @override
  String get cancel => 'Cancel';

  @override
  String get save => 'Save';

  @override
  String get offlineModeChangesAreSavedOn =>
      'Offline mode — changes are saved on this device and will sync automatically.';

  @override
  String get youAreOffline => 'You are offline';

  @override
  String get somethingWentWrong => 'Something went wrong';

  @override
  String get tryAgain => 'Try again';

  @override
  String get noOwnerAccountWasFoundFor =>
      'No owner account was found for this restaurant.';

  @override
  String suspend(Object businessName) {
    return 'Suspend $businessName?';
  }

  @override
  String get staffAtThisRestaurantWillNot =>
      'Staff at this restaurant will not be able to unlock their device until it is enabled again. No data is deleted.';

  @override
  String get suspend2 => 'Suspend';

  @override
  String accessUpdatedFor(Object businessName) {
    return 'Access updated for $businessName';
  }

  @override
  String get ownerPinUpdated => 'Owner PIN updated';

  @override
  String get changeMyPin => 'Change my PIN';

  @override
  String get thisIsThePinYouUse =>
      'This is the PIN you use to unlock this super admin device.';

  @override
  String get updatePin => 'Update PIN';

  @override
  String get superAdminPinUpdated => 'Super admin PIN updated';

  @override
  String get signOutOfThePlatform => 'Sign out of the platform?';

  @override
  String get thisDeviceWillBeUnlinkedFrom =>
      'This device will be unlinked from your super admin account. You can sign in again with your username and PIN.';

  @override
  String get signOut => 'Sign out';

  @override
  String get restaurants => 'Restaurants';

  @override
  String get platformAdministration => 'Platform administration';

  @override
  String signedInAsSuperAdmin(Object userName) {
    return 'Signed in as $userName · Super Admin';
  }

  @override
  String get newRestaurant => 'New restaurant';

  @override
  String get searchByNamePhoneOrAddress => 'Search by name, phone or address';

  @override
  String noRestaurantMatches(Object query) {
    return 'No restaurant matches \"$query\".';
  }

  @override
  String get active => 'Active';

  @override
  String get suspended => 'Suspended';

  @override
  String get openDashboard => 'Open dashboard';

  @override
  String get accessLimits => 'Access & limits';

  @override
  String get resetOwnerPin => 'Reset owner PIN';

  @override
  String get noRestaurantsYet => 'No restaurants yet';

  @override
  String get createTheFirstRestaurantAndIts =>
      'Create the first restaurant and its owner account.';

  @override
  String get couldNotLoadRestaurants => 'Could not load restaurants';

  @override
  String get retry => 'Retry';

  @override
  String aNewPinForTheOwner(Object restaurantName) {
    return 'A new PIN for the owner of $restaurantName. They can use it to unlock their device immediately.';
  }

  @override
  String get resetPin => 'Reset PIN';

  @override
  String get newPin => 'New PIN';

  @override
  String get confirmPin => 'Confirm PIN';

  @override
  String get pinsDoNotMatch => 'PINs do not match';

  @override
  String theseLimitsApplyToTheRestaurant(Object businessName) {
    return '$businessName · these limits apply to the restaurant owner and staff. Super admins are never limited.';
  }

  @override
  String get floorPlan => 'Floor plan';

  @override
  String get allowFloorPlanEditing => 'Allow floor plan editing';

  @override
  String get turnOffToMakeTheLayout =>
      'Turn off to make the layout read-only for this restaurant.';

  @override
  String get maximumFloors => 'Maximum floors';

  @override
  String get eG2 => 'e.g. 2';

  @override
  String get includesAddingAndAccessingFloors =>
      'Includes adding and accessing floors.';

  @override
  String get allowMenuEditing => 'Allow menu editing';

  @override
  String get turnOffToMakeCategoriesAnd =>
      'Turn off to make categories and items read-only.';

  @override
  String get maxCategories => 'Max categories';

  @override
  String get eG10 => 'e.g. 10';

  @override
  String get maxItems => 'Max items';

  @override
  String get eG120 => 'e.g. 120';

  @override
  String get maximumCustomers => 'Maximum customers';

  @override
  String get eG500 => 'e.g. 500';

  @override
  String get blocksManuallyAddingCustomersOnceThe =>
      'Blocks manually adding customers once the limit is reached.';

  @override
  String get showRebuildCustomerSearchIndex =>
      'Show “Rebuild customer search index”';

  @override
  String get ifOffOnlyASuperAdmin =>
      'If off, only a super admin can rebuild the search index. Diagnostics & logs are always super-admin only.';

  @override
  String get leaveEmptyForUnlimited => 'Leave empty for unlimited';

  @override
  String get incorrectUsernameOrPin => 'Incorrect username or PIN.';

  @override
  String get incorrectPin => 'Incorrect PIN.';

  @override
  String get usernameMustBeAtLeast3 =>
      'Username must be at least 3 characters.';

  @override
  String get thisUsernameIsAlreadyTaken => 'This username is already taken.';

  @override
  String get thisPinIsAlreadyUsedBy =>
      'This PIN is already used by another staff member. Choose a different PIN.';

  @override
  String get owner => 'Owner';

  @override
  String get manager => 'Manager';

  @override
  String get host => 'Host';

  @override
  String get cashier => 'Cashier';

  @override
  String get waiter => 'Waiter';

  @override
  String get superAdmin2 => 'Super Admin';

  @override
  String get platformOwnerAllRestaurantsAndAll =>
      'Platform owner: all restaurants and all settings';

  @override
  String get fullAccessExceptPlatformDiagnostics =>
      'Full access except platform diagnostics';

  @override
  String get everythingExceptDiagnostics => 'Everything except diagnostics';

  @override
  String get reservationsCustomersAndOpeningTables =>
      'Reservations, customers and opening tables';

  @override
  String get billingPaymentsReservationsAndReports =>
      'Billing, payments, reservations and reports';

  @override
  String get takingOrdersAndReservations => 'Taking orders and reservations';

  @override
  String get thisBusinessAccountIsInactivePlease =>
      'This business account is inactive. Please contact support.';

  @override
  String get deviceIsNotActivated => 'Device is not activated.';

  @override
  String get invalidProvisioningCode => 'Invalid provisioning code.';

  @override
  String get provisioningIsDisabled => 'Provisioning is disabled.';

  @override
  String tooManyAttemptsTryAgainIn(Object value) {
    return 'Too many attempts. Try again in ${value}s.';
  }

  @override
  String get activateThisDevice => 'Activate this device';

  @override
  String get signInWithYourUsernameAnd =>
      'Sign in with your username and PIN. Staff link this device to their restaurant; super admins get the platform dashboard.';

  @override
  String get username => 'Username';

  @override
  String get enterYourUsername => 'Enter your username';

  @override
  String get pin => 'PIN';

  @override
  String get activateDevice => 'Activate device';

  @override
  String createdTheOwnerCanActivateTheir(Object businessName) {
    return '$businessName created. The owner can activate their device now.';
  }

  @override
  String get requiredLabel => 'Required';

  @override
  String get addANewRestaurant => 'Add a new\nrestaurant.';

  @override
  String get openYourRestaurant => 'Open your\nrestaurant.';

  @override
  String get createTheRestaurantWorkspaceAndIts =>
      'Create the restaurant workspace and its owner account. The owner signs in on their own device with the username and PIN you set.';

  @override
  String get createTheBusinessWorkspaceAndThe =>
      'Create the business workspace and the owner account. You can add staff, tables and menu afterwards.';

  @override
  String get authorisation => 'Authorisation';

  @override
  String get provisioningCode => 'Provisioning code';

  @override
  String get restaurant => 'Restaurant';

  @override
  String get restaurantName => 'Restaurant name';

  @override
  String get phone => 'Phone';

  @override
  String get address => 'Address';

  @override
  String get currencyCode => 'Currency code';

  @override
  String get symbol => 'Symbol';

  @override
  String get vatTax => 'VAT / Tax %';

  @override
  String get serviceCharge => 'Service charge %';

  @override
  String get ownerAccount => 'Owner account';

  @override
  String get fullName => 'Full name';

  @override
  String get usedOncePerDeviceToActivate =>
      'Used once per device to activate it';

  @override
  String get atLeast3Characters => 'At least 3 characters';

  @override
  String get createRestaurant => 'Create restaurant';

  @override
  String superAdminEnterYourDigitPin(Object pinLength) {
    return 'Super admin · Enter your $pinLength-digit PIN';
  }

  @override
  String enterYourDigitPin(Object pinLength) {
    return 'Enter your $pinLength-digit PIN';
  }

  @override
  String get staffPins => 'Staff & PINs';

  @override
  String get addStaff => 'Add staff';

  @override
  String get restricted => 'Restricted';

  @override
  String get onlyOwnersAndManagersCanManage =>
      'Only owners and managers can manage staff.';

  @override
  String get noStaffYet => 'No staff yet';

  @override
  String get addYourTeamSoEveryoneCan =>
      'Add your team so everyone can unlock with their own PIN.';

  @override
  String get you => 'You';

  @override
  String get disabled => 'Disabled';

  @override
  String lastIn(Object value) {
    return 'Last in $value';
  }

  @override
  String disable(Object firstName) {
    return 'Disable $firstName?';
  }

  @override
  String get theyWillNoLongerBeAble =>
      'They will no longer be able to unlock the app with their PIN.';

  @override
  String get disable2 => 'Disable';

  @override
  String get runYourFloorWithConfidence => 'Run your floor\nwith confidence.';

  @override
  String get reservationsLiveTableStatusCustomersAnd =>
      'Reservations, live table status, customers and billing — in sync across every device.';

  @override
  String get floorPlans => 'Floor plans';

  @override
  String get realtimeSync => 'Realtime sync';

  @override
  String get onlyAnOwnerCanAssignThe =>
      'Only an owner can assign the Owner role.';

  @override
  String get staffMemberUpdated => 'Staff member updated';

  @override
  String get staffMemberAdded => 'Staff member added';

  @override
  String get editStaffMember => 'Edit staff member';

  @override
  String get addStaffMember => 'Add staff member';

  @override
  String get eachStaffMemberUnlocksTheApp =>
      'Each staff member unlocks the app with their own PIN';

  @override
  String get uniqueAcrossAllRestaurantsUsedTo =>
      'Unique across all restaurants; used to activate devices';

  @override
  String get phoneOptional => 'Phone (optional)';

  @override
  String get role => 'Role';

  @override
  String get newPinLeaveEmptyToKeep => 'New PIN (leave empty to keep)';

  @override
  String get thisBillIsAlreadyClosed => 'This bill is already closed.';

  @override
  String get addAtLeastOneItem => 'Add at least one item.';

  @override
  String get paymentsDoNotCoverTheBill =>
      'Payments do not cover the bill total.';

  @override
  String get onlyOpenBillsCanBeVoided => 'Only open bills can be voided.';

  @override
  String get open => 'Open';

  @override
  String get paid => 'Paid';

  @override
  String get voidLabel => 'Void';

  @override
  String get dineIn => 'Dine-in';

  @override
  String get takeaway => 'Takeaway';

  @override
  String get delivery => 'Delivery';

  @override
  String get cash => 'Cash';

  @override
  String get card => 'Card';

  @override
  String get mobileBanking => 'Mobile banking';

  @override
  String get other => 'Other';

  @override
  String get sessionExpiredUnlockAgain => 'Session expired. Unlock again.';

  @override
  String get selectAtLeastOneTableFor =>
      'Select at least one table for dine-in.';

  @override
  String get addItemsBeforeTakingPayment => 'Add items before taking payment.';

  @override
  String paymentComplete(Object value) {
    return 'Payment complete · $value';
  }

  @override
  String get printReceipt => 'Print receipt?';

  @override
  String billHasBeenSettled(Object billNumber) {
    return 'Bill #$billNumber has been settled.';
  }

  @override
  String get print => 'Print';

  @override
  String get notNow => 'Not now';

  @override
  String get discountCannotExceed100 => 'Discount cannot exceed 100%';

  @override
  String noteFor(Object itemName) {
    return 'Note for $itemName';
  }

  @override
  String get eGNoOnionExtraSpicy => 'e.g. no onion, extra spicy';

  @override
  String voidBill(Object billNumber) {
    return 'Void bill #$billNumber?';
  }

  @override
  String get reason => 'Reason';

  @override
  String get voidBill2 => 'Void bill';

  @override
  String get pleaseGiveAReason => 'Please give a reason';

  @override
  String get billVoided => 'Bill voided';

  @override
  String get billNotFound => 'Bill not found';

  @override
  String bill(Object billNumber) {
    return 'Bill #$billNumber';
  }

  @override
  String get sharePdf => 'Share PDF';

  @override
  String ticket(Object itemCount) {
    return 'Ticket ($itemCount)';
  }

  @override
  String get discount => 'Discount';

  @override
  String get percent => 'Percent %';

  @override
  String amount(Object currencySymbol) {
    return 'Amount $currencySymbol';
  }

  @override
  String get percentage => 'Percentage';

  @override
  String get amount2 => 'Amount';

  @override
  String get remove => 'Remove';

  @override
  String get apply => 'Apply';

  @override
  String get searchMenuOrTypeCode => 'Search menu or type code…';

  @override
  String get all => 'All';

  @override
  String get noMenuItems => 'No menu items';

  @override
  String get addItemsInTheMenuSection => 'Add items in the Menu section.';

  @override
  String get soldOut => 'Sold out';

  @override
  String opened(Object value) {
    return 'Opened $value';
  }

  @override
  String get saving => 'Saving…';

  @override
  String get guests => 'Guests';

  @override
  String get noItemsYet => 'No items yet';

  @override
  String get tapMenuItemsToAddThem =>
      'Tap menu items to add them to this bill.';

  @override
  String get subtotal => 'Subtotal';

  @override
  String discount2(Object value) {
    return 'Discount ($value%)';
  }

  @override
  String get add => 'Add';

  @override
  String serviceCharge2(Object value) {
    return 'Service charge ($value%)';
  }

  @override
  String vat(Object value) {
    return 'VAT ($value%)';
  }

  @override
  String get total => 'Total';

  @override
  String paid2(Object methodLabel) {
    return 'Paid · $methodLabel';
  }

  @override
  String voidReason(Object voidReason) {
    return 'Void reason: $voidReason';
  }

  @override
  String get noPermissionToSettle => 'No permission to settle';

  @override
  String pay(Object value) {
    return 'Pay $value';
  }

  @override
  String get printReceipt2 => 'Print receipt';

  @override
  String get newBill => 'New bill';

  @override
  String get history => 'History';

  @override
  String get noOpenBills => 'No open bills';

  @override
  String get startABillFromATable =>
      'Start a bill from a table on the floor, a seated reservation, or here.';

  @override
  String itemsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
    );
    return '$_temp0';
  }

  @override
  String guestsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count guests',
      one: '1 guest',
    );
    return '$_temp0';
  }

  @override
  String msg2(String itemCount, String guests) {
    return '$itemCount · $guests';
  }

  @override
  String get noClosedBills => 'No closed bills';

  @override
  String get settledAndVoidedBillsForThis =>
      'Settled and voided bills for this day appear here.';

  @override
  String get revenue => 'Revenue';

  @override
  String get billsPaid => 'Bills paid';

  @override
  String get avgBill => 'Avg. bill';

  @override
  String get startBill => 'Start bill';

  @override
  String get tables => 'Tables';

  @override
  String get noTablesConfiguredYetUseThe =>
      'No tables configured yet — use the floor plan editor.';

  @override
  String get hasAnOpenBill => 'Has an open bill';

  @override
  String get customerPhoneOptional => 'Customer phone (optional)';

  @override
  String visitsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count visits',
      one: '1 visit',
    );
    return '$_temp0';
  }

  @override
  String msg3(Object customerName, String visitCount) {
    return '$customerName · $visitCount';
  }

  @override
  String get paymentsDoNotCoverTheTotal =>
      'Payments do not cover the total yet.';

  @override
  String get takePayment => 'Take payment';

  @override
  String bill2(Object billNumber, Object title) {
    return 'Bill #$billNumber · $title';
  }

  @override
  String complete(Object value) {
    return 'Complete · $value';
  }

  @override
  String remaining(Object value) {
    return 'Remaining $value';
  }

  @override
  String get amountDue => 'Amount due';

  @override
  String get change => 'Change';

  @override
  String get quickCash => 'Quick cash';

  @override
  String get exact => 'Exact';

  @override
  String get splitPayment => 'Split payment';

  @override
  String get referenceTrxid => 'Reference / TrxID';

  @override
  String get businessNotFound => 'Business not found.';

  @override
  String get unlimited => 'Unlimited';

  @override
  String get restaurantProfileSaved => 'Restaurant profile saved';

  @override
  String get restaurantProfile => 'Restaurant profile';

  @override
  String get onlyOwnersAndManagersCanEdit =>
      'Only owners and managers can edit the restaurant profile.';

  @override
  String get shownOnReceiptsAndTheLock =>
      'Shown on receipts and the lock screen';

  @override
  String get name => 'Name';

  @override
  String get email => 'Email';

  @override
  String get currencyVatAndServiceCharge => 'Currency, VAT and service charge';

  @override
  String get receiptFooter => 'Receipt footer';

  @override
  String get defaultsForNewBookings => 'Defaults for new bookings';

  @override
  String get defaultDuration => 'Default duration';

  @override
  String openingHours0000(Object value, Object value2) {
    return 'Opening hours: $value:00 – $value2:00';
  }

  @override
  String get customerNameIsRequired => 'Customer name is required.';

  @override
  String get enterAValidPhoneNumber => 'Enter a valid phone number.';

  @override
  String aCustomerWithThisPhoneAlready(Object existingName) {
    return 'A customer with this phone already exists ($existingName).';
  }

  @override
  String phoneAlreadyBelongsTo(Object existingName) {
    return 'Phone already belongs to $existingName.';
  }

  @override
  String get customer => 'Customer';

  @override
  String customersCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count customers',
      one: '1 customer',
    );
    return '$_temp0';
  }

  @override
  String thisRestaurantCanHaveAtMost(String maxCustomers) {
    return 'This restaurant can have at most $maxCustomers. Ask the platform admin to raise the limit.';
  }

  @override
  String get addCustomer => 'Add customer';

  @override
  String get selectACustomer => 'Select a customer';

  @override
  String get seeContactDetailsVisitStatsAnd =>
      'See contact details, visit stats and past reservations.';

  @override
  String get recentlyActiveFirst => 'Recently active first';

  @override
  String recentlyActiveFirstMax(Object maxCustomers) {
    return 'Recently active first · max $maxCustomers';
  }

  @override
  String get searchPhoneOrName => 'Search phone or name…';

  @override
  String get noCustomersYet => 'No customers yet';

  @override
  String noMatchFor(Object query) {
    return 'No match for “$query”';
  }

  @override
  String get customersAreCreatedAutomaticallyWithReservations =>
      'Customers are created automatically with reservations, or add one now.';

  @override
  String get searchMatchesTheStartOfA =>
      'Search matches the start of a phone number or name.';

  @override
  String msg4(Object value, String visitCount) {
    return '$value · $visitCount';
  }

  @override
  String get customerNotFound => 'Customer not found';

  @override
  String get thisCustomerMayHaveBeenDeleted =>
      'This customer may have been deleted.';

  @override
  String delete(Object customerName) {
    return 'Delete $customerName?';
  }

  @override
  String get theCustomerProfileIsRemovedPast =>
      'The customer profile is removed. Past reservations and bills are kept.';

  @override
  String get delete2 => 'Delete';

  @override
  String get customerDeleted => 'Customer deleted';

  @override
  String get vip => 'VIP';

  @override
  String get newReservation => 'New reservation';

  @override
  String get call => 'Call';

  @override
  String get edit => 'Edit';

  @override
  String get deleteCustomer => 'Delete customer';

  @override
  String reservationsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count reservations',
      one: '1 reservation',
    );
    return '$_temp0';
  }

  @override
  String frequentNoShowOfConsiderConfirming(
    Object noShowCount,
    String reservationCount,
  ) {
    return 'Frequent no-show: $noShowCount of $reservationCount. Consider confirming by phone.';
  }

  @override
  String get visits => 'Visits';

  @override
  String get totalSpent => 'Total spent';

  @override
  String get avgSpend => 'Avg. spend';

  @override
  String get noShows => 'No-shows';

  @override
  String get lastVisit => 'Last visit';

  @override
  String get preferences => 'Preferences';

  @override
  String birthday(Object value) {
    return 'Birthday · $value';
  }

  @override
  String get reservationHistory => 'Reservation history';

  @override
  String get refresh => 'Refresh';

  @override
  String get noReservationsYet => 'No reservations yet.';

  @override
  String get bills => 'Bills';

  @override
  String get noBillsYet => 'No bills yet.';

  @override
  String get family => 'Family';

  @override
  String get vegetarian => 'Vegetarian';

  @override
  String get customerUpdated => 'Customer updated';

  @override
  String get customerAdded => 'Customer added';

  @override
  String get editCustomer => 'Edit customer';

  @override
  String get newCustomer => 'New customer';

  @override
  String get phoneNumberIsRequiredAndMust =>
      'Phone number is required and must be unique';

  @override
  String get saveCustomer => 'Save customer';

  @override
  String get phone2 => 'Phone *';

  @override
  String get enterAValidPhoneNumber2 => 'Enter a valid phone number';

  @override
  String get fullName2 => 'Full name *';

  @override
  String get invalidEmail => 'Invalid email';

  @override
  String get birthday2 => 'Birthday';

  @override
  String get addBirthday => 'Add birthday';

  @override
  String get vipGuest => 'VIP guest';

  @override
  String get tags => 'Tags';

  @override
  String get custom => 'Custom';

  @override
  String get addTag => 'Add tag';

  @override
  String get notesAllergiesPreferences => 'Notes (allergies, preferences…)';

  @override
  String get goodMorning => 'Good morning';

  @override
  String get goodAfternoon => 'Good afternoon';

  @override
  String get goodEvening => 'Good evening';

  @override
  String get todaySRevenue => 'Today\'s revenue';

  @override
  String billsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bills',
      one: '1 bill',
    );
    return '$_temp0';
  }

  @override
  String avg(String bills, Object value) {
    return '$bills · avg $value';
  }

  @override
  String get reservationsToday => 'Reservations today';

  @override
  String coversCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count covers',
      one: '1 cover',
    );
    return '$_temp0';
  }

  @override
  String expected(String covers) {
    return '$covers expected';
  }

  @override
  String get tablesOccupied => 'Tables occupied';

  @override
  String get setUpYourFloorPlan => 'Set up your floor plan';

  @override
  String freeNow(Object value) {
    return '$value free now';
  }

  @override
  String get openBills => 'Open bills';

  @override
  String get liveFloor => 'Live floor';

  @override
  String get revenueLast7Days => 'Revenue · last 7 days';

  @override
  String get upNext => 'Up next';

  @override
  String get viewAll => 'View all';

  @override
  String get noMoreArrivalsToday => 'No more arrivals today.';

  @override
  String msg5(String partySize, Object tablesLabel) {
    return '$partySize · $tablesLabel';
  }

  @override
  String get lateLabel => 'Late';

  @override
  String get todayAtAGlance => 'Today at a glance';

  @override
  String get guestsServed => 'Guests served';

  @override
  String get discountsGiven => 'Discounts given';

  @override
  String get vatCollected => 'VAT collected';

  @override
  String get cancellationsNoShows => 'Cancellations / no-shows';

  @override
  String get voidedBills => 'Voided bills';

  @override
  String get round => 'Round';

  @override
  String get rectangle => 'Rectangle';

  @override
  String get square => 'Square';

  @override
  String get kitchen => 'Kitchen';

  @override
  String get barCounter => 'Bar counter';

  @override
  String get register => 'Register';

  @override
  String get hostStand => 'Host stand';

  @override
  String get entrance => 'Entrance';

  @override
  String get restroom => 'Restroom';

  @override
  String get stage => 'Stage';

  @override
  String get buffet => 'Buffet';

  @override
  String get storage => 'Storage';

  @override
  String get stairs => 'Stairs';

  @override
  String get wall => 'Wall';

  @override
  String get window => 'Window';

  @override
  String get pillar => 'Pillar';

  @override
  String get plant => 'Plant';

  @override
  String get zoneArea => 'Zone / Area';

  @override
  String get labelIsRequired => 'Label is required';

  @override
  String anotherTableAlreadyUses(Object trimmed) {
    return 'Another table already uses \"$trimmed\"';
  }

  @override
  String get available => 'Available';

  @override
  String get reservedSoon => 'Reserved soon';

  @override
  String get occupied => 'Occupied';

  @override
  String get discardChanges => 'Discard changes?';

  @override
  String get youHaveUnsavedLayoutChangesLeave =>
      'You have unsaved layout changes. Leave without saving?';

  @override
  String get discard => 'Discard';

  @override
  String get floorPlanSaved => 'Floor plan saved';

  @override
  String floorsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count floors',
      one: '1 floor',
    );
    return '$_temp0';
  }

  @override
  String thisRestaurantCanHaveAtMost2(String maxFloors) {
    return 'This restaurant can have at most $maxFloors. Ask the platform admin to raise the limit.';
  }

  @override
  String get newFloorArea => 'New floor / area';

  @override
  String get nameEGRooftop => 'Name (e.g. Rooftop)';

  @override
  String get create => 'Create';

  @override
  String get renameFloor => 'Rename floor';

  @override
  String delete3(Object floorName) {
    return 'Delete \"$floorName\"?';
  }

  @override
  String get allTablesAndStructuresOnThis =>
      'All tables and structures on this floor will be removed. Existing reservations keep their table names.';

  @override
  String get deleteFloor => 'Delete floor';

  @override
  String get floorPlanEditor => 'Floor plan editor';

  @override
  String get floorPlanEditingHasBeenTurned =>
      'Floor plan editing has been turned off for this restaurant by the platform admin.';

  @override
  String get onlyOwnersAndManagersCanEdit2 =>
      'Only owners and managers can edit the floor plan.';

  @override
  String get back => 'Back';

  @override
  String get undoCtrlZ => 'Undo (Ctrl+Z)';

  @override
  String get snapToGridOn => 'Snap to grid: on';

  @override
  String get snapToGridOff => 'Snap to grid: off';

  @override
  String get createYourFirstFloor => 'Create your first floor';

  @override
  String get aFloorIsADiningArea =>
      'A floor is a dining area such as \"Main hall\" or \"Terrace\". Add tables and structures to it.';

  @override
  String thePlatformAdminAllowsAtMost(Object maxFloors) {
    return 'The platform admin allows at most $maxFloors floor(s) for this restaurant.';
  }

  @override
  String get addFloor => 'Add floor';

  @override
  String get floorOptions => 'Floor options';

  @override
  String canvas(Object pLabel) {
    return 'Canvas: $pLabel';
  }

  @override
  String get tapAddToPlaceTablesAnd =>
      'Tap “Add” to place tables and structures';

  @override
  String get pickATableOrStructureFrom =>
      'Pick a table or structure from the left panel';

  @override
  String get selectItem => 'Select item';

  @override
  String edit2(Object selectedLabel) {
    return 'Edit $selectedLabel';
  }

  @override
  String get zoomIn => 'Zoom in';

  @override
  String get zoomOut => 'Zoom out';

  @override
  String get fitToScreen => 'Fit to screen';

  @override
  String availableReservedOccupied(
    Object available,
    Object reserved,
    Object occupied,
  ) {
    return '$available available · $reserved reserved · $occupied occupied';
  }

  @override
  String get editLayout => 'Edit layout';

  @override
  String get reservation => 'Reservation';

  @override
  String get noFloorPlanYet => 'No floor plan yet';

  @override
  String get designYourDiningRoomAddTables =>
      'Design your dining room: add tables with chairs, the kitchen, bar and register.';

  @override
  String get openFloorEditor => 'Open floor editor';

  @override
  String next(Object value) {
    return 'Next $value';
  }

  @override
  String get reserved1h => 'Reserved (< 1h)';

  @override
  String get seatsForNewTable => 'Seats for new table';

  @override
  String get structures => 'Structures';

  @override
  String add2(Object label) {
    return 'Add $label';
  }

  @override
  String get table => 'Table';

  @override
  String get structure => 'Structure';

  @override
  String get tableLabel => 'Table label';

  @override
  String get label => 'Label';

  @override
  String get shape => 'Shape';

  @override
  String get rect => 'Rect';

  @override
  String get chairs => 'Chairs';

  @override
  String get theTableGrowsAutomaticallyWithThe =>
      'The table grows automatically with the number of chairs.';

  @override
  String get orientation => 'Orientation';

  @override
  String get type => 'Type';

  @override
  String get width => 'Width';

  @override
  String get height => 'Height';

  @override
  String get rotate90 => 'Rotate 90°';

  @override
  String get duplicate => 'Duplicate';

  @override
  String positionSize(
    Object value,
    Object value2,
    Object value3,
    Object value4,
  ) {
    return 'Position $value, $value2 · Size $value3×$value4';
  }

  @override
  String get small => 'Small';

  @override
  String get medium => 'Medium';

  @override
  String get large => 'Large';

  @override
  String get extraLarge => 'Extra large';

  @override
  String table2(Object tLabel) {
    return 'Table $tLabel';
  }

  @override
  String seatsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count seats',
      one: '1 seat',
    );
    return '$_temp0';
  }

  @override
  String msg6(String seats, Object tableShapeLabel) {
    return '$seats · $tableShapeLabel';
  }

  @override
  String openedBy(Object value, Object openedByName) {
    return 'Opened $value by $openedByName';
  }

  @override
  String get openBill => 'Open bill';

  @override
  String get arrivingSoon => 'Arriving soon';

  @override
  String get walkIn => 'Walk-in';

  @override
  String get seatWalkInStartBill => 'Seat walk-in & start bill';

  @override
  String get todaySBookings => 'Today\'s bookings';

  @override
  String get noMoreReservationsToday => 'No more reservations today.';

  @override
  String msg7(String partySize, Object statusLabel) {
    return '$partySize · $statusLabel';
  }

  @override
  String get categoryNameIsRequired => 'Category name is required.';

  @override
  String get moveOrDeleteTheItemsIn =>
      'Move or delete the items in this category first.';

  @override
  String get itemNameIsRequired => 'Item name is required.';

  @override
  String get priceCannotBeNegative => 'Price cannot be negative.';

  @override
  String thisRestaurantCanHaveAtMost3(Object maxMenuCategories) {
    return 'This restaurant can have at most $maxMenuCategories menu categories. Ask the platform admin to raise the limit.';
  }

  @override
  String get newCategory => 'New category';

  @override
  String get nameEGStarters => 'Name (e.g. Starters)';

  @override
  String thisRestaurantCanHaveAtMost4(Object maxMenuItems) {
    return 'This restaurant can have at most $maxMenuItems menu items. Ask the platform admin to raise the limit.';
  }

  @override
  String get renameCategory => 'Rename category';

  @override
  String delete4(Object cName) {
    return 'Delete \"$cName\"?';
  }

  @override
  String get onlyEmptyCategoriesCanBeDeleted =>
      'Only empty categories can be deleted.';

  @override
  String get rename => 'Rename';

  @override
  String get addCategory => 'Add category';

  @override
  String get buildYourMenu => 'Build your menu';

  @override
  String get createCategoriesStartersMainsDrinksAnd =>
      'Create categories (Starters, Mains, Drinks…) and add items with prices.';

  @override
  String get noItemsInThisCategory => 'No items in this category';

  @override
  String get noItemsMatch => 'No items match';

  @override
  String get addItem => 'Add item';

  @override
  String categoriesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count categories',
      one: '1 category',
    );
    return '$_temp0';
  }

  @override
  String msg8(String itemsLength, String categoriesLength) {
    return '$itemsLength · $categoriesLength';
  }

  @override
  String max(String maxMenuCategories) {
    return 'max $maxMenuCategories';
  }

  @override
  String max2(String maxMenuItems) {
    return 'max $maxMenuItems';
  }

  @override
  String get searchItemsOrCode => 'Search items or code';

  @override
  String get category => 'Category';

  @override
  String get itemAdded => 'Item added';

  @override
  String get itemUpdated => 'Item updated';

  @override
  String delete5(Object itemName) {
    return 'Delete $itemName?';
  }

  @override
  String get existingBillsKeepTheItemName =>
      'Existing bills keep the item name and price.';

  @override
  String get newMenuItem => 'New menu item';

  @override
  String get editMenuItem => 'Edit menu item';

  @override
  String get chooseACategory => 'Choose a category';

  @override
  String get price => 'Price';

  @override
  String get enterAPrice => 'Enter a price';

  @override
  String get shortCodeOptional => 'Short code (optional)';

  @override
  String get description => 'Description';

  @override
  String get spicy => 'Spicy';

  @override
  String get partySizeMustBeAtLeast => 'Party size must be at least 1.';

  @override
  String get durationIsTooShort => 'Duration is too short.';

  @override
  String get selectACustomer2 => 'Select a customer.';

  @override
  String get pending => 'Pending';

  @override
  String get confirmed => 'Confirmed';

  @override
  String get seated => 'Seated';

  @override
  String get completed => 'Completed';

  @override
  String get cancelled => 'Cancelled';

  @override
  String get noShow => 'No-show';

  @override
  String get online => 'Online';

  @override
  String get socialMedia => 'Social media';

  @override
  String get none => 'None';

  @override
  String get anniversary => 'Anniversary';

  @override
  String get business => 'Business';

  @override
  String get dateNight => 'Date night';

  @override
  String get celebration => 'Celebration';

  @override
  String get noTable => 'No table';

  @override
  String get cancelReservation => 'Cancel reservation?';

  @override
  String get markAsNoShow => 'Mark as no-show?';

  @override
  String theTablesWillBeReleased(Object customerName, String partySize) {
    return '$customerName · $partySize. The tables will be released.';
  }

  @override
  String get cancelBooking => 'Cancel booking';

  @override
  String get markNoShow => 'Mark no-show';

  @override
  String get keep => 'Keep';

  @override
  String get guestSeated => 'Guest seated';

  @override
  String seatedBillOpened(Object customerName) {
    return 'Seated $customerName · bill opened';
  }

  @override
  String markedAs(Object value) {
    return 'Marked as $value';
  }

  @override
  String get doubleBooking => 'Double booking';

  @override
  String tableIsAlreadyBookedInThis(Object labels) {
    return 'Table $labels is already booked in this time window. Save anyway?';
  }

  @override
  String get saveAnyway => 'Save anyway';

  @override
  String get noTableAssigned => 'No table assigned';

  @override
  String get saveThisReservationWithoutATable =>
      'Save this reservation without a table? You can assign one later.';

  @override
  String get reservationUpdated => 'Reservation updated';

  @override
  String reservationBookedFor(Object customerName) {
    return 'Reservation booked for $customerName';
  }

  @override
  String get guest => 'Guest';

  @override
  String get searchByPhoneOrNameDetails =>
      'Search by phone or name — details fill in automatically';

  @override
  String get guestName => 'Guest name *';

  @override
  String get emailOptional => 'Email (optional)';

  @override
  String get aNewCustomerProfileWillBe =>
      'A new customer profile will be created (or matched by phone) on save.';

  @override
  String get booking => 'Booking';

  @override
  String get partySize => 'Party size';

  @override
  String get duration => 'Duration';

  @override
  String get availabilityCheckedForTheSelectedTime =>
      'Availability checked for the selected time';

  @override
  String noFreeTableFitsAtThis(String partySize) {
    return 'No free table fits $partySize at this time.';
  }

  @override
  String get auto => 'Auto';

  @override
  String get noTableSelected => 'No table selected';

  @override
  String forLabel(String seats, String partySize) {
    return '$seats for $partySize';
  }

  @override
  String get chooseOnFloorPlan => 'Choose on floor plan';

  @override
  String get details => 'Details';

  @override
  String get status => 'Status';

  @override
  String get source => 'Source';

  @override
  String get occasion => 'Occasion';

  @override
  String get notesSpecialRequests => 'Notes / special requests';

  @override
  String get selectAReturningGuestToSee =>
      'Select a returning guest to see their visits and previous reservations.';

  @override
  String get editReservation => 'Edit reservation';

  @override
  String get changeStatus => 'Change status';

  @override
  String mark(Object value) {
    return 'Mark $value';
  }

  @override
  String get book => 'Book';

  @override
  String bookingsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bookings',
      one: '1 booking',
    );
    return '$_temp0';
  }

  @override
  String msg9(String activeLength, String covers) {
    return '$activeLength · $covers';
  }

  @override
  String get list => 'List';

  @override
  String get timeline => 'Timeline';

  @override
  String get noReservations => 'No reservations';

  @override
  String nothingBookedForInThisView(Object value) {
    return 'Nothing booked for $value in this view.';
  }

  @override
  String get returningGuest => 'Returning guest';

  @override
  String get bookings => 'Bookings';

  @override
  String get spent => 'Spent';

  @override
  String get previousReservations => 'Previous reservations';

  @override
  String get couldNotLoadHistory => 'Could not load history';

  @override
  String get firstReservationForThisGuest =>
      'First reservation for this guest.';

  @override
  String pax(
    Object value,
    Object value2,
    Object partySize,
    Object tablesLabel,
  ) {
    return '$value · $value2 · $partySize pax · $tablesLabel';
  }

  @override
  String get previousDay => 'Previous day';

  @override
  String get today => 'Today';

  @override
  String get nextDay => 'Next day';

  @override
  String get callGuest => 'Call guest';

  @override
  String get seat => 'Seat';

  @override
  String get complete2 => 'Complete';

  @override
  String noFreeTableCombinationSeats(Object partySize) {
    return 'No free table combination seats $partySize.';
  }

  @override
  String booked(Object value) {
    return 'Booked $value';
  }

  @override
  String get selected => 'Selected';

  @override
  String get selectTables => 'Select tables';

  @override
  String msg10(String partySize, Object windowLabel) {
    return '$partySize · $windowLabel';
  }

  @override
  String get listView => 'List view';

  @override
  String get mapView => 'Map view';

  @override
  String get noTablesConfigured => 'No tables configured';

  @override
  String get createTablesInTheFloorPlan =>
      'Create tables in the floor plan editor first.';

  @override
  String ofLabel(Object seats, String partySize) {
    return '$seats of $partySize';
  }

  @override
  String get autoAssign => 'Auto-assign';

  @override
  String get done => 'Done';

  @override
  String get diagnostics => 'Diagnostics';

  @override
  String get onlyThePlatformSuperAdminCan =>
      'Only the platform super admin can view diagnostics.';

  @override
  String get changePin => 'Change PIN';

  @override
  String get appearance => 'Appearance';

  @override
  String get system => 'System';

  @override
  String get light => 'Light';

  @override
  String get dark => 'Dark';

  @override
  String get security => 'Security';

  @override
  String get autoLock => 'Auto-lock';

  @override
  String get lockTheAppAfterInactivityOn =>
      'Lock the app after inactivity on this device';

  @override
  String get never => 'Never';

  @override
  String get lockNow => 'Lock now';

  @override
  String get handTheDeviceToAnotherStaff =>
      'Hand the device to another staff member';

  @override
  String get nameAddressVatServiceChargeHours =>
      'Name, address, VAT, service charge, hours';

  @override
  String get addStaffRolesAndLockScreen =>
      'Add staff, roles and lock-screen PINs';

  @override
  String get tablesChairsKitchenBarRegister =>
      'Tables, chairs, kitchen, bar, register…';

  @override
  String get categoriesItemsAndPrices => 'Categories, items and prices';

  @override
  String get device => 'Device';

  @override
  String get businessId => 'Business ID';

  @override
  String get copy => 'Copy';

  @override
  String get businessIdCopied => 'Business ID copied';

  @override
  String get rebuildCustomerSearchIndex => 'Rebuild customer search index';

  @override
  String get runOnceAfterImportingCustomersFrom =>
      'Run once after importing customers from another system';

  @override
  String get diagnosticsLogs => 'Diagnostics & logs';

  @override
  String get deactivateThisDevice => 'Deactivate this device';

  @override
  String get deactivateDevice => 'Deactivate device?';

  @override
  String get thisDeviceWillBeUnlinkedA =>
      'This device will be unlinked. A staff username and PIN will be required to activate it again.';

  @override
  String get deactivate => 'Deactivate';

  @override
  String get rebuildSearchIndex => 'Rebuild search index?';

  @override
  String get everyCustomerDocumentIsReadOnce =>
      'Every customer document is read once and patched if needed. With ~17k customers this uses ~17k reads (and up to 17k writes) of your daily Firestore quota. Only run it after an import.';

  @override
  String get runNow => 'Run now';

  @override
  String get starting => 'Starting…';

  @override
  String scannedUpdated(Object scanned, Object patched) {
    return 'Scanned $scanned · updated $patched';
  }

  @override
  String doneScannedUpdated(Object scanned, Object patched) {
    return 'Done: scanned $scanned, updated $patched';
  }

  @override
  String get relTomorrow => 'Tomorrow';

  @override
  String get relYesterday => 'Yesterday';

  @override
  String get relJustNow => 'just now';

  @override
  String relMinutesAgo(num count) {
    return '${count}m ago';
  }

  @override
  String relHoursAgo(num count) {
    return '${count}h ago';
  }

  @override
  String relDaysAgo(num count) {
    return '${count}d ago';
  }

  @override
  String durationMinutes(num count) {
    return '${count}m';
  }

  @override
  String durationHours(num count) {
    return '${count}h';
  }

  @override
  String durationHoursMinutes(num hours, num minutes) {
    return '${hours}h ${minutes}m';
  }

  @override
  String minutesShort(num count) {
    return '$count min';
  }

  @override
  String get stateOn => 'on';

  @override
  String get stateOff => 'off';

  @override
  String get unlimitedFloors => 'Unlimited floors';

  @override
  String get unlimitedCustomers => 'Unlimited customers';

  @override
  String tablesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tables',
      one: '1 table',
    );
    return '$_temp0';
  }

  @override
  String get unsavedChanges => 'Unsaved changes';

  @override
  String get thisBusiness => 'this business';

  @override
  String restaurantEnabled(String name) {
    return '$name enabled';
  }

  @override
  String restaurantSuspended(String name) {
    return '$name suspended';
  }

  @override
  String adminRestaurantsSummary(String restaurants, num active) {
    return '$restaurants · $active active';
  }

  @override
  String adminRestaurantsShownSummary(
    String restaurants,
    num active,
    num shown,
  ) {
    return '$restaurants · $active active · $shown shown';
  }

  @override
  String adminAccessSummary(
    String layout,
    String floors,
    String menu,
    String customers,
  ) {
    return 'Layout $layout · $floors · Menu $menu · $customers';
  }

  @override
  String billsPendingSummary(num open, String amount) {
    return '$open open · $amount pending';
  }

  @override
  String billTableLabel(String tables) {
    return 'Table $tables';
  }

  @override
  String seatGuestName(String name) {
    return 'Seat $name';
  }

  @override
  String tableAlreadyBooked(String tables, String time, String customer) {
    return '$tables already booked at $time ($customer).';
  }

  @override
  String unlinkFromBusiness(String business) {
    return 'Unlink from $business';
  }

  @override
  String restaurantsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count restaurants',
      one: '1 restaurant',
    );
    return '$_temp0';
  }

  @override
  String get languageSection => 'Language';

  @override
  String get languageFollowDevice => 'Follow device language';

  @override
  String get languageSectionHint => 'Choose the language used across the app.';

  @override
  String get splashTagline => 'Reservations · Floor · Billing';

  @override
  String get country => 'Country';

  @override
  String get selectCountry => 'Select country';

  @override
  String get searchCountries => 'Search by name or code';

  @override
  String get noCountriesFound => 'No countries match your search';

  @override
  String changeCountryCode(String country, String dialCode) {
    return 'Change country code, currently $country $dialCode';
  }

  @override
  String get enterAPhoneNumber => 'Enter a phone number';

  @override
  String invalidPhoneForCountry(String country) {
    return 'Enter a valid $country number, or start with + and the country code';
  }

  @override
  String get countryHelper =>
      'Sets the default country code for phone numbers and the currency';

  @override
  String get filterUpcoming => 'Upcoming';

  @override
  String get filterFinished => 'Finished';

  @override
  String get slotThisBooking => 'This booking';

  @override
  String get slotFree => 'Free for this time';

  @override
  String get slotTaken => 'Taken at this time';

  @override
  String get slotSuggested => 'Suggested';

  @override
  String get slotBooked => 'Booked';

  @override
  String get slotClash => 'Overlaps another booking';

  @override
  String get selectBookingHint =>
      'Select a booking to see its tables on the floor';

  @override
  String get backToList => 'Back to list';

  @override
  String get clearSelection => 'Clear selection';

  @override
  String get accountMenu => 'Account';

  @override
  String get filterDeleted => 'Deleted';

  @override
  String get deleteReservationTitle => 'Delete reservation?';

  @override
  String deleteReservationMessage(String customerName, String partySize) {
    return '$customerName · $partySize. The booking will be marked as deleted and its tables released for this time. You can restore it later.';
  }

  @override
  String get reservationDeleted => 'Reservation deleted';

  @override
  String get restoreReservationTitle => 'Restore reservation?';

  @override
  String restoreReservationMessage(String customerName, String partySize) {
    return '$customerName · $partySize. The booking becomes active again and takes back its tables if they are still free.';
  }

  @override
  String get restore => 'Restore';

  @override
  String get reservationRestored => 'Reservation restored';

  @override
  String restoredTablesTaken(String tables) {
    return 'Restored without $tables: already booked by someone else. Assign new tables.';
  }

  @override
  String get cannotDeleteSeatedReservation =>
      'Seated or completed reservations are part of the billing record and can\'t be deleted.';

  @override
  String get reservationIsDeletedRestoreFirst =>
      'This reservation is deleted. Restore it before editing.';

  @override
  String get activityTitle => 'Activity';

  @override
  String get activitySubtitle => 'Who created, changed or deleted this booking';

  @override
  String get activityEmpty => 'No activity recorded yet';

  @override
  String logCreatedBy(String name) {
    return 'Created by $name';
  }

  @override
  String logUpdatedBy(String name) {
    return 'Updated by $name';
  }

  @override
  String logStatusChangedBy(String name) {
    return 'Status changed by $name';
  }

  @override
  String logDeletedBy(String name) {
    return 'Deleted by $name';
  }

  @override
  String logRestoredBy(String name) {
    return 'Restored by $name';
  }

  @override
  String get logUnknownUser => 'Unknown user';

  @override
  String logChange(String field, String from, String to) {
    return '$field: $from → $to';
  }

  @override
  String get logEmptyValue => 'none';

  @override
  String get logFieldGuest => 'Guest';

  @override
  String get logFieldPhone => 'Phone';

  @override
  String get logFieldPartySize => 'Party size';

  @override
  String get logFieldTime => 'Time';

  @override
  String get logFieldDuration => 'Duration';

  @override
  String get logFieldTables => 'Tables';

  @override
  String get logFieldStatus => 'Status';

  @override
  String get logFieldSource => 'Source';

  @override
  String get logFieldOccasion => 'Occasion';

  @override
  String get logFieldNotes => 'Notes';

  @override
  String deletedByOn(String name, String when) {
    return 'Deleted by $name · $when';
  }

  @override
  String get deletedBanner =>
      'This reservation is deleted. It no longer holds its tables.';

  @override
  String get adminDataTitle => 'Data & backup';

  @override
  String get dataIntro =>
      'Download a backup, restore one, or clear records. Staff accounts and the restaurant profile are never changed.';

  @override
  String get dataOverviewTitle => 'Records';

  @override
  String get dataOverviewSubtitle =>
      'What this restaurant has stored right now.';

  @override
  String dataRecordsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count records',
      one: '1 record',
      zero: 'No records',
    );
    return '$_temp0';
  }

  @override
  String dataTotalRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count records in total',
      one: '1 record in total',
      zero: 'No records in total',
    );
    return '$_temp0';
  }

  @override
  String get dataEmptyTitle => 'No records yet';

  @override
  String get dataEmptyMessage =>
      'This restaurant has no data. You can restore a backup below.';

  @override
  String get dataScopeReservations => 'Reservations';

  @override
  String get dataScopeReservationsHint => 'Bookings and their activity history';

  @override
  String get dataScopeCustomers => 'Customers';

  @override
  String get dataScopeCustomersHint => 'Guest records';

  @override
  String get dataScopeFloorPlan => 'Floor plan';

  @override
  String get dataScopeFloorPlanHint => 'Floors, tables and walls';

  @override
  String get dataScopeMenu => 'Menu';

  @override
  String get dataScopeMenuHint => 'Categories and items';

  @override
  String get dataScopeBills => 'Bills';

  @override
  String get dataScopeBillsHint => 'Bills and the bill number counter';

  @override
  String get dataScopeStatistics => 'Statistics';

  @override
  String get dataScopeStatisticsHint => 'Daily dashboard figures';

  @override
  String dataClearScopeAction(String scope) {
    return 'Clear $scope';
  }

  @override
  String dataClearScopeTitle(String scope) {
    return 'Clear $scope?';
  }

  @override
  String dataClearScopeMessage(String count, String restaurant) {
    return 'This permanently deletes $count from $restaurant. It cannot be undone. Download a backup first if you might need them.';
  }

  @override
  String get dataDeletePermanently => 'Delete permanently';

  @override
  String dataCleared(String scope) {
    return '$scope cleared.';
  }

  @override
  String get dataClearedAll => 'All data cleared.';

  @override
  String get dataClearAllTitle => 'Clear all data?';

  @override
  String dataClearAllMessage(String restaurant) {
    return 'This permanently deletes every reservation, customer, floor, menu item, bill and statistic of $restaurant. Staff accounts and the restaurant profile are kept. It cannot be undone.';
  }

  @override
  String get dataClearAllButton => 'Clear everything';

  @override
  String get dataDangerTitle => 'Danger zone';

  @override
  String get dataDangerSubtitle =>
      'Permanently removes all records of this restaurant.';

  @override
  String dataTypeNameToConfirm(String name) {
    return 'Type $name to confirm';
  }

  @override
  String get dataAdminPin => 'Admin PIN';

  @override
  String get dataAdminPinHelp => 'Enter your super admin PIN to confirm.';

  @override
  String get dataBackupTitle => 'Backup';

  @override
  String get dataBackupSubtitle =>
      'Save a copy of this restaurant data to a file.';

  @override
  String get dataBackupIncludes =>
      'Includes reservations with their history, customers, floor plan, menu, bills and statistics. Staff accounts and PINs are not included.';

  @override
  String get dataBackupDownload => 'Download backup';

  @override
  String get dataBackupSaved => 'Backup saved.';

  @override
  String get dataRestoreTitle => 'Restore';

  @override
  String get dataRestoreSubtitle => 'Load records from a backup file.';

  @override
  String get dataRestoreExplain =>
      'Choose a backup file made by TableNext. You will see what it contains before anything is changed.';

  @override
  String get dataRestoreChoose => 'Choose backup file';

  @override
  String get dataRestorePreviewTitle => 'Restore this backup?';

  @override
  String dataRestorePreviewMessage(String restaurant) {
    return 'Review the backup below. It will be written into $restaurant.';
  }

  @override
  String dataRestoreFrom(String name, String date) {
    return 'From $name, saved $date';
  }

  @override
  String dataRestoreDifferentRestaurant(String source, String target) {
    return 'This backup was taken from $source, not $target. Its records will be written into $target.';
  }

  @override
  String get dataRestoreModeReplace => 'Replace';

  @override
  String get dataRestoreModeMerge => 'Add to current';

  @override
  String get dataRestoreModeReplaceHint =>
      'The restaurant ends up exactly as the backup. Records that are not in the backup are deleted.';

  @override
  String get dataRestoreModeMergeHint =>
      'Records with the same ID are overwritten. Everything else stays.';

  @override
  String get dataRestoreButton => 'Restore';

  @override
  String dataRestored(int written) {
    String _temp0 = intl.Intl.pluralLogic(
      written,
      locale: localeName,
      other: 'Restored $written records.',
      one: 'Restored 1 record.',
    );
    return '$_temp0';
  }

  @override
  String dataRestoredAndRemoved(int written, int removed) {
    String _temp0 = intl.Intl.pluralLogic(
      written,
      locale: localeName,
      other: 'Restored $written records',
      one: 'Restored 1 record',
    );
    return '$_temp0, removed $removed.';
  }

  @override
  String get dataTaskChecking => 'Checking connection…';

  @override
  String get dataTaskReading => 'Reading records…';

  @override
  String get dataTaskWriting => 'Writing records…';

  @override
  String get dataTaskDeleting => 'Deleting records…';

  @override
  String get dataProgressKeepOpen => 'Keep this screen open until it finishes.';

  @override
  String get dataBackupNotABackup => 'This file is not a TableNext backup.';

  @override
  String get dataBackupNewerVersion =>
      'This backup was made by a newer version of the app. Update the app and try again.';

  @override
  String get dataBackupCorrupted =>
      'This backup file is damaged or was edited, so it cannot be restored.';

  @override
  String get dataBackupInvalid =>
      'This backup contains data that cannot be restored.';

  @override
  String get dataBackupTooLarge => 'This backup file is too large.';

  @override
  String get restaurantSettingsTitle => 'Restaurant settings';

  @override
  String get settingsRestaurantActive => 'Restaurant active';

  @override
  String get settingsActiveHint =>
      'Staff can unlock their devices and use the app.';

  @override
  String get settingsSuspendedHint =>
      'Suspended. Staff cannot unlock their devices. No data is deleted.';

  @override
  String get settingsResetPinHint => 'Give a locked-out owner a new PIN.';

  @override
  String get settingsDataHint =>
      'Back up, restore or clear this restaurant\'s records.';

  @override
  String get settingsOn => 'On';

  @override
  String get settingsOff => 'Off';
}
