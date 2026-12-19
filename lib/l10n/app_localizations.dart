import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_bn.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('bn'),
    Locale('de'),
    Locale('en'),
  ];

  /// No description provided for @more.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get more;

  /// No description provided for @lock.
  ///
  /// In en, this message translates to:
  /// **'Lock'**
  String get lock;

  /// No description provided for @superAdmin.
  ///
  /// In en, this message translates to:
  /// **'Super admin'**
  String get superAdmin;

  /// No description provided for @superAdminViewing.
  ///
  /// In en, this message translates to:
  /// **'Super admin · viewing {businessName}'**
  String superAdminViewing(Object businessName);

  /// No description provided for @allRestaurants.
  ///
  /// In en, this message translates to:
  /// **'All restaurants'**
  String get allRestaurants;

  /// No description provided for @lockScreen.
  ///
  /// In en, this message translates to:
  /// **'Lock screen'**
  String get lockScreen;

  /// No description provided for @dashboard.
  ///
  /// In en, this message translates to:
  /// **'Dashboard'**
  String get dashboard;

  /// No description provided for @floor.
  ///
  /// In en, this message translates to:
  /// **'Floor'**
  String get floor;

  /// No description provided for @reservations.
  ///
  /// In en, this message translates to:
  /// **'Reservations'**
  String get reservations;

  /// No description provided for @billing.
  ///
  /// In en, this message translates to:
  /// **'Billing'**
  String get billing;

  /// No description provided for @customers.
  ///
  /// In en, this message translates to:
  /// **'Customers'**
  String get customers;

  /// No description provided for @menu.
  ///
  /// In en, this message translates to:
  /// **'Menu'**
  String get menu;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @youAppearToBeOfflineChanges.
  ///
  /// In en, this message translates to:
  /// **'You appear to be offline. Changes will sync when the connection is back.'**
  String get youAppearToBeOfflineChanges;

  /// No description provided for @theRequestedRecordWasNotFound.
  ///
  /// In en, this message translates to:
  /// **'The requested record was not found.'**
  String get theRequestedRecordWasNotFound;

  /// No description provided for @youDoNotHavePermissionTo.
  ///
  /// In en, this message translates to:
  /// **'You do not have permission to perform this action.'**
  String get youDoNotHavePermissionTo;

  /// No description provided for @invalidCredentials.
  ///
  /// In en, this message translates to:
  /// **'Invalid credentials.'**
  String get invalidCredentials;

  /// No description provided for @somethingWentWrongPleaseTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get somethingWentWrongPleaseTryAgain;

  /// No description provided for @thisRecordAlreadyExists.
  ///
  /// In en, this message translates to:
  /// **'This record already exists.'**
  String get thisRecordAlreadyExists;

  /// No description provided for @theDatabaseRejectedTheRequestFailed.
  ///
  /// In en, this message translates to:
  /// **'The database rejected the request (failed precondition).'**
  String get theDatabaseRejectedTheRequestFailed;

  /// No description provided for @aDatabaseErrorOccurred.
  ///
  /// In en, this message translates to:
  /// **'A database error occurred ({code}).'**
  String aDatabaseErrorOccurred(Object code);

  /// No description provided for @unknownError.
  ///
  /// In en, this message translates to:
  /// **'Unknown error'**
  String get unknownError;

  /// No description provided for @pinMustBeDigits.
  ///
  /// In en, this message translates to:
  /// **'PIN must be {pinLength} digits'**
  String pinMustBeDigits(Object pinLength);

  /// No description provided for @pinCannotBeTheSameDigit.
  ///
  /// In en, this message translates to:
  /// **'PIN cannot be the same digit repeated'**
  String get pinCannotBeTheSameDigit;

  /// No description provided for @pinCannotBeASimpleSequence.
  ///
  /// In en, this message translates to:
  /// **'PIN cannot be a simple sequence'**
  String get pinCannotBeASimpleSequence;

  /// No description provided for @clear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clear;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @offlineModeChangesAreSavedOn.
  ///
  /// In en, this message translates to:
  /// **'Offline mode — changes are saved on this device and will sync automatically.'**
  String get offlineModeChangesAreSavedOn;

  /// No description provided for @youAreOffline.
  ///
  /// In en, this message translates to:
  /// **'You are offline'**
  String get youAreOffline;

  /// No description provided for @somethingWentWrong.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get somethingWentWrong;

  /// No description provided for @tryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get tryAgain;

  /// No description provided for @noOwnerAccountWasFoundFor.
  ///
  /// In en, this message translates to:
  /// **'No owner account was found for this restaurant.'**
  String get noOwnerAccountWasFoundFor;

  /// No description provided for @suspend.
  ///
  /// In en, this message translates to:
  /// **'Suspend {businessName}?'**
  String suspend(Object businessName);

  /// No description provided for @staffAtThisRestaurantWillNot.
  ///
  /// In en, this message translates to:
  /// **'Staff at this restaurant will not be able to unlock their device until it is enabled again. No data is deleted.'**
  String get staffAtThisRestaurantWillNot;

  /// No description provided for @suspend2.
  ///
  /// In en, this message translates to:
  /// **'Suspend'**
  String get suspend2;

  /// No description provided for @accessUpdatedFor.
  ///
  /// In en, this message translates to:
  /// **'Access updated for {businessName}'**
  String accessUpdatedFor(Object businessName);

  /// No description provided for @ownerPinUpdated.
  ///
  /// In en, this message translates to:
  /// **'Owner PIN updated'**
  String get ownerPinUpdated;

  /// No description provided for @changeMyPin.
  ///
  /// In en, this message translates to:
  /// **'Change my PIN'**
  String get changeMyPin;

  /// No description provided for @thisIsThePinYouUse.
  ///
  /// In en, this message translates to:
  /// **'This is the PIN you use to unlock this super admin device.'**
  String get thisIsThePinYouUse;

  /// No description provided for @updatePin.
  ///
  /// In en, this message translates to:
  /// **'Update PIN'**
  String get updatePin;

  /// No description provided for @superAdminPinUpdated.
  ///
  /// In en, this message translates to:
  /// **'Super admin PIN updated'**
  String get superAdminPinUpdated;

  /// No description provided for @signOutOfThePlatform.
  ///
  /// In en, this message translates to:
  /// **'Sign out of the platform?'**
  String get signOutOfThePlatform;

  /// No description provided for @thisDeviceWillBeUnlinkedFrom.
  ///
  /// In en, this message translates to:
  /// **'This device will be unlinked from your super admin account. You can sign in again with your username and PIN.'**
  String get thisDeviceWillBeUnlinkedFrom;

  /// No description provided for @signOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get signOut;

  /// No description provided for @restaurants.
  ///
  /// In en, this message translates to:
  /// **'Restaurants'**
  String get restaurants;

  /// No description provided for @platformAdministration.
  ///
  /// In en, this message translates to:
  /// **'Platform administration'**
  String get platformAdministration;

  /// No description provided for @signedInAsSuperAdmin.
  ///
  /// In en, this message translates to:
  /// **'Signed in as {userName} · Super Admin'**
  String signedInAsSuperAdmin(Object userName);

  /// No description provided for @newRestaurant.
  ///
  /// In en, this message translates to:
  /// **'New restaurant'**
  String get newRestaurant;

  /// No description provided for @searchByNamePhoneOrAddress.
  ///
  /// In en, this message translates to:
  /// **'Search by name, phone or address'**
  String get searchByNamePhoneOrAddress;

  /// No description provided for @noRestaurantMatches.
  ///
  /// In en, this message translates to:
  /// **'No restaurant matches \"{query}\".'**
  String noRestaurantMatches(Object query);

  /// No description provided for @active.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get active;

  /// No description provided for @suspended.
  ///
  /// In en, this message translates to:
  /// **'Suspended'**
  String get suspended;

  /// No description provided for @openDashboard.
  ///
  /// In en, this message translates to:
  /// **'Open dashboard'**
  String get openDashboard;

  /// No description provided for @accessLimits.
  ///
  /// In en, this message translates to:
  /// **'Access & limits'**
  String get accessLimits;

  /// No description provided for @resetOwnerPin.
  ///
  /// In en, this message translates to:
  /// **'Reset owner PIN'**
  String get resetOwnerPin;

  /// No description provided for @noRestaurantsYet.
  ///
  /// In en, this message translates to:
  /// **'No restaurants yet'**
  String get noRestaurantsYet;

  /// No description provided for @createTheFirstRestaurantAndIts.
  ///
  /// In en, this message translates to:
  /// **'Create the first restaurant and its owner account.'**
  String get createTheFirstRestaurantAndIts;

  /// No description provided for @couldNotLoadRestaurants.
  ///
  /// In en, this message translates to:
  /// **'Could not load restaurants'**
  String get couldNotLoadRestaurants;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @aNewPinForTheOwner.
  ///
  /// In en, this message translates to:
  /// **'A new PIN for the owner of {restaurantName}. They can use it to unlock their device immediately.'**
  String aNewPinForTheOwner(Object restaurantName);

  /// No description provided for @resetPin.
  ///
  /// In en, this message translates to:
  /// **'Reset PIN'**
  String get resetPin;

  /// No description provided for @newPin.
  ///
  /// In en, this message translates to:
  /// **'New PIN'**
  String get newPin;

  /// No description provided for @confirmPin.
  ///
  /// In en, this message translates to:
  /// **'Confirm PIN'**
  String get confirmPin;

  /// No description provided for @pinsDoNotMatch.
  ///
  /// In en, this message translates to:
  /// **'PINs do not match'**
  String get pinsDoNotMatch;

  /// No description provided for @theseLimitsApplyToTheRestaurant.
  ///
  /// In en, this message translates to:
  /// **'{businessName} · these limits apply to the restaurant owner and staff. Super admins are never limited.'**
  String theseLimitsApplyToTheRestaurant(Object businessName);

  /// No description provided for @floorPlan.
  ///
  /// In en, this message translates to:
  /// **'Floor plan'**
  String get floorPlan;

  /// No description provided for @allowFloorPlanEditing.
  ///
  /// In en, this message translates to:
  /// **'Allow floor plan editing'**
  String get allowFloorPlanEditing;

  /// No description provided for @turnOffToMakeTheLayout.
  ///
  /// In en, this message translates to:
  /// **'Turn off to make the layout read-only for this restaurant.'**
  String get turnOffToMakeTheLayout;

  /// No description provided for @maximumFloors.
  ///
  /// In en, this message translates to:
  /// **'Maximum floors'**
  String get maximumFloors;

  /// No description provided for @eG2.
  ///
  /// In en, this message translates to:
  /// **'e.g. 2'**
  String get eG2;

  /// No description provided for @includesAddingAndAccessingFloors.
  ///
  /// In en, this message translates to:
  /// **'Includes adding and accessing floors.'**
  String get includesAddingAndAccessingFloors;

  /// No description provided for @allowMenuEditing.
  ///
  /// In en, this message translates to:
  /// **'Allow menu editing'**
  String get allowMenuEditing;

  /// No description provided for @turnOffToMakeCategoriesAnd.
  ///
  /// In en, this message translates to:
  /// **'Turn off to make categories and items read-only.'**
  String get turnOffToMakeCategoriesAnd;

  /// No description provided for @maxCategories.
  ///
  /// In en, this message translates to:
  /// **'Max categories'**
  String get maxCategories;

  /// No description provided for @eG10.
  ///
  /// In en, this message translates to:
  /// **'e.g. 10'**
  String get eG10;

  /// No description provided for @maxItems.
  ///
  /// In en, this message translates to:
  /// **'Max items'**
  String get maxItems;

  /// No description provided for @eG120.
  ///
  /// In en, this message translates to:
  /// **'e.g. 120'**
  String get eG120;

  /// No description provided for @maximumCustomers.
  ///
  /// In en, this message translates to:
  /// **'Maximum customers'**
  String get maximumCustomers;

  /// No description provided for @eG500.
  ///
  /// In en, this message translates to:
  /// **'e.g. 500'**
  String get eG500;

  /// No description provided for @blocksManuallyAddingCustomersOnceThe.
  ///
  /// In en, this message translates to:
  /// **'Blocks manually adding customers once the limit is reached.'**
  String get blocksManuallyAddingCustomersOnceThe;

  /// No description provided for @showRebuildCustomerSearchIndex.
  ///
  /// In en, this message translates to:
  /// **'Show “Rebuild customer search index”'**
  String get showRebuildCustomerSearchIndex;

  /// No description provided for @ifOffOnlyASuperAdmin.
  ///
  /// In en, this message translates to:
  /// **'If off, only a super admin can rebuild the search index. Diagnostics & logs are always super-admin only.'**
  String get ifOffOnlyASuperAdmin;

  /// No description provided for @leaveEmptyForUnlimited.
  ///
  /// In en, this message translates to:
  /// **'Leave empty for unlimited'**
  String get leaveEmptyForUnlimited;

  /// No description provided for @incorrectUsernameOrPin.
  ///
  /// In en, this message translates to:
  /// **'Incorrect username or PIN.'**
  String get incorrectUsernameOrPin;

  /// No description provided for @incorrectPin.
  ///
  /// In en, this message translates to:
  /// **'Incorrect PIN.'**
  String get incorrectPin;

  /// No description provided for @usernameMustBeAtLeast3.
  ///
  /// In en, this message translates to:
  /// **'Username must be at least 3 characters.'**
  String get usernameMustBeAtLeast3;

  /// No description provided for @thisUsernameIsAlreadyTaken.
  ///
  /// In en, this message translates to:
  /// **'This username is already taken.'**
  String get thisUsernameIsAlreadyTaken;

  /// No description provided for @thisPinIsAlreadyUsedBy.
  ///
  /// In en, this message translates to:
  /// **'This PIN is already used by another staff member. Choose a different PIN.'**
  String get thisPinIsAlreadyUsedBy;

  /// No description provided for @owner.
  ///
  /// In en, this message translates to:
  /// **'Owner'**
  String get owner;

  /// No description provided for @manager.
  ///
  /// In en, this message translates to:
  /// **'Manager'**
  String get manager;

  /// No description provided for @host.
  ///
  /// In en, this message translates to:
  /// **'Host'**
  String get host;

  /// No description provided for @cashier.
  ///
  /// In en, this message translates to:
  /// **'Cashier'**
  String get cashier;

  /// No description provided for @waiter.
  ///
  /// In en, this message translates to:
  /// **'Waiter'**
  String get waiter;

  /// No description provided for @superAdmin2.
  ///
  /// In en, this message translates to:
  /// **'Super Admin'**
  String get superAdmin2;

  /// No description provided for @platformOwnerAllRestaurantsAndAll.
  ///
  /// In en, this message translates to:
  /// **'Platform owner: all restaurants and all settings'**
  String get platformOwnerAllRestaurantsAndAll;

  /// No description provided for @fullAccessExceptPlatformDiagnostics.
  ///
  /// In en, this message translates to:
  /// **'Full access except platform diagnostics'**
  String get fullAccessExceptPlatformDiagnostics;

  /// No description provided for @everythingExceptDiagnostics.
  ///
  /// In en, this message translates to:
  /// **'Everything except diagnostics'**
  String get everythingExceptDiagnostics;

  /// No description provided for @reservationsCustomersAndOpeningTables.
  ///
  /// In en, this message translates to:
  /// **'Reservations, customers and opening tables'**
  String get reservationsCustomersAndOpeningTables;

  /// No description provided for @billingPaymentsReservationsAndReports.
  ///
  /// In en, this message translates to:
  /// **'Billing, payments, reservations and reports'**
  String get billingPaymentsReservationsAndReports;

  /// No description provided for @takingOrdersAndReservations.
  ///
  /// In en, this message translates to:
  /// **'Taking orders and reservations'**
  String get takingOrdersAndReservations;

  /// No description provided for @thisBusinessAccountIsInactivePlease.
  ///
  /// In en, this message translates to:
  /// **'This business account is inactive. Please contact support.'**
  String get thisBusinessAccountIsInactivePlease;

  /// No description provided for @deviceIsNotActivated.
  ///
  /// In en, this message translates to:
  /// **'Device is not activated.'**
  String get deviceIsNotActivated;

  /// No description provided for @invalidProvisioningCode.
  ///
  /// In en, this message translates to:
  /// **'Invalid provisioning code.'**
  String get invalidProvisioningCode;

  /// No description provided for @provisioningIsDisabled.
  ///
  /// In en, this message translates to:
  /// **'Provisioning is disabled.'**
  String get provisioningIsDisabled;

  /// No description provided for @tooManyAttemptsTryAgainIn.
  ///
  /// In en, this message translates to:
  /// **'Too many attempts. Try again in {value}s.'**
  String tooManyAttemptsTryAgainIn(Object value);

  /// No description provided for @activateThisDevice.
  ///
  /// In en, this message translates to:
  /// **'Activate this device'**
  String get activateThisDevice;

  /// No description provided for @signInWithYourUsernameAnd.
  ///
  /// In en, this message translates to:
  /// **'Sign in with your username and PIN. Staff link this device to their restaurant; super admins get the platform dashboard.'**
  String get signInWithYourUsernameAnd;

  /// No description provided for @username.
  ///
  /// In en, this message translates to:
  /// **'Username'**
  String get username;

  /// No description provided for @enterYourUsername.
  ///
  /// In en, this message translates to:
  /// **'Enter your username'**
  String get enterYourUsername;

  /// No description provided for @pin.
  ///
  /// In en, this message translates to:
  /// **'PIN'**
  String get pin;

  /// No description provided for @activateDevice.
  ///
  /// In en, this message translates to:
  /// **'Activate device'**
  String get activateDevice;

  /// No description provided for @createdTheOwnerCanActivateTheir.
  ///
  /// In en, this message translates to:
  /// **'{businessName} created. The owner can activate their device now.'**
  String createdTheOwnerCanActivateTheir(Object businessName);

  /// No description provided for @requiredLabel.
  ///
  /// In en, this message translates to:
  /// **'Required'**
  String get requiredLabel;

  /// No description provided for @addANewRestaurant.
  ///
  /// In en, this message translates to:
  /// **'Add a new\nrestaurant.'**
  String get addANewRestaurant;

  /// No description provided for @openYourRestaurant.
  ///
  /// In en, this message translates to:
  /// **'Open your\nrestaurant.'**
  String get openYourRestaurant;

  /// No description provided for @createTheRestaurantWorkspaceAndIts.
  ///
  /// In en, this message translates to:
  /// **'Create the restaurant workspace and its owner account. The owner signs in on their own device with the username and PIN you set.'**
  String get createTheRestaurantWorkspaceAndIts;

  /// No description provided for @createTheBusinessWorkspaceAndThe.
  ///
  /// In en, this message translates to:
  /// **'Create the business workspace and the owner account. You can add staff, tables and menu afterwards.'**
  String get createTheBusinessWorkspaceAndThe;

  /// No description provided for @authorisation.
  ///
  /// In en, this message translates to:
  /// **'Authorisation'**
  String get authorisation;

  /// No description provided for @provisioningCode.
  ///
  /// In en, this message translates to:
  /// **'Provisioning code'**
  String get provisioningCode;

  /// No description provided for @restaurant.
  ///
  /// In en, this message translates to:
  /// **'Restaurant'**
  String get restaurant;

  /// No description provided for @restaurantName.
  ///
  /// In en, this message translates to:
  /// **'Restaurant name'**
  String get restaurantName;

  /// No description provided for @phone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get phone;

  /// No description provided for @address.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get address;

  /// No description provided for @currencyCode.
  ///
  /// In en, this message translates to:
  /// **'Currency code'**
  String get currencyCode;

  /// No description provided for @symbol.
  ///
  /// In en, this message translates to:
  /// **'Symbol'**
  String get symbol;

  /// No description provided for @vatTax.
  ///
  /// In en, this message translates to:
  /// **'VAT / Tax %'**
  String get vatTax;

  /// No description provided for @serviceCharge.
  ///
  /// In en, this message translates to:
  /// **'Service charge %'**
  String get serviceCharge;

  /// No description provided for @ownerAccount.
  ///
  /// In en, this message translates to:
  /// **'Owner account'**
  String get ownerAccount;

  /// No description provided for @fullName.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get fullName;

  /// No description provided for @usedOncePerDeviceToActivate.
  ///
  /// In en, this message translates to:
  /// **'Used once per device to activate it'**
  String get usedOncePerDeviceToActivate;

  /// No description provided for @atLeast3Characters.
  ///
  /// In en, this message translates to:
  /// **'At least 3 characters'**
  String get atLeast3Characters;

  /// No description provided for @createRestaurant.
  ///
  /// In en, this message translates to:
  /// **'Create restaurant'**
  String get createRestaurant;

  /// No description provided for @superAdminEnterYourDigitPin.
  ///
  /// In en, this message translates to:
  /// **'Super admin · Enter your {pinLength}-digit PIN'**
  String superAdminEnterYourDigitPin(Object pinLength);

  /// No description provided for @enterYourDigitPin.
  ///
  /// In en, this message translates to:
  /// **'Enter your {pinLength}-digit PIN'**
  String enterYourDigitPin(Object pinLength);

  /// No description provided for @staffPins.
  ///
  /// In en, this message translates to:
  /// **'Staff & PINs'**
  String get staffPins;

  /// No description provided for @addStaff.
  ///
  /// In en, this message translates to:
  /// **'Add staff'**
  String get addStaff;

  /// No description provided for @restricted.
  ///
  /// In en, this message translates to:
  /// **'Restricted'**
  String get restricted;

  /// No description provided for @onlyOwnersAndManagersCanManage.
  ///
  /// In en, this message translates to:
  /// **'Only owners and managers can manage staff.'**
  String get onlyOwnersAndManagersCanManage;

  /// No description provided for @noStaffYet.
  ///
  /// In en, this message translates to:
  /// **'No staff yet'**
  String get noStaffYet;

  /// No description provided for @addYourTeamSoEveryoneCan.
  ///
  /// In en, this message translates to:
  /// **'Add your team so everyone can unlock with their own PIN.'**
  String get addYourTeamSoEveryoneCan;

  /// No description provided for @you.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get you;

  /// No description provided for @disabled.
  ///
  /// In en, this message translates to:
  /// **'Disabled'**
  String get disabled;

  /// No description provided for @lastIn.
  ///
  /// In en, this message translates to:
  /// **'Last in {value}'**
  String lastIn(Object value);

  /// No description provided for @disable.
  ///
  /// In en, this message translates to:
  /// **'Disable {firstName}?'**
  String disable(Object firstName);

  /// No description provided for @theyWillNoLongerBeAble.
  ///
  /// In en, this message translates to:
  /// **'They will no longer be able to unlock the app with their PIN.'**
  String get theyWillNoLongerBeAble;

  /// No description provided for @disable2.
  ///
  /// In en, this message translates to:
  /// **'Disable'**
  String get disable2;

  /// No description provided for @runYourFloorWithConfidence.
  ///
  /// In en, this message translates to:
  /// **'Run your floor\nwith confidence.'**
  String get runYourFloorWithConfidence;

  /// No description provided for @reservationsLiveTableStatusCustomersAnd.
  ///
  /// In en, this message translates to:
  /// **'Reservations, live table status, customers and billing — in sync across every device.'**
  String get reservationsLiveTableStatusCustomersAnd;

  /// No description provided for @floorPlans.
  ///
  /// In en, this message translates to:
  /// **'Floor plans'**
  String get floorPlans;

  /// No description provided for @realtimeSync.
  ///
  /// In en, this message translates to:
  /// **'Realtime sync'**
  String get realtimeSync;

  /// No description provided for @onlyAnOwnerCanAssignThe.
  ///
  /// In en, this message translates to:
  /// **'Only an owner can assign the Owner role.'**
  String get onlyAnOwnerCanAssignThe;

  /// No description provided for @staffMemberUpdated.
  ///
  /// In en, this message translates to:
  /// **'Staff member updated'**
  String get staffMemberUpdated;

  /// No description provided for @staffMemberAdded.
  ///
  /// In en, this message translates to:
  /// **'Staff member added'**
  String get staffMemberAdded;

  /// No description provided for @editStaffMember.
  ///
  /// In en, this message translates to:
  /// **'Edit staff member'**
  String get editStaffMember;

  /// No description provided for @addStaffMember.
  ///
  /// In en, this message translates to:
  /// **'Add staff member'**
  String get addStaffMember;

  /// No description provided for @eachStaffMemberUnlocksTheApp.
  ///
  /// In en, this message translates to:
  /// **'Each staff member unlocks the app with their own PIN'**
  String get eachStaffMemberUnlocksTheApp;

  /// No description provided for @uniqueAcrossAllRestaurantsUsedTo.
  ///
  /// In en, this message translates to:
  /// **'Unique across all restaurants; used to activate devices'**
  String get uniqueAcrossAllRestaurantsUsedTo;

  /// No description provided for @phoneOptional.
  ///
  /// In en, this message translates to:
  /// **'Phone (optional)'**
  String get phoneOptional;

  /// No description provided for @role.
  ///
  /// In en, this message translates to:
  /// **'Role'**
  String get role;

  /// No description provided for @newPinLeaveEmptyToKeep.
  ///
  /// In en, this message translates to:
  /// **'New PIN (leave empty to keep)'**
  String get newPinLeaveEmptyToKeep;

  /// No description provided for @thisBillIsAlreadyClosed.
  ///
  /// In en, this message translates to:
  /// **'This bill is already closed.'**
  String get thisBillIsAlreadyClosed;

  /// No description provided for @addAtLeastOneItem.
  ///
  /// In en, this message translates to:
  /// **'Add at least one item.'**
  String get addAtLeastOneItem;

  /// No description provided for @paymentsDoNotCoverTheBill.
  ///
  /// In en, this message translates to:
  /// **'Payments do not cover the bill total.'**
  String get paymentsDoNotCoverTheBill;

  /// No description provided for @onlyOpenBillsCanBeVoided.
  ///
  /// In en, this message translates to:
  /// **'Only open bills can be voided.'**
  String get onlyOpenBillsCanBeVoided;

  /// No description provided for @open.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get open;

  /// No description provided for @paid.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get paid;

  /// No description provided for @voidLabel.
  ///
  /// In en, this message translates to:
  /// **'Void'**
  String get voidLabel;

  /// No description provided for @dineIn.
  ///
  /// In en, this message translates to:
  /// **'Dine-in'**
  String get dineIn;

  /// No description provided for @takeaway.
  ///
  /// In en, this message translates to:
  /// **'Takeaway'**
  String get takeaway;

  /// No description provided for @delivery.
  ///
  /// In en, this message translates to:
  /// **'Delivery'**
  String get delivery;

  /// No description provided for @cash.
  ///
  /// In en, this message translates to:
  /// **'Cash'**
  String get cash;

  /// No description provided for @card.
  ///
  /// In en, this message translates to:
  /// **'Card'**
  String get card;

  /// No description provided for @mobileBanking.
  ///
  /// In en, this message translates to:
  /// **'Mobile banking'**
  String get mobileBanking;

  /// No description provided for @other.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get other;

  /// No description provided for @sessionExpiredUnlockAgain.
  ///
  /// In en, this message translates to:
  /// **'Session expired. Unlock again.'**
  String get sessionExpiredUnlockAgain;

  /// No description provided for @selectAtLeastOneTableFor.
  ///
  /// In en, this message translates to:
  /// **'Select at least one table for dine-in.'**
  String get selectAtLeastOneTableFor;

  /// No description provided for @addItemsBeforeTakingPayment.
  ///
  /// In en, this message translates to:
  /// **'Add items before taking payment.'**
  String get addItemsBeforeTakingPayment;

  /// No description provided for @paymentComplete.
  ///
  /// In en, this message translates to:
  /// **'Payment complete · {value}'**
  String paymentComplete(Object value);

  /// No description provided for @printReceipt.
  ///
  /// In en, this message translates to:
  /// **'Print receipt?'**
  String get printReceipt;

  /// No description provided for @billHasBeenSettled.
  ///
  /// In en, this message translates to:
  /// **'Bill #{billNumber} has been settled.'**
  String billHasBeenSettled(Object billNumber);

  /// No description provided for @print.
  ///
  /// In en, this message translates to:
  /// **'Print'**
  String get print;

  /// No description provided for @notNow.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get notNow;

  /// No description provided for @discountCannotExceed100.
  ///
  /// In en, this message translates to:
  /// **'Discount cannot exceed 100%'**
  String get discountCannotExceed100;

  /// No description provided for @noteFor.
  ///
  /// In en, this message translates to:
  /// **'Note for {itemName}'**
  String noteFor(Object itemName);

  /// No description provided for @eGNoOnionExtraSpicy.
  ///
  /// In en, this message translates to:
  /// **'e.g. no onion, extra spicy'**
  String get eGNoOnionExtraSpicy;

  /// No description provided for @voidBill.
  ///
  /// In en, this message translates to:
  /// **'Void bill #{billNumber}?'**
  String voidBill(Object billNumber);

  /// No description provided for @reason.
  ///
  /// In en, this message translates to:
  /// **'Reason'**
  String get reason;

  /// No description provided for @voidBill2.
  ///
  /// In en, this message translates to:
  /// **'Void bill'**
  String get voidBill2;

  /// No description provided for @pleaseGiveAReason.
  ///
  /// In en, this message translates to:
  /// **'Please give a reason'**
  String get pleaseGiveAReason;

  /// No description provided for @billVoided.
  ///
  /// In en, this message translates to:
  /// **'Bill voided'**
  String get billVoided;

  /// No description provided for @billNotFound.
  ///
  /// In en, this message translates to:
  /// **'Bill not found'**
  String get billNotFound;

  /// No description provided for @bill.
  ///
  /// In en, this message translates to:
  /// **'Bill #{billNumber}'**
  String bill(Object billNumber);

  /// No description provided for @sharePdf.
  ///
  /// In en, this message translates to:
  /// **'Share PDF'**
  String get sharePdf;

  /// No description provided for @ticket.
  ///
  /// In en, this message translates to:
  /// **'Ticket ({itemCount})'**
  String ticket(Object itemCount);

  /// No description provided for @discount.
  ///
  /// In en, this message translates to:
  /// **'Discount'**
  String get discount;

  /// No description provided for @percent.
  ///
  /// In en, this message translates to:
  /// **'Percent %'**
  String get percent;

  /// No description provided for @amount.
  ///
  /// In en, this message translates to:
  /// **'Amount {currencySymbol}'**
  String amount(Object currencySymbol);

  /// No description provided for @percentage.
  ///
  /// In en, this message translates to:
  /// **'Percentage'**
  String get percentage;

  /// No description provided for @amount2.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get amount2;

  /// No description provided for @remove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get remove;

  /// No description provided for @apply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get apply;

  /// No description provided for @searchMenuOrTypeCode.
  ///
  /// In en, this message translates to:
  /// **'Search menu or type code…'**
  String get searchMenuOrTypeCode;

  /// No description provided for @all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all;

  /// No description provided for @noMenuItems.
  ///
  /// In en, this message translates to:
  /// **'No menu items'**
  String get noMenuItems;

  /// No description provided for @addItemsInTheMenuSection.
  ///
  /// In en, this message translates to:
  /// **'Add items in the Menu section.'**
  String get addItemsInTheMenuSection;

  /// No description provided for @soldOut.
  ///
  /// In en, this message translates to:
  /// **'Sold out'**
  String get soldOut;

  /// No description provided for @opened.
  ///
  /// In en, this message translates to:
  /// **'Opened {value}'**
  String opened(Object value);

  /// No description provided for @saving.
  ///
  /// In en, this message translates to:
  /// **'Saving…'**
  String get saving;

  /// No description provided for @guests.
  ///
  /// In en, this message translates to:
  /// **'Guests'**
  String get guests;

  /// No description provided for @noItemsYet.
  ///
  /// In en, this message translates to:
  /// **'No items yet'**
  String get noItemsYet;

  /// No description provided for @tapMenuItemsToAddThem.
  ///
  /// In en, this message translates to:
  /// **'Tap menu items to add them to this bill.'**
  String get tapMenuItemsToAddThem;

  /// No description provided for @subtotal.
  ///
  /// In en, this message translates to:
  /// **'Subtotal'**
  String get subtotal;

  /// No description provided for @discount2.
  ///
  /// In en, this message translates to:
  /// **'Discount ({value}%)'**
  String discount2(Object value);

  /// No description provided for @add.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get add;

  /// No description provided for @serviceCharge2.
  ///
  /// In en, this message translates to:
  /// **'Service charge ({value}%)'**
  String serviceCharge2(Object value);

  /// No description provided for @vat.
  ///
  /// In en, this message translates to:
  /// **'VAT ({value}%)'**
  String vat(Object value);

  /// No description provided for @total.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get total;

  /// No description provided for @paid2.
  ///
  /// In en, this message translates to:
  /// **'Paid · {methodLabel}'**
  String paid2(Object methodLabel);

  /// No description provided for @voidReason.
  ///
  /// In en, this message translates to:
  /// **'Void reason: {voidReason}'**
  String voidReason(Object voidReason);

  /// No description provided for @noPermissionToSettle.
  ///
  /// In en, this message translates to:
  /// **'No permission to settle'**
  String get noPermissionToSettle;

  /// No description provided for @pay.
  ///
  /// In en, this message translates to:
  /// **'Pay {value}'**
  String pay(Object value);

  /// No description provided for @printReceipt2.
  ///
  /// In en, this message translates to:
  /// **'Print receipt'**
  String get printReceipt2;

  /// No description provided for @newBill.
  ///
  /// In en, this message translates to:
  /// **'New bill'**
  String get newBill;

  /// No description provided for @history.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get history;

  /// No description provided for @noOpenBills.
  ///
  /// In en, this message translates to:
  /// **'No open bills'**
  String get noOpenBills;

  /// No description provided for @startABillFromATable.
  ///
  /// In en, this message translates to:
  /// **'Start a bill from a table on the floor, a seated reservation, or here.'**
  String get startABillFromATable;

  /// No description provided for @itemsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 item} other{{count} items}}'**
  String itemsCount(num count);

  /// No description provided for @guestsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 guest} other{{count} guests}}'**
  String guestsCount(num count);

  /// No description provided for @msg2.
  ///
  /// In en, this message translates to:
  /// **'{itemCount} · {guests}'**
  String msg2(String itemCount, String guests);

  /// No description provided for @noClosedBills.
  ///
  /// In en, this message translates to:
  /// **'No closed bills'**
  String get noClosedBills;

  /// No description provided for @settledAndVoidedBillsForThis.
  ///
  /// In en, this message translates to:
  /// **'Settled and voided bills for this day appear here.'**
  String get settledAndVoidedBillsForThis;

  /// No description provided for @revenue.
  ///
  /// In en, this message translates to:
  /// **'Revenue'**
  String get revenue;

  /// No description provided for @billsPaid.
  ///
  /// In en, this message translates to:
  /// **'Bills paid'**
  String get billsPaid;

  /// No description provided for @avgBill.
  ///
  /// In en, this message translates to:
  /// **'Avg. bill'**
  String get avgBill;

  /// No description provided for @startBill.
  ///
  /// In en, this message translates to:
  /// **'Start bill'**
  String get startBill;

  /// No description provided for @tables.
  ///
  /// In en, this message translates to:
  /// **'Tables'**
  String get tables;

  /// No description provided for @noTablesConfiguredYetUseThe.
  ///
  /// In en, this message translates to:
  /// **'No tables configured yet — use the floor plan editor.'**
  String get noTablesConfiguredYetUseThe;

  /// No description provided for @hasAnOpenBill.
  ///
  /// In en, this message translates to:
  /// **'Has an open bill'**
  String get hasAnOpenBill;

  /// No description provided for @customerPhoneOptional.
  ///
  /// In en, this message translates to:
  /// **'Customer phone (optional)'**
  String get customerPhoneOptional;

  /// No description provided for @visitsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 visit} other{{count} visits}}'**
  String visitsCount(num count);

  /// No description provided for @msg3.
  ///
  /// In en, this message translates to:
  /// **'{customerName} · {visitCount}'**
  String msg3(Object customerName, String visitCount);

  /// No description provided for @paymentsDoNotCoverTheTotal.
  ///
  /// In en, this message translates to:
  /// **'Payments do not cover the total yet.'**
  String get paymentsDoNotCoverTheTotal;

  /// No description provided for @takePayment.
  ///
  /// In en, this message translates to:
  /// **'Take payment'**
  String get takePayment;

  /// No description provided for @bill2.
  ///
  /// In en, this message translates to:
  /// **'Bill #{billNumber} · {title}'**
  String bill2(Object billNumber, Object title);

  /// No description provided for @complete.
  ///
  /// In en, this message translates to:
  /// **'Complete · {value}'**
  String complete(Object value);

  /// No description provided for @remaining.
  ///
  /// In en, this message translates to:
  /// **'Remaining {value}'**
  String remaining(Object value);

  /// No description provided for @amountDue.
  ///
  /// In en, this message translates to:
  /// **'Amount due'**
  String get amountDue;

  /// No description provided for @change.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get change;

  /// No description provided for @quickCash.
  ///
  /// In en, this message translates to:
  /// **'Quick cash'**
  String get quickCash;

  /// No description provided for @exact.
  ///
  /// In en, this message translates to:
  /// **'Exact'**
  String get exact;

  /// No description provided for @splitPayment.
  ///
  /// In en, this message translates to:
  /// **'Split payment'**
  String get splitPayment;

  /// No description provided for @referenceTrxid.
  ///
  /// In en, this message translates to:
  /// **'Reference / TrxID'**
  String get referenceTrxid;

  /// No description provided for @businessNotFound.
  ///
  /// In en, this message translates to:
  /// **'Business not found.'**
  String get businessNotFound;

  /// No description provided for @unlimited.
  ///
  /// In en, this message translates to:
  /// **'Unlimited'**
  String get unlimited;

  /// No description provided for @restaurantProfileSaved.
  ///
  /// In en, this message translates to:
  /// **'Restaurant profile saved'**
  String get restaurantProfileSaved;

  /// No description provided for @restaurantProfile.
  ///
  /// In en, this message translates to:
  /// **'Restaurant profile'**
  String get restaurantProfile;

  /// No description provided for @onlyOwnersAndManagersCanEdit.
  ///
  /// In en, this message translates to:
  /// **'Only owners and managers can edit the restaurant profile.'**
  String get onlyOwnersAndManagersCanEdit;

  /// No description provided for @shownOnReceiptsAndTheLock.
  ///
  /// In en, this message translates to:
  /// **'Shown on receipts and the lock screen'**
  String get shownOnReceiptsAndTheLock;

  /// No description provided for @name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get name;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @currencyVatAndServiceCharge.
  ///
  /// In en, this message translates to:
  /// **'Currency, VAT and service charge'**
  String get currencyVatAndServiceCharge;

  /// No description provided for @receiptFooter.
  ///
  /// In en, this message translates to:
  /// **'Receipt footer'**
  String get receiptFooter;

  /// No description provided for @defaultsForNewBookings.
  ///
  /// In en, this message translates to:
  /// **'Defaults for new bookings'**
  String get defaultsForNewBookings;

  /// No description provided for @defaultDuration.
  ///
  /// In en, this message translates to:
  /// **'Default duration'**
  String get defaultDuration;

  /// No description provided for @openingHours0000.
  ///
  /// In en, this message translates to:
  /// **'Opening hours: {value}:00 – {value2}:00'**
  String openingHours0000(Object value, Object value2);

  /// No description provided for @customerNameIsRequired.
  ///
  /// In en, this message translates to:
  /// **'Customer name is required.'**
  String get customerNameIsRequired;

  /// No description provided for @enterAValidPhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid phone number.'**
  String get enterAValidPhoneNumber;

  /// No description provided for @aCustomerWithThisPhoneAlready.
  ///
  /// In en, this message translates to:
  /// **'A customer with this phone already exists ({existingName}).'**
  String aCustomerWithThisPhoneAlready(Object existingName);

  /// No description provided for @phoneAlreadyBelongsTo.
  ///
  /// In en, this message translates to:
  /// **'Phone already belongs to {existingName}.'**
  String phoneAlreadyBelongsTo(Object existingName);

  /// No description provided for @customer.
  ///
  /// In en, this message translates to:
  /// **'Customer'**
  String get customer;

  /// No description provided for @customersCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 customer} other{{count} customers}}'**
  String customersCount(num count);

  /// No description provided for @thisRestaurantCanHaveAtMost.
  ///
  /// In en, this message translates to:
  /// **'This restaurant can have at most {maxCustomers}. Ask the platform admin to raise the limit.'**
  String thisRestaurantCanHaveAtMost(String maxCustomers);

  /// No description provided for @addCustomer.
  ///
  /// In en, this message translates to:
  /// **'Add customer'**
  String get addCustomer;

  /// No description provided for @selectACustomer.
  ///
  /// In en, this message translates to:
  /// **'Select a customer'**
  String get selectACustomer;

  /// No description provided for @seeContactDetailsVisitStatsAnd.
  ///
  /// In en, this message translates to:
  /// **'See contact details, visit stats and past reservations.'**
  String get seeContactDetailsVisitStatsAnd;

  /// No description provided for @recentlyActiveFirst.
  ///
  /// In en, this message translates to:
  /// **'Recently active first'**
  String get recentlyActiveFirst;

  /// No description provided for @recentlyActiveFirstMax.
  ///
  /// In en, this message translates to:
  /// **'Recently active first · max {maxCustomers}'**
  String recentlyActiveFirstMax(Object maxCustomers);

  /// No description provided for @searchPhoneOrName.
  ///
  /// In en, this message translates to:
  /// **'Search phone or name…'**
  String get searchPhoneOrName;

  /// No description provided for @noCustomersYet.
  ///
  /// In en, this message translates to:
  /// **'No customers yet'**
  String get noCustomersYet;

  /// No description provided for @noMatchFor.
  ///
  /// In en, this message translates to:
  /// **'No match for “{query}”'**
  String noMatchFor(Object query);

  /// No description provided for @customersAreCreatedAutomaticallyWithReservations.
  ///
  /// In en, this message translates to:
  /// **'Customers are created automatically with reservations, or add one now.'**
  String get customersAreCreatedAutomaticallyWithReservations;

  /// No description provided for @searchMatchesTheStartOfA.
  ///
  /// In en, this message translates to:
  /// **'Search matches the start of a phone number or name.'**
  String get searchMatchesTheStartOfA;

  /// No description provided for @msg4.
  ///
  /// In en, this message translates to:
  /// **'{value} · {visitCount}'**
  String msg4(Object value, String visitCount);

  /// No description provided for @customerNotFound.
  ///
  /// In en, this message translates to:
  /// **'Customer not found'**
  String get customerNotFound;

  /// No description provided for @thisCustomerMayHaveBeenDeleted.
  ///
  /// In en, this message translates to:
  /// **'This customer may have been deleted.'**
  String get thisCustomerMayHaveBeenDeleted;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete {customerName}?'**
  String delete(Object customerName);

  /// No description provided for @theCustomerProfileIsRemovedPast.
  ///
  /// In en, this message translates to:
  /// **'The customer profile is removed. Past reservations and bills are kept.'**
  String get theCustomerProfileIsRemovedPast;

  /// No description provided for @delete2.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete2;

  /// No description provided for @customerDeleted.
  ///
  /// In en, this message translates to:
  /// **'Customer deleted'**
  String get customerDeleted;

  /// No description provided for @vip.
  ///
  /// In en, this message translates to:
  /// **'VIP'**
  String get vip;

  /// No description provided for @newReservation.
  ///
  /// In en, this message translates to:
  /// **'New reservation'**
  String get newReservation;

  /// No description provided for @call.
  ///
  /// In en, this message translates to:
  /// **'Call'**
  String get call;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @deleteCustomer.
  ///
  /// In en, this message translates to:
  /// **'Delete customer'**
  String get deleteCustomer;

  /// No description provided for @reservationsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 reservation} other{{count} reservations}}'**
  String reservationsCount(num count);

  /// No description provided for @frequentNoShowOfConsiderConfirming.
  ///
  /// In en, this message translates to:
  /// **'Frequent no-show: {noShowCount} of {reservationCount}. Consider confirming by phone.'**
  String frequentNoShowOfConsiderConfirming(
    Object noShowCount,
    String reservationCount,
  );

  /// No description provided for @visits.
  ///
  /// In en, this message translates to:
  /// **'Visits'**
  String get visits;

  /// No description provided for @totalSpent.
  ///
  /// In en, this message translates to:
  /// **'Total spent'**
  String get totalSpent;

  /// No description provided for @avgSpend.
  ///
  /// In en, this message translates to:
  /// **'Avg. spend'**
  String get avgSpend;

  /// No description provided for @noShows.
  ///
  /// In en, this message translates to:
  /// **'No-shows'**
  String get noShows;

  /// No description provided for @lastVisit.
  ///
  /// In en, this message translates to:
  /// **'Last visit'**
  String get lastVisit;

  /// No description provided for @preferences.
  ///
  /// In en, this message translates to:
  /// **'Preferences'**
  String get preferences;

  /// No description provided for @birthday.
  ///
  /// In en, this message translates to:
  /// **'Birthday · {value}'**
  String birthday(Object value);

  /// No description provided for @reservationHistory.
  ///
  /// In en, this message translates to:
  /// **'Reservation history'**
  String get reservationHistory;

  /// No description provided for @refresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get refresh;

  /// No description provided for @noReservationsYet.
  ///
  /// In en, this message translates to:
  /// **'No reservations yet.'**
  String get noReservationsYet;

  /// No description provided for @bills.
  ///
  /// In en, this message translates to:
  /// **'Bills'**
  String get bills;

  /// No description provided for @noBillsYet.
  ///
  /// In en, this message translates to:
  /// **'No bills yet.'**
  String get noBillsYet;

  /// No description provided for @family.
  ///
  /// In en, this message translates to:
  /// **'Family'**
  String get family;

  /// No description provided for @vegetarian.
  ///
  /// In en, this message translates to:
  /// **'Vegetarian'**
  String get vegetarian;

  /// No description provided for @customerUpdated.
  ///
  /// In en, this message translates to:
  /// **'Customer updated'**
  String get customerUpdated;

  /// No description provided for @customerAdded.
  ///
  /// In en, this message translates to:
  /// **'Customer added'**
  String get customerAdded;

  /// No description provided for @editCustomer.
  ///
  /// In en, this message translates to:
  /// **'Edit customer'**
  String get editCustomer;

  /// No description provided for @newCustomer.
  ///
  /// In en, this message translates to:
  /// **'New customer'**
  String get newCustomer;

  /// No description provided for @phoneNumberIsRequiredAndMust.
  ///
  /// In en, this message translates to:
  /// **'Phone number is required and must be unique'**
  String get phoneNumberIsRequiredAndMust;

  /// No description provided for @saveCustomer.
  ///
  /// In en, this message translates to:
  /// **'Save customer'**
  String get saveCustomer;

  /// No description provided for @phone2.
  ///
  /// In en, this message translates to:
  /// **'Phone *'**
  String get phone2;

  /// No description provided for @enterAValidPhoneNumber2.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid phone number'**
  String get enterAValidPhoneNumber2;

  /// No description provided for @fullName2.
  ///
  /// In en, this message translates to:
  /// **'Full name *'**
  String get fullName2;

  /// No description provided for @invalidEmail.
  ///
  /// In en, this message translates to:
  /// **'Invalid email'**
  String get invalidEmail;

  /// No description provided for @birthday2.
  ///
  /// In en, this message translates to:
  /// **'Birthday'**
  String get birthday2;

  /// No description provided for @addBirthday.
  ///
  /// In en, this message translates to:
  /// **'Add birthday'**
  String get addBirthday;

  /// No description provided for @vipGuest.
  ///
  /// In en, this message translates to:
  /// **'VIP guest'**
  String get vipGuest;

  /// No description provided for @tags.
  ///
  /// In en, this message translates to:
  /// **'Tags'**
  String get tags;

  /// No description provided for @custom.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get custom;

  /// No description provided for @addTag.
  ///
  /// In en, this message translates to:
  /// **'Add tag'**
  String get addTag;

  /// No description provided for @notesAllergiesPreferences.
  ///
  /// In en, this message translates to:
  /// **'Notes (allergies, preferences…)'**
  String get notesAllergiesPreferences;

  /// No description provided for @goodMorning.
  ///
  /// In en, this message translates to:
  /// **'Good morning'**
  String get goodMorning;

  /// No description provided for @goodAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Good afternoon'**
  String get goodAfternoon;

  /// No description provided for @goodEvening.
  ///
  /// In en, this message translates to:
  /// **'Good evening'**
  String get goodEvening;

  /// No description provided for @todaySRevenue.
  ///
  /// In en, this message translates to:
  /// **'Today\'s revenue'**
  String get todaySRevenue;

  /// No description provided for @billsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 bill} other{{count} bills}}'**
  String billsCount(num count);

  /// No description provided for @avg.
  ///
  /// In en, this message translates to:
  /// **'{bills} · avg {value}'**
  String avg(String bills, Object value);

  /// No description provided for @reservationsToday.
  ///
  /// In en, this message translates to:
  /// **'Reservations today'**
  String get reservationsToday;

  /// No description provided for @coversCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 cover} other{{count} covers}}'**
  String coversCount(num count);

  /// No description provided for @expected.
  ///
  /// In en, this message translates to:
  /// **'{covers} expected'**
  String expected(String covers);

  /// No description provided for @tablesOccupied.
  ///
  /// In en, this message translates to:
  /// **'Tables occupied'**
  String get tablesOccupied;

  /// No description provided for @setUpYourFloorPlan.
  ///
  /// In en, this message translates to:
  /// **'Set up your floor plan'**
  String get setUpYourFloorPlan;

  /// No description provided for @freeNow.
  ///
  /// In en, this message translates to:
  /// **'{value} free now'**
  String freeNow(Object value);

  /// No description provided for @openBills.
  ///
  /// In en, this message translates to:
  /// **'Open bills'**
  String get openBills;

  /// No description provided for @liveFloor.
  ///
  /// In en, this message translates to:
  /// **'Live floor'**
  String get liveFloor;

  /// No description provided for @revenueLast7Days.
  ///
  /// In en, this message translates to:
  /// **'Revenue · last 7 days'**
  String get revenueLast7Days;

  /// No description provided for @upNext.
  ///
  /// In en, this message translates to:
  /// **'Up next'**
  String get upNext;

  /// No description provided for @viewAll.
  ///
  /// In en, this message translates to:
  /// **'View all'**
  String get viewAll;

  /// No description provided for @noMoreArrivalsToday.
  ///
  /// In en, this message translates to:
  /// **'No more arrivals today.'**
  String get noMoreArrivalsToday;

  /// No description provided for @msg5.
  ///
  /// In en, this message translates to:
  /// **'{partySize} · {tablesLabel}'**
  String msg5(String partySize, Object tablesLabel);

  /// No description provided for @lateLabel.
  ///
  /// In en, this message translates to:
  /// **'Late'**
  String get lateLabel;

  /// No description provided for @todayAtAGlance.
  ///
  /// In en, this message translates to:
  /// **'Today at a glance'**
  String get todayAtAGlance;

  /// No description provided for @guestsServed.
  ///
  /// In en, this message translates to:
  /// **'Guests served'**
  String get guestsServed;

  /// No description provided for @discountsGiven.
  ///
  /// In en, this message translates to:
  /// **'Discounts given'**
  String get discountsGiven;

  /// No description provided for @vatCollected.
  ///
  /// In en, this message translates to:
  /// **'VAT collected'**
  String get vatCollected;

  /// No description provided for @cancellationsNoShows.
  ///
  /// In en, this message translates to:
  /// **'Cancellations / no-shows'**
  String get cancellationsNoShows;

  /// No description provided for @voidedBills.
  ///
  /// In en, this message translates to:
  /// **'Voided bills'**
  String get voidedBills;

  /// No description provided for @round.
  ///
  /// In en, this message translates to:
  /// **'Round'**
  String get round;

  /// No description provided for @rectangle.
  ///
  /// In en, this message translates to:
  /// **'Rectangle'**
  String get rectangle;

  /// No description provided for @square.
  ///
  /// In en, this message translates to:
  /// **'Square'**
  String get square;

  /// No description provided for @kitchen.
  ///
  /// In en, this message translates to:
  /// **'Kitchen'**
  String get kitchen;

  /// No description provided for @barCounter.
  ///
  /// In en, this message translates to:
  /// **'Bar counter'**
  String get barCounter;

  /// No description provided for @register.
  ///
  /// In en, this message translates to:
  /// **'Register'**
  String get register;

  /// No description provided for @hostStand.
  ///
  /// In en, this message translates to:
  /// **'Host stand'**
  String get hostStand;

  /// No description provided for @entrance.
  ///
  /// In en, this message translates to:
  /// **'Entrance'**
  String get entrance;

  /// No description provided for @restroom.
  ///
  /// In en, this message translates to:
  /// **'Restroom'**
  String get restroom;

  /// No description provided for @stage.
  ///
  /// In en, this message translates to:
  /// **'Stage'**
  String get stage;

  /// No description provided for @buffet.
  ///
  /// In en, this message translates to:
  /// **'Buffet'**
  String get buffet;

  /// No description provided for @storage.
  ///
  /// In en, this message translates to:
  /// **'Storage'**
  String get storage;

  /// No description provided for @stairs.
  ///
  /// In en, this message translates to:
  /// **'Stairs'**
  String get stairs;

  /// No description provided for @wall.
  ///
  /// In en, this message translates to:
  /// **'Wall'**
  String get wall;

  /// No description provided for @window.
  ///
  /// In en, this message translates to:
  /// **'Window'**
  String get window;

  /// No description provided for @pillar.
  ///
  /// In en, this message translates to:
  /// **'Pillar'**
  String get pillar;

  /// No description provided for @plant.
  ///
  /// In en, this message translates to:
  /// **'Plant'**
  String get plant;

  /// No description provided for @zoneArea.
  ///
  /// In en, this message translates to:
  /// **'Zone / Area'**
  String get zoneArea;

  /// No description provided for @labelIsRequired.
  ///
  /// In en, this message translates to:
  /// **'Label is required'**
  String get labelIsRequired;

  /// No description provided for @anotherTableAlreadyUses.
  ///
  /// In en, this message translates to:
  /// **'Another table already uses \"{trimmed}\"'**
  String anotherTableAlreadyUses(Object trimmed);

  /// No description provided for @available.
  ///
  /// In en, this message translates to:
  /// **'Available'**
  String get available;

  /// No description provided for @reservedSoon.
  ///
  /// In en, this message translates to:
  /// **'Reserved soon'**
  String get reservedSoon;

  /// No description provided for @occupied.
  ///
  /// In en, this message translates to:
  /// **'Occupied'**
  String get occupied;

  /// No description provided for @discardChanges.
  ///
  /// In en, this message translates to:
  /// **'Discard changes?'**
  String get discardChanges;

  /// No description provided for @youHaveUnsavedLayoutChangesLeave.
  ///
  /// In en, this message translates to:
  /// **'You have unsaved layout changes. Leave without saving?'**
  String get youHaveUnsavedLayoutChangesLeave;

  /// No description provided for @discard.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get discard;

  /// No description provided for @floorPlanSaved.
  ///
  /// In en, this message translates to:
  /// **'Floor plan saved'**
  String get floorPlanSaved;

  /// No description provided for @floorsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 floor} other{{count} floors}}'**
  String floorsCount(num count);

  /// No description provided for @thisRestaurantCanHaveAtMost2.
  ///
  /// In en, this message translates to:
  /// **'This restaurant can have at most {maxFloors}. Ask the platform admin to raise the limit.'**
  String thisRestaurantCanHaveAtMost2(String maxFloors);

  /// No description provided for @newFloorArea.
  ///
  /// In en, this message translates to:
  /// **'New floor / area'**
  String get newFloorArea;

  /// No description provided for @nameEGRooftop.
  ///
  /// In en, this message translates to:
  /// **'Name (e.g. Rooftop)'**
  String get nameEGRooftop;

  /// No description provided for @create.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get create;

  /// No description provided for @renameFloor.
  ///
  /// In en, this message translates to:
  /// **'Rename floor'**
  String get renameFloor;

  /// No description provided for @delete3.
  ///
  /// In en, this message translates to:
  /// **'Delete \"{floorName}\"?'**
  String delete3(Object floorName);

  /// No description provided for @allTablesAndStructuresOnThis.
  ///
  /// In en, this message translates to:
  /// **'All tables and structures on this floor will be removed. Existing reservations keep their table names.'**
  String get allTablesAndStructuresOnThis;

  /// No description provided for @deleteFloor.
  ///
  /// In en, this message translates to:
  /// **'Delete floor'**
  String get deleteFloor;

  /// No description provided for @floorPlanEditor.
  ///
  /// In en, this message translates to:
  /// **'Floor plan editor'**
  String get floorPlanEditor;

  /// No description provided for @floorPlanEditingHasBeenTurned.
  ///
  /// In en, this message translates to:
  /// **'Floor plan editing has been turned off for this restaurant by the platform admin.'**
  String get floorPlanEditingHasBeenTurned;

  /// No description provided for @onlyOwnersAndManagersCanEdit2.
  ///
  /// In en, this message translates to:
  /// **'Only owners and managers can edit the floor plan.'**
  String get onlyOwnersAndManagersCanEdit2;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @undoCtrlZ.
  ///
  /// In en, this message translates to:
  /// **'Undo (Ctrl+Z)'**
  String get undoCtrlZ;

  /// No description provided for @snapToGridOn.
  ///
  /// In en, this message translates to:
  /// **'Snap to grid: on'**
  String get snapToGridOn;

  /// No description provided for @snapToGridOff.
  ///
  /// In en, this message translates to:
  /// **'Snap to grid: off'**
  String get snapToGridOff;

  /// No description provided for @createYourFirstFloor.
  ///
  /// In en, this message translates to:
  /// **'Create your first floor'**
  String get createYourFirstFloor;

  /// No description provided for @aFloorIsADiningArea.
  ///
  /// In en, this message translates to:
  /// **'A floor is a dining area such as \"Main hall\" or \"Terrace\". Add tables and structures to it.'**
  String get aFloorIsADiningArea;

  /// No description provided for @thePlatformAdminAllowsAtMost.
  ///
  /// In en, this message translates to:
  /// **'The platform admin allows at most {maxFloors} floor(s) for this restaurant.'**
  String thePlatformAdminAllowsAtMost(Object maxFloors);

  /// No description provided for @addFloor.
  ///
  /// In en, this message translates to:
  /// **'Add floor'**
  String get addFloor;

  /// No description provided for @floorOptions.
  ///
  /// In en, this message translates to:
  /// **'Floor options'**
  String get floorOptions;

  /// No description provided for @canvas.
  ///
  /// In en, this message translates to:
  /// **'Canvas: {pLabel}'**
  String canvas(Object pLabel);

  /// No description provided for @tapAddToPlaceTablesAnd.
  ///
  /// In en, this message translates to:
  /// **'Tap “Add” to place tables and structures'**
  String get tapAddToPlaceTablesAnd;

  /// No description provided for @pickATableOrStructureFrom.
  ///
  /// In en, this message translates to:
  /// **'Pick a table or structure from the left panel'**
  String get pickATableOrStructureFrom;

  /// No description provided for @selectItem.
  ///
  /// In en, this message translates to:
  /// **'Select item'**
  String get selectItem;

  /// No description provided for @edit2.
  ///
  /// In en, this message translates to:
  /// **'Edit {selectedLabel}'**
  String edit2(Object selectedLabel);

  /// No description provided for @zoomIn.
  ///
  /// In en, this message translates to:
  /// **'Zoom in'**
  String get zoomIn;

  /// No description provided for @zoomOut.
  ///
  /// In en, this message translates to:
  /// **'Zoom out'**
  String get zoomOut;

  /// No description provided for @fitToScreen.
  ///
  /// In en, this message translates to:
  /// **'Fit to screen'**
  String get fitToScreen;

  /// No description provided for @availableReservedOccupied.
  ///
  /// In en, this message translates to:
  /// **'{available} available · {reserved} reserved · {occupied} occupied'**
  String availableReservedOccupied(
    Object available,
    Object reserved,
    Object occupied,
  );

  /// No description provided for @editLayout.
  ///
  /// In en, this message translates to:
  /// **'Edit layout'**
  String get editLayout;

  /// No description provided for @reservation.
  ///
  /// In en, this message translates to:
  /// **'Reservation'**
  String get reservation;

  /// No description provided for @noFloorPlanYet.
  ///
  /// In en, this message translates to:
  /// **'No floor plan yet'**
  String get noFloorPlanYet;

  /// No description provided for @designYourDiningRoomAddTables.
  ///
  /// In en, this message translates to:
  /// **'Design your dining room: add tables with chairs, the kitchen, bar and register.'**
  String get designYourDiningRoomAddTables;

  /// No description provided for @openFloorEditor.
  ///
  /// In en, this message translates to:
  /// **'Open floor editor'**
  String get openFloorEditor;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next {value}'**
  String next(Object value);

  /// No description provided for @reserved1h.
  ///
  /// In en, this message translates to:
  /// **'Reserved (< 1h)'**
  String get reserved1h;

  /// No description provided for @seatsForNewTable.
  ///
  /// In en, this message translates to:
  /// **'Seats for new table'**
  String get seatsForNewTable;

  /// No description provided for @structures.
  ///
  /// In en, this message translates to:
  /// **'Structures'**
  String get structures;

  /// No description provided for @add2.
  ///
  /// In en, this message translates to:
  /// **'Add {label}'**
  String add2(Object label);

  /// No description provided for @table.
  ///
  /// In en, this message translates to:
  /// **'Table'**
  String get table;

  /// No description provided for @structure.
  ///
  /// In en, this message translates to:
  /// **'Structure'**
  String get structure;

  /// No description provided for @tableLabel.
  ///
  /// In en, this message translates to:
  /// **'Table label'**
  String get tableLabel;

  /// No description provided for @label.
  ///
  /// In en, this message translates to:
  /// **'Label'**
  String get label;

  /// No description provided for @shape.
  ///
  /// In en, this message translates to:
  /// **'Shape'**
  String get shape;

  /// No description provided for @rect.
  ///
  /// In en, this message translates to:
  /// **'Rect'**
  String get rect;

  /// No description provided for @chairs.
  ///
  /// In en, this message translates to:
  /// **'Chairs'**
  String get chairs;

  /// No description provided for @theTableGrowsAutomaticallyWithThe.
  ///
  /// In en, this message translates to:
  /// **'The table grows automatically with the number of chairs.'**
  String get theTableGrowsAutomaticallyWithThe;

  /// No description provided for @orientation.
  ///
  /// In en, this message translates to:
  /// **'Orientation'**
  String get orientation;

  /// No description provided for @type.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get type;

  /// No description provided for @width.
  ///
  /// In en, this message translates to:
  /// **'Width'**
  String get width;

  /// No description provided for @height.
  ///
  /// In en, this message translates to:
  /// **'Height'**
  String get height;

  /// No description provided for @rotate90.
  ///
  /// In en, this message translates to:
  /// **'Rotate 90°'**
  String get rotate90;

  /// No description provided for @duplicate.
  ///
  /// In en, this message translates to:
  /// **'Duplicate'**
  String get duplicate;

  /// No description provided for @positionSize.
  ///
  /// In en, this message translates to:
  /// **'Position {value}, {value2} · Size {value3}×{value4}'**
  String positionSize(
    Object value,
    Object value2,
    Object value3,
    Object value4,
  );

  /// No description provided for @small.
  ///
  /// In en, this message translates to:
  /// **'Small'**
  String get small;

  /// No description provided for @medium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get medium;

  /// No description provided for @large.
  ///
  /// In en, this message translates to:
  /// **'Large'**
  String get large;

  /// No description provided for @extraLarge.
  ///
  /// In en, this message translates to:
  /// **'Extra large'**
  String get extraLarge;

  /// No description provided for @table2.
  ///
  /// In en, this message translates to:
  /// **'Table {tLabel}'**
  String table2(Object tLabel);

  /// No description provided for @seatsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 seat} other{{count} seats}}'**
  String seatsCount(num count);

  /// No description provided for @msg6.
  ///
  /// In en, this message translates to:
  /// **'{seats} · {tableShapeLabel}'**
  String msg6(String seats, Object tableShapeLabel);

  /// No description provided for @openedBy.
  ///
  /// In en, this message translates to:
  /// **'Opened {value} by {openedByName}'**
  String openedBy(Object value, Object openedByName);

  /// No description provided for @openBill.
  ///
  /// In en, this message translates to:
  /// **'Open bill'**
  String get openBill;

  /// No description provided for @arrivingSoon.
  ///
  /// In en, this message translates to:
  /// **'Arriving soon'**
  String get arrivingSoon;

  /// No description provided for @walkIn.
  ///
  /// In en, this message translates to:
  /// **'Walk-in'**
  String get walkIn;

  /// No description provided for @seatWalkInStartBill.
  ///
  /// In en, this message translates to:
  /// **'Seat walk-in & start bill'**
  String get seatWalkInStartBill;

  /// No description provided for @todaySBookings.
  ///
  /// In en, this message translates to:
  /// **'Today\'s bookings'**
  String get todaySBookings;

  /// No description provided for @noMoreReservationsToday.
  ///
  /// In en, this message translates to:
  /// **'No more reservations today.'**
  String get noMoreReservationsToday;

  /// No description provided for @msg7.
  ///
  /// In en, this message translates to:
  /// **'{partySize} · {statusLabel}'**
  String msg7(String partySize, Object statusLabel);

  /// No description provided for @categoryNameIsRequired.
  ///
  /// In en, this message translates to:
  /// **'Category name is required.'**
  String get categoryNameIsRequired;

  /// No description provided for @moveOrDeleteTheItemsIn.
  ///
  /// In en, this message translates to:
  /// **'Move or delete the items in this category first.'**
  String get moveOrDeleteTheItemsIn;

  /// No description provided for @itemNameIsRequired.
  ///
  /// In en, this message translates to:
  /// **'Item name is required.'**
  String get itemNameIsRequired;

  /// No description provided for @priceCannotBeNegative.
  ///
  /// In en, this message translates to:
  /// **'Price cannot be negative.'**
  String get priceCannotBeNegative;

  /// No description provided for @thisRestaurantCanHaveAtMost3.
  ///
  /// In en, this message translates to:
  /// **'This restaurant can have at most {maxMenuCategories} menu categories. Ask the platform admin to raise the limit.'**
  String thisRestaurantCanHaveAtMost3(Object maxMenuCategories);

  /// No description provided for @newCategory.
  ///
  /// In en, this message translates to:
  /// **'New category'**
  String get newCategory;

  /// No description provided for @nameEGStarters.
  ///
  /// In en, this message translates to:
  /// **'Name (e.g. Starters)'**
  String get nameEGStarters;

  /// No description provided for @thisRestaurantCanHaveAtMost4.
  ///
  /// In en, this message translates to:
  /// **'This restaurant can have at most {maxMenuItems} menu items. Ask the platform admin to raise the limit.'**
  String thisRestaurantCanHaveAtMost4(Object maxMenuItems);

  /// No description provided for @renameCategory.
  ///
  /// In en, this message translates to:
  /// **'Rename category'**
  String get renameCategory;

  /// No description provided for @delete4.
  ///
  /// In en, this message translates to:
  /// **'Delete \"{cName}\"?'**
  String delete4(Object cName);

  /// No description provided for @onlyEmptyCategoriesCanBeDeleted.
  ///
  /// In en, this message translates to:
  /// **'Only empty categories can be deleted.'**
  String get onlyEmptyCategoriesCanBeDeleted;

  /// No description provided for @rename.
  ///
  /// In en, this message translates to:
  /// **'Rename'**
  String get rename;

  /// No description provided for @addCategory.
  ///
  /// In en, this message translates to:
  /// **'Add category'**
  String get addCategory;

  /// No description provided for @buildYourMenu.
  ///
  /// In en, this message translates to:
  /// **'Build your menu'**
  String get buildYourMenu;

  /// No description provided for @createCategoriesStartersMainsDrinksAnd.
  ///
  /// In en, this message translates to:
  /// **'Create categories (Starters, Mains, Drinks…) and add items with prices.'**
  String get createCategoriesStartersMainsDrinksAnd;

  /// No description provided for @noItemsInThisCategory.
  ///
  /// In en, this message translates to:
  /// **'No items in this category'**
  String get noItemsInThisCategory;

  /// No description provided for @noItemsMatch.
  ///
  /// In en, this message translates to:
  /// **'No items match'**
  String get noItemsMatch;

  /// No description provided for @addItem.
  ///
  /// In en, this message translates to:
  /// **'Add item'**
  String get addItem;

  /// No description provided for @categoriesCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 category} other{{count} categories}}'**
  String categoriesCount(num count);

  /// No description provided for @msg8.
  ///
  /// In en, this message translates to:
  /// **'{itemsLength} · {categoriesLength}'**
  String msg8(String itemsLength, String categoriesLength);

  /// No description provided for @max.
  ///
  /// In en, this message translates to:
  /// **'max {maxMenuCategories}'**
  String max(String maxMenuCategories);

  /// No description provided for @max2.
  ///
  /// In en, this message translates to:
  /// **'max {maxMenuItems}'**
  String max2(String maxMenuItems);

  /// No description provided for @searchItemsOrCode.
  ///
  /// In en, this message translates to:
  /// **'Search items or code'**
  String get searchItemsOrCode;

  /// No description provided for @category.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get category;

  /// No description provided for @itemAdded.
  ///
  /// In en, this message translates to:
  /// **'Item added'**
  String get itemAdded;

  /// No description provided for @itemUpdated.
  ///
  /// In en, this message translates to:
  /// **'Item updated'**
  String get itemUpdated;

  /// No description provided for @delete5.
  ///
  /// In en, this message translates to:
  /// **'Delete {itemName}?'**
  String delete5(Object itemName);

  /// No description provided for @existingBillsKeepTheItemName.
  ///
  /// In en, this message translates to:
  /// **'Existing bills keep the item name and price.'**
  String get existingBillsKeepTheItemName;

  /// No description provided for @newMenuItem.
  ///
  /// In en, this message translates to:
  /// **'New menu item'**
  String get newMenuItem;

  /// No description provided for @editMenuItem.
  ///
  /// In en, this message translates to:
  /// **'Edit menu item'**
  String get editMenuItem;

  /// No description provided for @chooseACategory.
  ///
  /// In en, this message translates to:
  /// **'Choose a category'**
  String get chooseACategory;

  /// No description provided for @price.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get price;

  /// No description provided for @enterAPrice.
  ///
  /// In en, this message translates to:
  /// **'Enter a price'**
  String get enterAPrice;

  /// No description provided for @shortCodeOptional.
  ///
  /// In en, this message translates to:
  /// **'Short code (optional)'**
  String get shortCodeOptional;

  /// No description provided for @description.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get description;

  /// No description provided for @spicy.
  ///
  /// In en, this message translates to:
  /// **'Spicy'**
  String get spicy;

  /// No description provided for @partySizeMustBeAtLeast.
  ///
  /// In en, this message translates to:
  /// **'Party size must be at least 1.'**
  String get partySizeMustBeAtLeast;

  /// No description provided for @durationIsTooShort.
  ///
  /// In en, this message translates to:
  /// **'Duration is too short.'**
  String get durationIsTooShort;

  /// No description provided for @selectACustomer2.
  ///
  /// In en, this message translates to:
  /// **'Select a customer.'**
  String get selectACustomer2;

  /// No description provided for @pending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get pending;

  /// No description provided for @confirmed.
  ///
  /// In en, this message translates to:
  /// **'Confirmed'**
  String get confirmed;

  /// No description provided for @seated.
  ///
  /// In en, this message translates to:
  /// **'Seated'**
  String get seated;

  /// No description provided for @completed.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get completed;

  /// No description provided for @cancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get cancelled;

  /// No description provided for @noShow.
  ///
  /// In en, this message translates to:
  /// **'No-show'**
  String get noShow;

  /// No description provided for @online.
  ///
  /// In en, this message translates to:
  /// **'Online'**
  String get online;

  /// No description provided for @socialMedia.
  ///
  /// In en, this message translates to:
  /// **'Social media'**
  String get socialMedia;

  /// No description provided for @none.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get none;

  /// No description provided for @anniversary.
  ///
  /// In en, this message translates to:
  /// **'Anniversary'**
  String get anniversary;

  /// No description provided for @business.
  ///
  /// In en, this message translates to:
  /// **'Business'**
  String get business;

  /// No description provided for @dateNight.
  ///
  /// In en, this message translates to:
  /// **'Date night'**
  String get dateNight;

  /// No description provided for @celebration.
  ///
  /// In en, this message translates to:
  /// **'Celebration'**
  String get celebration;

  /// No description provided for @noTable.
  ///
  /// In en, this message translates to:
  /// **'No table'**
  String get noTable;

  /// No description provided for @cancelReservation.
  ///
  /// In en, this message translates to:
  /// **'Cancel reservation?'**
  String get cancelReservation;

  /// No description provided for @markAsNoShow.
  ///
  /// In en, this message translates to:
  /// **'Mark as no-show?'**
  String get markAsNoShow;

  /// No description provided for @theTablesWillBeReleased.
  ///
  /// In en, this message translates to:
  /// **'{customerName} · {partySize}. The tables will be released.'**
  String theTablesWillBeReleased(Object customerName, String partySize);

  /// No description provided for @cancelBooking.
  ///
  /// In en, this message translates to:
  /// **'Cancel booking'**
  String get cancelBooking;

  /// No description provided for @markNoShow.
  ///
  /// In en, this message translates to:
  /// **'Mark no-show'**
  String get markNoShow;

  /// No description provided for @keep.
  ///
  /// In en, this message translates to:
  /// **'Keep'**
  String get keep;

  /// No description provided for @guestSeated.
  ///
  /// In en, this message translates to:
  /// **'Guest seated'**
  String get guestSeated;

  /// No description provided for @seatedBillOpened.
  ///
  /// In en, this message translates to:
  /// **'Seated {customerName} · bill opened'**
  String seatedBillOpened(Object customerName);

  /// No description provided for @markedAs.
  ///
  /// In en, this message translates to:
  /// **'Marked as {value}'**
  String markedAs(Object value);

  /// No description provided for @doubleBooking.
  ///
  /// In en, this message translates to:
  /// **'Double booking'**
  String get doubleBooking;

  /// No description provided for @tableIsAlreadyBookedInThis.
  ///
  /// In en, this message translates to:
  /// **'Table {labels} is already booked in this time window. Save anyway?'**
  String tableIsAlreadyBookedInThis(Object labels);

  /// No description provided for @saveAnyway.
  ///
  /// In en, this message translates to:
  /// **'Save anyway'**
  String get saveAnyway;

  /// No description provided for @noTableAssigned.
  ///
  /// In en, this message translates to:
  /// **'No table assigned'**
  String get noTableAssigned;

  /// No description provided for @saveThisReservationWithoutATable.
  ///
  /// In en, this message translates to:
  /// **'Save this reservation without a table? You can assign one later.'**
  String get saveThisReservationWithoutATable;

  /// No description provided for @reservationUpdated.
  ///
  /// In en, this message translates to:
  /// **'Reservation updated'**
  String get reservationUpdated;

  /// No description provided for @reservationBookedFor.
  ///
  /// In en, this message translates to:
  /// **'Reservation booked for {customerName}'**
  String reservationBookedFor(Object customerName);

  /// No description provided for @guest.
  ///
  /// In en, this message translates to:
  /// **'Guest'**
  String get guest;

  /// No description provided for @searchByPhoneOrNameDetails.
  ///
  /// In en, this message translates to:
  /// **'Search by phone or name — details fill in automatically'**
  String get searchByPhoneOrNameDetails;

  /// No description provided for @guestName.
  ///
  /// In en, this message translates to:
  /// **'Guest name *'**
  String get guestName;

  /// No description provided for @emailOptional.
  ///
  /// In en, this message translates to:
  /// **'Email (optional)'**
  String get emailOptional;

  /// No description provided for @aNewCustomerProfileWillBe.
  ///
  /// In en, this message translates to:
  /// **'A new customer profile will be created (or matched by phone) on save.'**
  String get aNewCustomerProfileWillBe;

  /// No description provided for @booking.
  ///
  /// In en, this message translates to:
  /// **'Booking'**
  String get booking;

  /// No description provided for @partySize.
  ///
  /// In en, this message translates to:
  /// **'Party size'**
  String get partySize;

  /// No description provided for @duration.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get duration;

  /// No description provided for @availabilityCheckedForTheSelectedTime.
  ///
  /// In en, this message translates to:
  /// **'Availability checked for the selected time'**
  String get availabilityCheckedForTheSelectedTime;

  /// No description provided for @noFreeTableFitsAtThis.
  ///
  /// In en, this message translates to:
  /// **'No free table fits {partySize} at this time.'**
  String noFreeTableFitsAtThis(String partySize);

  /// No description provided for @auto.
  ///
  /// In en, this message translates to:
  /// **'Auto'**
  String get auto;

  /// No description provided for @noTableSelected.
  ///
  /// In en, this message translates to:
  /// **'No table selected'**
  String get noTableSelected;

  /// No description provided for @forLabel.
  ///
  /// In en, this message translates to:
  /// **'{seats} for {partySize}'**
  String forLabel(String seats, String partySize);

  /// No description provided for @chooseOnFloorPlan.
  ///
  /// In en, this message translates to:
  /// **'Choose on floor plan'**
  String get chooseOnFloorPlan;

  /// No description provided for @details.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get details;

  /// No description provided for @status.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get status;

  /// No description provided for @source.
  ///
  /// In en, this message translates to:
  /// **'Source'**
  String get source;

  /// No description provided for @occasion.
  ///
  /// In en, this message translates to:
  /// **'Occasion'**
  String get occasion;

  /// No description provided for @notesSpecialRequests.
  ///
  /// In en, this message translates to:
  /// **'Notes / special requests'**
  String get notesSpecialRequests;

  /// No description provided for @selectAReturningGuestToSee.
  ///
  /// In en, this message translates to:
  /// **'Select a returning guest to see their visits and previous reservations.'**
  String get selectAReturningGuestToSee;

  /// No description provided for @editReservation.
  ///
  /// In en, this message translates to:
  /// **'Edit reservation'**
  String get editReservation;

  /// No description provided for @changeStatus.
  ///
  /// In en, this message translates to:
  /// **'Change status'**
  String get changeStatus;

  /// No description provided for @mark.
  ///
  /// In en, this message translates to:
  /// **'Mark {value}'**
  String mark(Object value);

  /// No description provided for @book.
  ///
  /// In en, this message translates to:
  /// **'Book'**
  String get book;

  /// No description provided for @bookingsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 booking} other{{count} bookings}}'**
  String bookingsCount(num count);

  /// No description provided for @msg9.
  ///
  /// In en, this message translates to:
  /// **'{activeLength} · {covers}'**
  String msg9(String activeLength, String covers);

  /// No description provided for @list.
  ///
  /// In en, this message translates to:
  /// **'List'**
  String get list;

  /// No description provided for @timeline.
  ///
  /// In en, this message translates to:
  /// **'Timeline'**
  String get timeline;

  /// No description provided for @noReservations.
  ///
  /// In en, this message translates to:
  /// **'No reservations'**
  String get noReservations;

  /// No description provided for @nothingBookedForInThisView.
  ///
  /// In en, this message translates to:
  /// **'Nothing booked for {value} in this view.'**
  String nothingBookedForInThisView(Object value);

  /// No description provided for @returningGuest.
  ///
  /// In en, this message translates to:
  /// **'Returning guest'**
  String get returningGuest;

  /// No description provided for @bookings.
  ///
  /// In en, this message translates to:
  /// **'Bookings'**
  String get bookings;

  /// No description provided for @spent.
  ///
  /// In en, this message translates to:
  /// **'Spent'**
  String get spent;

  /// No description provided for @previousReservations.
  ///
  /// In en, this message translates to:
  /// **'Previous reservations'**
  String get previousReservations;

  /// No description provided for @couldNotLoadHistory.
  ///
  /// In en, this message translates to:
  /// **'Could not load history'**
  String get couldNotLoadHistory;

  /// No description provided for @firstReservationForThisGuest.
  ///
  /// In en, this message translates to:
  /// **'First reservation for this guest.'**
  String get firstReservationForThisGuest;

  /// No description provided for @pax.
  ///
  /// In en, this message translates to:
  /// **'{value} · {value2} · {partySize} pax · {tablesLabel}'**
  String pax(Object value, Object value2, Object partySize, Object tablesLabel);

  /// No description provided for @previousDay.
  ///
  /// In en, this message translates to:
  /// **'Previous day'**
  String get previousDay;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @nextDay.
  ///
  /// In en, this message translates to:
  /// **'Next day'**
  String get nextDay;

  /// No description provided for @callGuest.
  ///
  /// In en, this message translates to:
  /// **'Call guest'**
  String get callGuest;

  /// No description provided for @seat.
  ///
  /// In en, this message translates to:
  /// **'Seat'**
  String get seat;

  /// No description provided for @complete2.
  ///
  /// In en, this message translates to:
  /// **'Complete'**
  String get complete2;

  /// No description provided for @noFreeTableCombinationSeats.
  ///
  /// In en, this message translates to:
  /// **'No free table combination seats {partySize}.'**
  String noFreeTableCombinationSeats(Object partySize);

  /// No description provided for @booked.
  ///
  /// In en, this message translates to:
  /// **'Booked {value}'**
  String booked(Object value);

  /// No description provided for @selected.
  ///
  /// In en, this message translates to:
  /// **'Selected'**
  String get selected;

  /// No description provided for @selectTables.
  ///
  /// In en, this message translates to:
  /// **'Select tables'**
  String get selectTables;

  /// No description provided for @msg10.
  ///
  /// In en, this message translates to:
  /// **'{partySize} · {windowLabel}'**
  String msg10(String partySize, Object windowLabel);

  /// No description provided for @listView.
  ///
  /// In en, this message translates to:
  /// **'List view'**
  String get listView;

  /// No description provided for @mapView.
  ///
  /// In en, this message translates to:
  /// **'Map view'**
  String get mapView;

  /// No description provided for @noTablesConfigured.
  ///
  /// In en, this message translates to:
  /// **'No tables configured'**
  String get noTablesConfigured;

  /// No description provided for @createTablesInTheFloorPlan.
  ///
  /// In en, this message translates to:
  /// **'Create tables in the floor plan editor first.'**
  String get createTablesInTheFloorPlan;

  /// No description provided for @ofLabel.
  ///
  /// In en, this message translates to:
  /// **'{seats} of {partySize}'**
  String ofLabel(Object seats, String partySize);

  /// No description provided for @autoAssign.
  ///
  /// In en, this message translates to:
  /// **'Auto-assign'**
  String get autoAssign;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @diagnostics.
  ///
  /// In en, this message translates to:
  /// **'Diagnostics'**
  String get diagnostics;

  /// No description provided for @onlyThePlatformSuperAdminCan.
  ///
  /// In en, this message translates to:
  /// **'Only the platform super admin can view diagnostics.'**
  String get onlyThePlatformSuperAdminCan;

  /// No description provided for @changePin.
  ///
  /// In en, this message translates to:
  /// **'Change PIN'**
  String get changePin;

  /// No description provided for @appearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearance;

  /// No description provided for @system.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get system;

  /// No description provided for @light.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get light;

  /// No description provided for @dark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get dark;

  /// No description provided for @security.
  ///
  /// In en, this message translates to:
  /// **'Security'**
  String get security;

  /// No description provided for @autoLock.
  ///
  /// In en, this message translates to:
  /// **'Auto-lock'**
  String get autoLock;

  /// No description provided for @lockTheAppAfterInactivityOn.
  ///
  /// In en, this message translates to:
  /// **'Lock the app after inactivity on this device'**
  String get lockTheAppAfterInactivityOn;

  /// No description provided for @never.
  ///
  /// In en, this message translates to:
  /// **'Never'**
  String get never;

  /// No description provided for @lockNow.
  ///
  /// In en, this message translates to:
  /// **'Lock now'**
  String get lockNow;

  /// No description provided for @handTheDeviceToAnotherStaff.
  ///
  /// In en, this message translates to:
  /// **'Hand the device to another staff member'**
  String get handTheDeviceToAnotherStaff;

  /// No description provided for @nameAddressVatServiceChargeHours.
  ///
  /// In en, this message translates to:
  /// **'Name, address, VAT, service charge, hours'**
  String get nameAddressVatServiceChargeHours;

  /// No description provided for @addStaffRolesAndLockScreen.
  ///
  /// In en, this message translates to:
  /// **'Add staff, roles and lock-screen PINs'**
  String get addStaffRolesAndLockScreen;

  /// No description provided for @tablesChairsKitchenBarRegister.
  ///
  /// In en, this message translates to:
  /// **'Tables, chairs, kitchen, bar, register…'**
  String get tablesChairsKitchenBarRegister;

  /// No description provided for @categoriesItemsAndPrices.
  ///
  /// In en, this message translates to:
  /// **'Categories, items and prices'**
  String get categoriesItemsAndPrices;

  /// No description provided for @device.
  ///
  /// In en, this message translates to:
  /// **'Device'**
  String get device;

  /// No description provided for @businessId.
  ///
  /// In en, this message translates to:
  /// **'Business ID'**
  String get businessId;

  /// No description provided for @copy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get copy;

  /// No description provided for @businessIdCopied.
  ///
  /// In en, this message translates to:
  /// **'Business ID copied'**
  String get businessIdCopied;

  /// No description provided for @rebuildCustomerSearchIndex.
  ///
  /// In en, this message translates to:
  /// **'Rebuild customer search index'**
  String get rebuildCustomerSearchIndex;

  /// No description provided for @runOnceAfterImportingCustomersFrom.
  ///
  /// In en, this message translates to:
  /// **'Run once after importing customers from another system'**
  String get runOnceAfterImportingCustomersFrom;

  /// No description provided for @diagnosticsLogs.
  ///
  /// In en, this message translates to:
  /// **'Diagnostics & logs'**
  String get diagnosticsLogs;

  /// No description provided for @deactivateThisDevice.
  ///
  /// In en, this message translates to:
  /// **'Deactivate this device'**
  String get deactivateThisDevice;

  /// No description provided for @deactivateDevice.
  ///
  /// In en, this message translates to:
  /// **'Deactivate device?'**
  String get deactivateDevice;

  /// No description provided for @thisDeviceWillBeUnlinkedA.
  ///
  /// In en, this message translates to:
  /// **'This device will be unlinked. A staff username and PIN will be required to activate it again.'**
  String get thisDeviceWillBeUnlinkedA;

  /// No description provided for @deactivate.
  ///
  /// In en, this message translates to:
  /// **'Deactivate'**
  String get deactivate;

  /// No description provided for @rebuildSearchIndex.
  ///
  /// In en, this message translates to:
  /// **'Rebuild search index?'**
  String get rebuildSearchIndex;

  /// No description provided for @everyCustomerDocumentIsReadOnce.
  ///
  /// In en, this message translates to:
  /// **'Every customer document is read once and patched if needed. With ~17k customers this uses ~17k reads (and up to 17k writes) of your daily Firestore quota. Only run it after an import.'**
  String get everyCustomerDocumentIsReadOnce;

  /// No description provided for @runNow.
  ///
  /// In en, this message translates to:
  /// **'Run now'**
  String get runNow;

  /// No description provided for @starting.
  ///
  /// In en, this message translates to:
  /// **'Starting…'**
  String get starting;

  /// No description provided for @scannedUpdated.
  ///
  /// In en, this message translates to:
  /// **'Scanned {scanned} · updated {patched}'**
  String scannedUpdated(Object scanned, Object patched);

  /// No description provided for @doneScannedUpdated.
  ///
  /// In en, this message translates to:
  /// **'Done: scanned {scanned}, updated {patched}'**
  String doneScannedUpdated(Object scanned, Object patched);

  /// No description provided for @relTomorrow.
  ///
  /// In en, this message translates to:
  /// **'Tomorrow'**
  String get relTomorrow;

  /// No description provided for @relYesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get relYesterday;

  /// No description provided for @relJustNow.
  ///
  /// In en, this message translates to:
  /// **'just now'**
  String get relJustNow;

  /// No description provided for @relMinutesAgo.
  ///
  /// In en, this message translates to:
  /// **'{count}m ago'**
  String relMinutesAgo(num count);

  /// No description provided for @relHoursAgo.
  ///
  /// In en, this message translates to:
  /// **'{count}h ago'**
  String relHoursAgo(num count);

  /// No description provided for @relDaysAgo.
  ///
  /// In en, this message translates to:
  /// **'{count}d ago'**
  String relDaysAgo(num count);

  /// No description provided for @durationMinutes.
  ///
  /// In en, this message translates to:
  /// **'{count}m'**
  String durationMinutes(num count);

  /// No description provided for @durationHours.
  ///
  /// In en, this message translates to:
  /// **'{count}h'**
  String durationHours(num count);

  /// No description provided for @durationHoursMinutes.
  ///
  /// In en, this message translates to:
  /// **'{hours}h {minutes}m'**
  String durationHoursMinutes(num hours, num minutes);

  /// No description provided for @minutesShort.
  ///
  /// In en, this message translates to:
  /// **'{count} min'**
  String minutesShort(num count);

  /// No description provided for @stateOn.
  ///
  /// In en, this message translates to:
  /// **'on'**
  String get stateOn;

  /// No description provided for @stateOff.
  ///
  /// In en, this message translates to:
  /// **'off'**
  String get stateOff;

  /// No description provided for @unlimitedFloors.
  ///
  /// In en, this message translates to:
  /// **'Unlimited floors'**
  String get unlimitedFloors;

  /// No description provided for @unlimitedCustomers.
  ///
  /// In en, this message translates to:
  /// **'Unlimited customers'**
  String get unlimitedCustomers;

  /// No description provided for @tablesCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 table} other{{count} tables}}'**
  String tablesCount(num count);

  /// No description provided for @unsavedChanges.
  ///
  /// In en, this message translates to:
  /// **'Unsaved changes'**
  String get unsavedChanges;

  /// No description provided for @thisBusiness.
  ///
  /// In en, this message translates to:
  /// **'this business'**
  String get thisBusiness;

  /// No description provided for @restaurantEnabled.
  ///
  /// In en, this message translates to:
  /// **'{name} enabled'**
  String restaurantEnabled(String name);

  /// No description provided for @restaurantSuspended.
  ///
  /// In en, this message translates to:
  /// **'{name} suspended'**
  String restaurantSuspended(String name);

  /// No description provided for @adminRestaurantsSummary.
  ///
  /// In en, this message translates to:
  /// **'{restaurants} · {active} active'**
  String adminRestaurantsSummary(String restaurants, num active);

  /// No description provided for @adminRestaurantsShownSummary.
  ///
  /// In en, this message translates to:
  /// **'{restaurants} · {active} active · {shown} shown'**
  String adminRestaurantsShownSummary(
    String restaurants,
    num active,
    num shown,
  );

  /// No description provided for @adminAccessSummary.
  ///
  /// In en, this message translates to:
  /// **'Layout {layout} · {floors} · Menu {menu} · {customers}'**
  String adminAccessSummary(
    String layout,
    String floors,
    String menu,
    String customers,
  );

  /// No description provided for @billsPendingSummary.
  ///
  /// In en, this message translates to:
  /// **'{open} open · {amount} pending'**
  String billsPendingSummary(num open, String amount);

  /// No description provided for @billTableLabel.
  ///
  /// In en, this message translates to:
  /// **'Table {tables}'**
  String billTableLabel(String tables);

  /// No description provided for @seatGuestName.
  ///
  /// In en, this message translates to:
  /// **'Seat {name}'**
  String seatGuestName(String name);

  /// No description provided for @tableAlreadyBooked.
  ///
  /// In en, this message translates to:
  /// **'{tables} already booked at {time} ({customer}).'**
  String tableAlreadyBooked(String tables, String time, String customer);

  /// No description provided for @unlinkFromBusiness.
  ///
  /// In en, this message translates to:
  /// **'Unlink from {business}'**
  String unlinkFromBusiness(String business);

  /// No description provided for @restaurantsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 restaurant} other{{count} restaurants}}'**
  String restaurantsCount(num count);

  /// No description provided for @languageSection.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageSection;

  /// No description provided for @languageFollowDevice.
  ///
  /// In en, this message translates to:
  /// **'Follow device language'**
  String get languageFollowDevice;

  /// No description provided for @languageSectionHint.
  ///
  /// In en, this message translates to:
  /// **'Choose the language used across the app.'**
  String get languageSectionHint;

  /// No description provided for @splashTagline.
  ///
  /// In en, this message translates to:
  /// **'Reservations · Floor · Billing'**
  String get splashTagline;

  /// No description provided for @country.
  ///
  /// In en, this message translates to:
  /// **'Country'**
  String get country;

  /// No description provided for @selectCountry.
  ///
  /// In en, this message translates to:
  /// **'Select country'**
  String get selectCountry;

  /// No description provided for @searchCountries.
  ///
  /// In en, this message translates to:
  /// **'Search by name or code'**
  String get searchCountries;

  /// No description provided for @noCountriesFound.
  ///
  /// In en, this message translates to:
  /// **'No countries match your search'**
  String get noCountriesFound;

  /// No description provided for @changeCountryCode.
  ///
  /// In en, this message translates to:
  /// **'Change country code, currently {country} {dialCode}'**
  String changeCountryCode(String country, String dialCode);

  /// No description provided for @enterAPhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter a phone number'**
  String get enterAPhoneNumber;

  /// No description provided for @invalidPhoneForCountry.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid {country} number, or start with + and the country code'**
  String invalidPhoneForCountry(String country);

  /// No description provided for @countryHelper.
  ///
  /// In en, this message translates to:
  /// **'Sets the default country code for phone numbers and the currency'**
  String get countryHelper;

  /// No description provided for @filterUpcoming.
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get filterUpcoming;

  /// No description provided for @filterFinished.
  ///
  /// In en, this message translates to:
  /// **'Finished'**
  String get filterFinished;

  /// No description provided for @slotThisBooking.
  ///
  /// In en, this message translates to:
  /// **'This booking'**
  String get slotThisBooking;

  /// No description provided for @slotFree.
  ///
  /// In en, this message translates to:
  /// **'Free for this time'**
  String get slotFree;

  /// No description provided for @slotTaken.
  ///
  /// In en, this message translates to:
  /// **'Taken at this time'**
  String get slotTaken;

  /// No description provided for @slotSuggested.
  ///
  /// In en, this message translates to:
  /// **'Suggested'**
  String get slotSuggested;

  /// No description provided for @slotBooked.
  ///
  /// In en, this message translates to:
  /// **'Booked'**
  String get slotBooked;

  /// No description provided for @slotClash.
  ///
  /// In en, this message translates to:
  /// **'Overlaps another booking'**
  String get slotClash;

  /// No description provided for @selectBookingHint.
  ///
  /// In en, this message translates to:
  /// **'Select a booking to see its tables on the floor'**
  String get selectBookingHint;

  /// No description provided for @backToList.
  ///
  /// In en, this message translates to:
  /// **'Back to list'**
  String get backToList;

  /// No description provided for @clearSelection.
  ///
  /// In en, this message translates to:
  /// **'Clear selection'**
  String get clearSelection;

  /// No description provided for @accountMenu.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get accountMenu;

  /// No description provided for @filterDeleted.
  ///
  /// In en, this message translates to:
  /// **'Deleted'**
  String get filterDeleted;

  /// No description provided for @deleteReservationTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete reservation?'**
  String get deleteReservationTitle;

  /// No description provided for @deleteReservationMessage.
  ///
  /// In en, this message translates to:
  /// **'{customerName} · {partySize}. The booking will be marked as deleted and its tables released for this time. You can restore it later.'**
  String deleteReservationMessage(String customerName, String partySize);

  /// No description provided for @reservationDeleted.
  ///
  /// In en, this message translates to:
  /// **'Reservation deleted'**
  String get reservationDeleted;

  /// No description provided for @restoreReservationTitle.
  ///
  /// In en, this message translates to:
  /// **'Restore reservation?'**
  String get restoreReservationTitle;

  /// No description provided for @restoreReservationMessage.
  ///
  /// In en, this message translates to:
  /// **'{customerName} · {partySize}. The booking becomes active again and takes back its tables if they are still free.'**
  String restoreReservationMessage(String customerName, String partySize);

  /// No description provided for @restore.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get restore;

  /// No description provided for @reservationRestored.
  ///
  /// In en, this message translates to:
  /// **'Reservation restored'**
  String get reservationRestored;

  /// No description provided for @restoredTablesTaken.
  ///
  /// In en, this message translates to:
  /// **'Restored without {tables}: already booked by someone else. Assign new tables.'**
  String restoredTablesTaken(String tables);

  /// No description provided for @cannotDeleteSeatedReservation.
  ///
  /// In en, this message translates to:
  /// **'Seated or completed reservations are part of the billing record and can\'t be deleted.'**
  String get cannotDeleteSeatedReservation;

  /// No description provided for @reservationIsDeletedRestoreFirst.
  ///
  /// In en, this message translates to:
  /// **'This reservation is deleted. Restore it before editing.'**
  String get reservationIsDeletedRestoreFirst;

  /// No description provided for @activityTitle.
  ///
  /// In en, this message translates to:
  /// **'Activity'**
  String get activityTitle;

  /// No description provided for @activitySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Who created, changed or deleted this booking'**
  String get activitySubtitle;

  /// No description provided for @activityEmpty.
  ///
  /// In en, this message translates to:
  /// **'No activity recorded yet'**
  String get activityEmpty;

  /// No description provided for @logCreatedBy.
  ///
  /// In en, this message translates to:
  /// **'Created by {name}'**
  String logCreatedBy(String name);

  /// No description provided for @logUpdatedBy.
  ///
  /// In en, this message translates to:
  /// **'Updated by {name}'**
  String logUpdatedBy(String name);

  /// No description provided for @logStatusChangedBy.
  ///
  /// In en, this message translates to:
  /// **'Status changed by {name}'**
  String logStatusChangedBy(String name);

  /// No description provided for @logDeletedBy.
  ///
  /// In en, this message translates to:
  /// **'Deleted by {name}'**
  String logDeletedBy(String name);

  /// No description provided for @logRestoredBy.
  ///
  /// In en, this message translates to:
  /// **'Restored by {name}'**
  String logRestoredBy(String name);

  /// No description provided for @logUnknownUser.
  ///
  /// In en, this message translates to:
  /// **'Unknown user'**
  String get logUnknownUser;

  /// No description provided for @logChange.
  ///
  /// In en, this message translates to:
  /// **'{field}: {from} → {to}'**
  String logChange(String field, String from, String to);

  /// No description provided for @logEmptyValue.
  ///
  /// In en, this message translates to:
  /// **'none'**
  String get logEmptyValue;

  /// No description provided for @logFieldGuest.
  ///
  /// In en, this message translates to:
  /// **'Guest'**
  String get logFieldGuest;

  /// No description provided for @logFieldPhone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get logFieldPhone;

  /// No description provided for @logFieldPartySize.
  ///
  /// In en, this message translates to:
  /// **'Party size'**
  String get logFieldPartySize;

  /// No description provided for @logFieldTime.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get logFieldTime;

  /// No description provided for @logFieldDuration.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get logFieldDuration;

  /// No description provided for @logFieldTables.
  ///
  /// In en, this message translates to:
  /// **'Tables'**
  String get logFieldTables;

  /// No description provided for @logFieldStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get logFieldStatus;

  /// No description provided for @logFieldSource.
  ///
  /// In en, this message translates to:
  /// **'Source'**
  String get logFieldSource;

  /// No description provided for @logFieldOccasion.
  ///
  /// In en, this message translates to:
  /// **'Occasion'**
  String get logFieldOccasion;

  /// No description provided for @logFieldNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get logFieldNotes;

  /// No description provided for @deletedByOn.
  ///
  /// In en, this message translates to:
  /// **'Deleted by {name} · {when}'**
  String deletedByOn(String name, String when);

  /// No description provided for @deletedBanner.
  ///
  /// In en, this message translates to:
  /// **'This reservation is deleted. It no longer holds its tables.'**
  String get deletedBanner;

  /// No description provided for @adminDataTitle.
  ///
  /// In en, this message translates to:
  /// **'Data & backup'**
  String get adminDataTitle;

  /// No description provided for @dataIntro.
  ///
  /// In en, this message translates to:
  /// **'Download a backup, restore one, or clear records. Staff accounts and the restaurant profile are never changed.'**
  String get dataIntro;

  /// No description provided for @dataOverviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Records'**
  String get dataOverviewTitle;

  /// No description provided for @dataOverviewSubtitle.
  ///
  /// In en, this message translates to:
  /// **'What this restaurant has stored right now.'**
  String get dataOverviewSubtitle;

  /// No description provided for @dataRecordsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No records} =1{1 record} other{{count} records}}'**
  String dataRecordsCount(int count);

  /// No description provided for @dataTotalRecords.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No records in total} =1{1 record in total} other{{count} records in total}}'**
  String dataTotalRecords(int count);

  /// No description provided for @dataEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No records yet'**
  String get dataEmptyTitle;

  /// No description provided for @dataEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'This restaurant has no data. You can restore a backup below.'**
  String get dataEmptyMessage;

  /// No description provided for @dataScopeReservations.
  ///
  /// In en, this message translates to:
  /// **'Reservations'**
  String get dataScopeReservations;

  /// No description provided for @dataScopeReservationsHint.
  ///
  /// In en, this message translates to:
  /// **'Bookings and their activity history'**
  String get dataScopeReservationsHint;

  /// No description provided for @dataScopeCustomers.
  ///
  /// In en, this message translates to:
  /// **'Customers'**
  String get dataScopeCustomers;

  /// No description provided for @dataScopeCustomersHint.
  ///
  /// In en, this message translates to:
  /// **'Guest records'**
  String get dataScopeCustomersHint;

  /// No description provided for @dataScopeFloorPlan.
  ///
  /// In en, this message translates to:
  /// **'Floor plan'**
  String get dataScopeFloorPlan;

  /// No description provided for @dataScopeFloorPlanHint.
  ///
  /// In en, this message translates to:
  /// **'Floors, tables and walls'**
  String get dataScopeFloorPlanHint;

  /// No description provided for @dataScopeMenu.
  ///
  /// In en, this message translates to:
  /// **'Menu'**
  String get dataScopeMenu;

  /// No description provided for @dataScopeMenuHint.
  ///
  /// In en, this message translates to:
  /// **'Categories and items'**
  String get dataScopeMenuHint;

  /// No description provided for @dataScopeBills.
  ///
  /// In en, this message translates to:
  /// **'Bills'**
  String get dataScopeBills;

  /// No description provided for @dataScopeBillsHint.
  ///
  /// In en, this message translates to:
  /// **'Bills and the bill number counter'**
  String get dataScopeBillsHint;

  /// No description provided for @dataScopeStatistics.
  ///
  /// In en, this message translates to:
  /// **'Statistics'**
  String get dataScopeStatistics;

  /// No description provided for @dataScopeStatisticsHint.
  ///
  /// In en, this message translates to:
  /// **'Daily dashboard figures'**
  String get dataScopeStatisticsHint;

  /// No description provided for @dataClearScopeAction.
  ///
  /// In en, this message translates to:
  /// **'Clear {scope}'**
  String dataClearScopeAction(String scope);

  /// No description provided for @dataClearScopeTitle.
  ///
  /// In en, this message translates to:
  /// **'Clear {scope}?'**
  String dataClearScopeTitle(String scope);

  /// No description provided for @dataClearScopeMessage.
  ///
  /// In en, this message translates to:
  /// **'This permanently deletes {count} from {restaurant}. It cannot be undone. Download a backup first if you might need them.'**
  String dataClearScopeMessage(String count, String restaurant);

  /// No description provided for @dataDeletePermanently.
  ///
  /// In en, this message translates to:
  /// **'Delete permanently'**
  String get dataDeletePermanently;

  /// No description provided for @dataCleared.
  ///
  /// In en, this message translates to:
  /// **'{scope} cleared.'**
  String dataCleared(String scope);

  /// No description provided for @dataClearedAll.
  ///
  /// In en, this message translates to:
  /// **'All data cleared.'**
  String get dataClearedAll;

  /// No description provided for @dataClearAllTitle.
  ///
  /// In en, this message translates to:
  /// **'Clear all data?'**
  String get dataClearAllTitle;

  /// No description provided for @dataClearAllMessage.
  ///
  /// In en, this message translates to:
  /// **'This permanently deletes every reservation, customer, floor, menu item, bill and statistic of {restaurant}. Staff accounts and the restaurant profile are kept. It cannot be undone.'**
  String dataClearAllMessage(String restaurant);

  /// No description provided for @dataClearAllButton.
  ///
  /// In en, this message translates to:
  /// **'Clear everything'**
  String get dataClearAllButton;

  /// No description provided for @dataDangerTitle.
  ///
  /// In en, this message translates to:
  /// **'Danger zone'**
  String get dataDangerTitle;

  /// No description provided for @dataDangerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Permanently removes all records of this restaurant.'**
  String get dataDangerSubtitle;

  /// No description provided for @dataTypeNameToConfirm.
  ///
  /// In en, this message translates to:
  /// **'Type {name} to confirm'**
  String dataTypeNameToConfirm(String name);

  /// No description provided for @dataAdminPin.
  ///
  /// In en, this message translates to:
  /// **'Admin PIN'**
  String get dataAdminPin;

  /// No description provided for @dataAdminPinHelp.
  ///
  /// In en, this message translates to:
  /// **'Enter your super admin PIN to confirm.'**
  String get dataAdminPinHelp;

  /// No description provided for @dataBackupTitle.
  ///
  /// In en, this message translates to:
  /// **'Backup'**
  String get dataBackupTitle;

  /// No description provided for @dataBackupSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Save a copy of this restaurant data to a file.'**
  String get dataBackupSubtitle;

  /// No description provided for @dataBackupIncludes.
  ///
  /// In en, this message translates to:
  /// **'Includes reservations with their history, customers, floor plan, menu, bills and statistics. Staff accounts and PINs are not included.'**
  String get dataBackupIncludes;

  /// No description provided for @dataBackupDownload.
  ///
  /// In en, this message translates to:
  /// **'Download backup'**
  String get dataBackupDownload;

  /// No description provided for @dataBackupSaved.
  ///
  /// In en, this message translates to:
  /// **'Backup saved.'**
  String get dataBackupSaved;

  /// No description provided for @dataRestoreTitle.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get dataRestoreTitle;

  /// No description provided for @dataRestoreSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Load records from a backup file.'**
  String get dataRestoreSubtitle;

  /// No description provided for @dataRestoreExplain.
  ///
  /// In en, this message translates to:
  /// **'Choose a backup file made by TableNext. You will see what it contains before anything is changed.'**
  String get dataRestoreExplain;

  /// No description provided for @dataRestoreChoose.
  ///
  /// In en, this message translates to:
  /// **'Choose backup file'**
  String get dataRestoreChoose;

  /// No description provided for @dataRestorePreviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Restore this backup?'**
  String get dataRestorePreviewTitle;

  /// No description provided for @dataRestorePreviewMessage.
  ///
  /// In en, this message translates to:
  /// **'Review the backup below. It will be written into {restaurant}.'**
  String dataRestorePreviewMessage(String restaurant);

  /// No description provided for @dataRestoreFrom.
  ///
  /// In en, this message translates to:
  /// **'From {name}, saved {date}'**
  String dataRestoreFrom(String name, String date);

  /// No description provided for @dataRestoreDifferentRestaurant.
  ///
  /// In en, this message translates to:
  /// **'This backup was taken from {source}, not {target}. Its records will be written into {target}.'**
  String dataRestoreDifferentRestaurant(String source, String target);

  /// No description provided for @dataRestoreModeReplace.
  ///
  /// In en, this message translates to:
  /// **'Replace'**
  String get dataRestoreModeReplace;

  /// No description provided for @dataRestoreModeMerge.
  ///
  /// In en, this message translates to:
  /// **'Add to current'**
  String get dataRestoreModeMerge;

  /// No description provided for @dataRestoreModeReplaceHint.
  ///
  /// In en, this message translates to:
  /// **'The restaurant ends up exactly as the backup. Records that are not in the backup are deleted.'**
  String get dataRestoreModeReplaceHint;

  /// No description provided for @dataRestoreModeMergeHint.
  ///
  /// In en, this message translates to:
  /// **'Records with the same ID are overwritten. Everything else stays.'**
  String get dataRestoreModeMergeHint;

  /// No description provided for @dataRestoreButton.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get dataRestoreButton;

  /// No description provided for @dataRestored.
  ///
  /// In en, this message translates to:
  /// **'{written, plural, =1{Restored 1 record.} other{Restored {written} records.}}'**
  String dataRestored(int written);

  /// No description provided for @dataRestoredAndRemoved.
  ///
  /// In en, this message translates to:
  /// **'{written, plural, =1{Restored 1 record} other{Restored {written} records}}, removed {removed}.'**
  String dataRestoredAndRemoved(int written, int removed);

  /// No description provided for @dataTaskChecking.
  ///
  /// In en, this message translates to:
  /// **'Checking connection…'**
  String get dataTaskChecking;

  /// No description provided for @dataTaskReading.
  ///
  /// In en, this message translates to:
  /// **'Reading records…'**
  String get dataTaskReading;

  /// No description provided for @dataTaskWriting.
  ///
  /// In en, this message translates to:
  /// **'Writing records…'**
  String get dataTaskWriting;

  /// No description provided for @dataTaskDeleting.
  ///
  /// In en, this message translates to:
  /// **'Deleting records…'**
  String get dataTaskDeleting;

  /// No description provided for @dataProgressKeepOpen.
  ///
  /// In en, this message translates to:
  /// **'Keep this screen open until it finishes.'**
  String get dataProgressKeepOpen;

  /// No description provided for @dataBackupNotABackup.
  ///
  /// In en, this message translates to:
  /// **'This file is not a TableNext backup.'**
  String get dataBackupNotABackup;

  /// No description provided for @dataBackupNewerVersion.
  ///
  /// In en, this message translates to:
  /// **'This backup was made by a newer version of the app. Update the app and try again.'**
  String get dataBackupNewerVersion;

  /// No description provided for @dataBackupCorrupted.
  ///
  /// In en, this message translates to:
  /// **'This backup file is damaged or was edited, so it cannot be restored.'**
  String get dataBackupCorrupted;

  /// No description provided for @dataBackupInvalid.
  ///
  /// In en, this message translates to:
  /// **'This backup contains data that cannot be restored.'**
  String get dataBackupInvalid;

  /// No description provided for @dataBackupTooLarge.
  ///
  /// In en, this message translates to:
  /// **'This backup file is too large.'**
  String get dataBackupTooLarge;

  /// No description provided for @restaurantSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Restaurant settings'**
  String get restaurantSettingsTitle;

  /// No description provided for @settingsRestaurantActive.
  ///
  /// In en, this message translates to:
  /// **'Restaurant active'**
  String get settingsRestaurantActive;

  /// No description provided for @settingsActiveHint.
  ///
  /// In en, this message translates to:
  /// **'Staff can unlock their devices and use the app.'**
  String get settingsActiveHint;

  /// No description provided for @settingsSuspendedHint.
  ///
  /// In en, this message translates to:
  /// **'Suspended. Staff cannot unlock their devices. No data is deleted.'**
  String get settingsSuspendedHint;

  /// No description provided for @settingsResetPinHint.
  ///
  /// In en, this message translates to:
  /// **'Give a locked-out owner a new PIN.'**
  String get settingsResetPinHint;

  /// No description provided for @settingsDataHint.
  ///
  /// In en, this message translates to:
  /// **'Back up, restore or clear this restaurant\'s records.'**
  String get settingsDataHint;

  /// No description provided for @settingsOn.
  ///
  /// In en, this message translates to:
  /// **'On'**
  String get settingsOn;

  /// No description provided for @settingsOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get settingsOff;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'bn', 'de', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'bn':
      return AppLocalizationsBn();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
