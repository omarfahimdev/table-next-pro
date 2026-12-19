// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bengali Bangla (`bn`).
class AppLocalizationsBn extends AppLocalizations {
  AppLocalizationsBn([String locale = 'bn']) : super(locale);

  @override
  String get more => 'আরও';

  @override
  String get lock => 'লক';

  @override
  String get superAdmin => 'সুপার অ্যাডমিন';

  @override
  String superAdminViewing(Object businessName) {
    return 'সুপার অ্যাডমিন · $businessName দেখছেন';
  }

  @override
  String get allRestaurants => 'সব রেস্তোরাঁ';

  @override
  String get lockScreen => 'লক স্ক্রিন';

  @override
  String get dashboard => 'ড্যাশবোর্ড';

  @override
  String get floor => 'ফ্লোর';

  @override
  String get reservations => 'রিজার্ভেশন';

  @override
  String get billing => 'বিলিং';

  @override
  String get customers => 'গ্রাহক';

  @override
  String get menu => 'মেনু';

  @override
  String get settings => 'সেটিংস';

  @override
  String get youAppearToBeOfflineChanges =>
      'আপনি অফলাইনে আছেন বলে মনে হচ্ছে। সংযোগ ফিরে এলে পরিবর্তনগুলো সিঙ্ক হবে।';

  @override
  String get theRequestedRecordWasNotFound =>
      'অনুরোধ করা রেকর্ডটি পাওয়া যায়নি।';

  @override
  String get youDoNotHavePermissionTo => 'এই কাজটি করার অনুমতি আপনার নেই।';

  @override
  String get invalidCredentials => 'অবৈধ লগইন তথ্য।';

  @override
  String get somethingWentWrongPleaseTryAgain =>
      'কিছু একটা সমস্যা হয়েছে। অনুগ্রহ করে আবার চেষ্টা করুন।';

  @override
  String get thisRecordAlreadyExists => 'এই রেকর্ডটি আগে থেকেই আছে।';

  @override
  String get theDatabaseRejectedTheRequestFailed =>
      'ডাটাবেস অনুরোধটি প্রত্যাখ্যান করেছে (পূর্বশর্ত ব্যর্থ)।';

  @override
  String aDatabaseErrorOccurred(Object code) {
    return 'ডাটাবেসে একটি ত্রুটি ঘটেছে ($code)।';
  }

  @override
  String get unknownError => 'অজানা ত্রুটি';

  @override
  String pinMustBeDigits(Object pinLength) {
    return 'পিন অবশ্যই $pinLength সংখ্যার হতে হবে';
  }

  @override
  String get pinCannotBeTheSameDigit =>
      'পিনে একই সংখ্যা বারবার ব্যবহার করা যাবে না';

  @override
  String get pinCannotBeASimpleSequence =>
      'পিন সহজ ক্রম (যেমন 1234) হতে পারবে না';

  @override
  String get clear => 'মুছুন';

  @override
  String get close => 'বন্ধ করুন';

  @override
  String get confirm => 'নিশ্চিত করুন';

  @override
  String get cancel => 'বাতিল';

  @override
  String get save => 'সংরক্ষণ';

  @override
  String get offlineModeChangesAreSavedOn =>
      'অফলাইন মোড — পরিবর্তনগুলো এই ডিভাইসে সংরক্ষিত হবে এবং স্বয়ংক্রিয়ভাবে সিঙ্ক হবে।';

  @override
  String get youAreOffline => 'আপনি অফলাইনে আছেন';

  @override
  String get somethingWentWrong => 'কিছু একটা সমস্যা হয়েছে';

  @override
  String get tryAgain => 'আবার চেষ্টা করুন';

  @override
  String get noOwnerAccountWasFoundFor =>
      'এই রেস্তোরাঁর জন্য কোনো মালিকের অ্যাকাউন্ট পাওয়া যায়নি।';

  @override
  String suspend(Object businessName) {
    return '$businessName স্থগিত করবেন?';
  }

  @override
  String get staffAtThisRestaurantWillNot =>
      'আবার চালু না করা পর্যন্ত এই রেস্তোরাঁর কর্মীরা তাদের ডিভাইস আনলক করতে পারবেন না। কোনো ডেটা মুছে যাবে না।';

  @override
  String get suspend2 => 'স্থগিত করুন';

  @override
  String accessUpdatedFor(Object businessName) {
    return '$businessName-এর অ্যাক্সেস আপডেট হয়েছে';
  }

  @override
  String get ownerPinUpdated => 'মালিকের পিন আপডেট হয়েছে';

  @override
  String get changeMyPin => 'আমার পিন পরিবর্তন করুন';

  @override
  String get thisIsThePinYouUse =>
      'এই সুপার অ্যাডমিন ডিভাইস আনলক করতে আপনি এই পিনটি ব্যবহার করেন।';

  @override
  String get updatePin => 'পিন আপডেট করুন';

  @override
  String get superAdminPinUpdated => 'সুপার অ্যাডমিনের পিন আপডেট হয়েছে';

  @override
  String get signOutOfThePlatform => 'প্ল্যাটফর্ম থেকে সাইন আউট করবেন?';

  @override
  String get thisDeviceWillBeUnlinkedFrom =>
      'এই ডিভাইসটি আপনার সুপার অ্যাডমিন অ্যাকাউন্ট থেকে বিচ্ছিন্ন হবে। ইউজারনেম ও পিন দিয়ে আবার সাইন ইন করতে পারবেন।';

  @override
  String get signOut => 'সাইন আউট';

  @override
  String get restaurants => 'রেস্তোরাঁ';

  @override
  String get platformAdministration => 'প্ল্যাটফর্ম ব্যবস্থাপনা';

  @override
  String signedInAsSuperAdmin(Object userName) {
    return '$userName হিসেবে সাইন ইন করা · সুপার অ্যাডমিন';
  }

  @override
  String get newRestaurant => 'নতুন রেস্তোরাঁ';

  @override
  String get searchByNamePhoneOrAddress => 'নাম, ফোন বা ঠিকানা দিয়ে খুঁজুন';

  @override
  String noRestaurantMatches(Object query) {
    return '“$query”-এর সাথে মেলে এমন কোনো রেস্তোরাঁ নেই।';
  }

  @override
  String get active => 'সক্রিয়';

  @override
  String get suspended => 'স্থগিত';

  @override
  String get openDashboard => 'ড্যাশবোর্ড খুলুন';

  @override
  String get accessLimits => 'অ্যাক্সেস ও সীমা';

  @override
  String get resetOwnerPin => 'মালিকের পিন রিসেট করুন';

  @override
  String get noRestaurantsYet => 'এখনো কোনো রেস্তোরাঁ নেই';

  @override
  String get createTheFirstRestaurantAndIts =>
      'প্রথম রেস্তোরাঁ ও তার মালিকের অ্যাকাউন্ট তৈরি করুন।';

  @override
  String get couldNotLoadRestaurants => 'রেস্তোরাঁগুলো লোড করা যায়নি';

  @override
  String get retry => 'আবার চেষ্টা করুন';

  @override
  String aNewPinForTheOwner(Object restaurantName) {
    return '$restaurantName-এর মালিকের জন্য নতুন পিন। এটি দিয়ে তিনি সঙ্গে সঙ্গে ডিভাইস আনলক করতে পারবেন।';
  }

  @override
  String get resetPin => 'পিন রিসেট করুন';

  @override
  String get newPin => 'নতুন পিন';

  @override
  String get confirmPin => 'পিন নিশ্চিত করুন';

  @override
  String get pinsDoNotMatch => 'পিন দুটি মেলেনি';

  @override
  String theseLimitsApplyToTheRestaurant(Object businessName) {
    return '$businessName · এই সীমা রেস্তোরাঁর মালিক ও কর্মীদের জন্য প্রযোজ্য। সুপার অ্যাডমিনদের কোনো সীমা নেই।';
  }

  @override
  String get floorPlan => 'ফ্লোর প্ল্যান';

  @override
  String get allowFloorPlanEditing => 'ফ্লোর প্ল্যান সম্পাদনার অনুমতি দিন';

  @override
  String get turnOffToMakeTheLayout =>
      'এই রেস্তোরাঁর জন্য লেআউট শুধু দেখার উপযোগী করতে বন্ধ করুন।';

  @override
  String get maximumFloors => 'সর্বোচ্চ ফ্লোর';

  @override
  String get eG2 => 'যেমন: 2';

  @override
  String get includesAddingAndAccessingFloors =>
      'ফ্লোর যোগ করা ও দেখা এর অন্তর্ভুক্ত।';

  @override
  String get allowMenuEditing => 'মেনু সম্পাদনার অনুমতি দিন';

  @override
  String get turnOffToMakeCategoriesAnd =>
      'ক্যাটাগরি ও আইটেম শুধু দেখার উপযোগী করতে বন্ধ করুন।';

  @override
  String get maxCategories => 'সর্বোচ্চ ক্যাটাগরি';

  @override
  String get eG10 => 'যেমন: 10';

  @override
  String get maxItems => 'সর্বোচ্চ আইটেম';

  @override
  String get eG120 => 'যেমন: 120';

  @override
  String get maximumCustomers => 'সর্বোচ্চ গ্রাহক';

  @override
  String get eG500 => 'যেমন: 500';

  @override
  String get blocksManuallyAddingCustomersOnceThe =>
      'সীমা পূর্ণ হলে হাতে গ্রাহক যোগ করা বন্ধ থাকবে।';

  @override
  String get showRebuildCustomerSearchIndex =>
      '“গ্রাহক সার্চ ইনডেক্স পুনর্নির্মাণ” দেখান';

  @override
  String get ifOffOnlyASuperAdmin =>
      'বন্ধ থাকলে শুধু সুপার অ্যাডমিন সার্চ ইনডেক্স পুনর্নির্মাণ করতে পারবেন। ডায়াগনস্টিকস ও লগ সবসময় শুধু সুপার অ্যাডমিনের জন্য।';

  @override
  String get leaveEmptyForUnlimited => 'সীমাহীন করতে খালি রাখুন';

  @override
  String get incorrectUsernameOrPin => 'ইউজারনেম বা পিন ভুল।';

  @override
  String get incorrectPin => 'পিন ভুল।';

  @override
  String get usernameMustBeAtLeast3 => 'ইউজারনেম কমপক্ষে 3 অক্ষরের হতে হবে।';

  @override
  String get thisUsernameIsAlreadyTaken => 'এই ইউজারনেমটি আগেই নেওয়া হয়েছে।';

  @override
  String get thisPinIsAlreadyUsedBy =>
      'এই পিনটি অন্য একজন কর্মী ইতিমধ্যে ব্যবহার করছেন। অন্য একটি পিন বেছে নিন।';

  @override
  String get owner => 'মালিক';

  @override
  String get manager => 'ম্যানেজার';

  @override
  String get host => 'হোস্ট';

  @override
  String get cashier => 'ক্যাশিয়ার';

  @override
  String get waiter => 'ওয়েটার';

  @override
  String get superAdmin2 => 'সুপার অ্যাডমিন';

  @override
  String get platformOwnerAllRestaurantsAndAll =>
      'প্ল্যাটফর্ম মালিক: সব রেস্তোরাঁ ও সব সেটিংস';

  @override
  String get fullAccessExceptPlatformDiagnostics =>
      'প্ল্যাটফর্ম ডায়াগনস্টিকস ছাড়া সম্পূর্ণ অ্যাক্সেস';

  @override
  String get everythingExceptDiagnostics => 'ডায়াগনস্টিকস ছাড়া সবকিছু';

  @override
  String get reservationsCustomersAndOpeningTables =>
      'রিজার্ভেশন, গ্রাহক ও টেবিল খোলা';

  @override
  String get billingPaymentsReservationsAndReports =>
      'বিলিং, পেমেন্ট, রিজার্ভেশন ও রিপোর্ট';

  @override
  String get takingOrdersAndReservations => 'অর্ডার ও রিজার্ভেশন নেওয়া';

  @override
  String get thisBusinessAccountIsInactivePlease =>
      'এই ব্যবসার অ্যাকাউন্টটি নিষ্ক্রিয়। অনুগ্রহ করে সাপোর্টের সাথে যোগাযোগ করুন।';

  @override
  String get deviceIsNotActivated => 'ডিভাইসটি সক্রিয় করা হয়নি।';

  @override
  String get invalidProvisioningCode => 'প্রভিশনিং কোড অবৈধ।';

  @override
  String get provisioningIsDisabled => 'প্রভিশনিং বন্ধ আছে।';

  @override
  String tooManyAttemptsTryAgainIn(Object value) {
    return 'অনেকবার চেষ্টা করা হয়েছে। $value সেকেন্ড পরে আবার চেষ্টা করুন।';
  }

  @override
  String get activateThisDevice => 'এই ডিভাইস সক্রিয় করুন';

  @override
  String get signInWithYourUsernameAnd =>
      'ইউজারনেম ও পিন দিয়ে সাইন ইন করুন। কর্মীরা এই ডিভাইসটি তাদের রেস্তোরাঁর সাথে যুক্ত করেন; সুপার অ্যাডমিনরা প্ল্যাটফর্ম ড্যাশবোর্ড পান।';

  @override
  String get username => 'ইউজারনেম';

  @override
  String get enterYourUsername => 'আপনার ইউজারনেম লিখুন';

  @override
  String get pin => 'পিন';

  @override
  String get activateDevice => 'ডিভাইস সক্রিয় করুন';

  @override
  String createdTheOwnerCanActivateTheir(Object businessName) {
    return '$businessName তৈরি হয়েছে। মালিক এখন তার ডিভাইস সক্রিয় করতে পারবেন।';
  }

  @override
  String get requiredLabel => 'আবশ্যক';

  @override
  String get addANewRestaurant => 'নতুন রেস্তোরাঁ\nযোগ করুন।';

  @override
  String get openYourRestaurant => 'আপনার রেস্তোরাঁ\nখুলুন।';

  @override
  String get createTheRestaurantWorkspaceAndIts =>
      'রেস্তোরাঁর ওয়ার্কস্পেস ও মালিকের অ্যাকাউন্ট তৈরি করুন। আপনার দেওয়া ইউজারনেম ও পিন দিয়ে মালিক নিজের ডিভাইসে সাইন ইন করবেন।';

  @override
  String get createTheBusinessWorkspaceAndThe =>
      'ব্যবসার ওয়ার্কস্পেস ও মালিকের অ্যাকাউন্ট তৈরি করুন। পরে কর্মী, টেবিল ও মেনু যোগ করতে পারবেন।';

  @override
  String get authorisation => 'অনুমোদন';

  @override
  String get provisioningCode => 'প্রভিশনিং কোড';

  @override
  String get restaurant => 'রেস্তোরাঁ';

  @override
  String get restaurantName => 'রেস্তোরাঁর নাম';

  @override
  String get phone => 'ফোন';

  @override
  String get address => 'ঠিকানা';

  @override
  String get currencyCode => 'মুদ্রার কোড';

  @override
  String get symbol => 'প্রতীক';

  @override
  String get vatTax => 'ভ্যাট / ট্যাক্স %';

  @override
  String get serviceCharge => 'সার্ভিস চার্জ %';

  @override
  String get ownerAccount => 'মালিকের অ্যাকাউন্ট';

  @override
  String get fullName => 'পুরো নাম';

  @override
  String get usedOncePerDeviceToActivate =>
      'প্রতিটি ডিভাইস সক্রিয় করতে একবার ব্যবহার হয়';

  @override
  String get atLeast3Characters => 'কমপক্ষে 3টি অক্ষর';

  @override
  String get createRestaurant => 'রেস্তোরাঁ তৈরি করুন';

  @override
  String superAdminEnterYourDigitPin(Object pinLength) {
    return 'সুপার অ্যাডমিন · আপনার $pinLength সংখ্যার পিন দিন';
  }

  @override
  String enterYourDigitPin(Object pinLength) {
    return 'আপনার $pinLength সংখ্যার পিন দিন';
  }

  @override
  String get staffPins => 'কর্মী ও পিন';

  @override
  String get addStaff => 'কর্মী যোগ করুন';

  @override
  String get restricted => 'সীমাবদ্ধ';

  @override
  String get onlyOwnersAndManagersCanManage =>
      'শুধু মালিক ও ম্যানেজাররা কর্মী পরিচালনা করতে পারেন।';

  @override
  String get noStaffYet => 'এখনো কোনো কর্মী নেই';

  @override
  String get addYourTeamSoEveryoneCan =>
      'আপনার টিম যোগ করুন, যাতে সবাই নিজের পিন দিয়ে আনলক করতে পারেন।';

  @override
  String get you => 'আপনি';

  @override
  String get disabled => 'নিষ্ক্রিয়';

  @override
  String lastIn(Object value) {
    return 'সর্বশেষ $value';
  }

  @override
  String disable(Object firstName) {
    return '$firstName-কে নিষ্ক্রিয় করবেন?';
  }

  @override
  String get theyWillNoLongerBeAble =>
      'তিনি আর পিন দিয়ে অ্যাপ আনলক করতে পারবেন না।';

  @override
  String get disable2 => 'নিষ্ক্রিয় করুন';

  @override
  String get runYourFloorWithConfidence => 'আত্মবিশ্বাসের সাথে\nফ্লোর চালান।';

  @override
  String get reservationsLiveTableStatusCustomersAnd =>
      'রিজার্ভেশন, লাইভ টেবিল স্ট্যাটাস, গ্রাহক ও বিলিং — সব ডিভাইসে সিঙ্কে।';

  @override
  String get floorPlans => 'ফ্লোর প্ল্যান';

  @override
  String get realtimeSync => 'রিয়েলটাইম সিঙ্ক';

  @override
  String get onlyAnOwnerCanAssignThe =>
      'শুধু মালিকই ‘মালিক’ ভূমিকা দিতে পারেন।';

  @override
  String get staffMemberUpdated => 'কর্মীর তথ্য আপডেট হয়েছে';

  @override
  String get staffMemberAdded => 'কর্মী যোগ করা হয়েছে';

  @override
  String get editStaffMember => 'কর্মী সম্পাদনা করুন';

  @override
  String get addStaffMember => 'কর্মী যোগ করুন';

  @override
  String get eachStaffMemberUnlocksTheApp =>
      'প্রতিটি কর্মী নিজের পিন দিয়ে অ্যাপ আনলক করেন';

  @override
  String get uniqueAcrossAllRestaurantsUsedTo =>
      'সব রেস্তোরাঁয় অনন্য; ডিভাইস সক্রিয় করতে ব্যবহৃত হয়';

  @override
  String get phoneOptional => 'ফোন (ঐচ্ছিক)';

  @override
  String get role => 'ভূমিকা';

  @override
  String get newPinLeaveEmptyToKeep => 'নতুন পিন (আগেরটি রাখতে খালি রাখুন)';

  @override
  String get thisBillIsAlreadyClosed => 'এই বিলটি ইতিমধ্যে বন্ধ করা হয়েছে।';

  @override
  String get addAtLeastOneItem => 'কমপক্ষে একটি আইটেম যোগ করুন।';

  @override
  String get paymentsDoNotCoverTheBill =>
      'পেমেন্টে বিলের মোট টাকা পূরণ হচ্ছে না।';

  @override
  String get onlyOpenBillsCanBeVoided => 'শুধু খোলা বিল বাতিল করা যায়।';

  @override
  String get open => 'খোলা';

  @override
  String get paid => 'পরিশোধিত';

  @override
  String get voidLabel => 'বাতিল';

  @override
  String get dineIn => 'ডাইন-ইন';

  @override
  String get takeaway => 'টেকঅ্যাওয়ে';

  @override
  String get delivery => 'ডেলিভারি';

  @override
  String get cash => 'নগদ';

  @override
  String get card => 'কার্ড';

  @override
  String get mobileBanking => 'মোবাইল ব্যাংকিং';

  @override
  String get other => 'অন্যান্য';

  @override
  String get sessionExpiredUnlockAgain => 'সেশন শেষ হয়ে গেছে। আবার আনলক করুন।';

  @override
  String get selectAtLeastOneTableFor =>
      'ডাইন-ইনের জন্য কমপক্ষে একটি টেবিল বেছে নিন।';

  @override
  String get addItemsBeforeTakingPayment =>
      'পেমেন্ট নেওয়ার আগে আইটেম যোগ করুন।';

  @override
  String paymentComplete(Object value) {
    return 'পেমেন্ট সম্পন্ন · $value';
  }

  @override
  String get printReceipt => 'রসিদ প্রিন্ট করবেন?';

  @override
  String billHasBeenSettled(Object billNumber) {
    return 'বিল #$billNumber পরিশোধ হয়েছে।';
  }

  @override
  String get print => 'প্রিন্ট';

  @override
  String get notNow => 'এখন নয়';

  @override
  String get discountCannotExceed100 => 'ছাড় 100%-এর বেশি হতে পারে না';

  @override
  String noteFor(Object itemName) {
    return '$itemName-এর জন্য নোট';
  }

  @override
  String get eGNoOnionExtraSpicy => 'যেমন: পেঁয়াজ ছাড়া, বেশি ঝাল';

  @override
  String voidBill(Object billNumber) {
    return 'বিল #$billNumber বাতিল করবেন?';
  }

  @override
  String get reason => 'কারণ';

  @override
  String get voidBill2 => 'বিল বাতিল করুন';

  @override
  String get pleaseGiveAReason => 'অনুগ্রহ করে একটি কারণ লিখুন';

  @override
  String get billVoided => 'বিল বাতিল হয়েছে';

  @override
  String get billNotFound => 'বিল পাওয়া যায়নি';

  @override
  String bill(Object billNumber) {
    return 'বিল #$billNumber';
  }

  @override
  String get sharePdf => 'PDF শেয়ার করুন';

  @override
  String ticket(Object itemCount) {
    return 'টিকিট ($itemCount)';
  }

  @override
  String get discount => 'ছাড়';

  @override
  String get percent => 'শতাংশ %';

  @override
  String amount(Object currencySymbol) {
    return 'পরিমাণ $currencySymbol';
  }

  @override
  String get percentage => 'শতাংশ';

  @override
  String get amount2 => 'পরিমাণ';

  @override
  String get remove => 'সরান';

  @override
  String get apply => 'প্রয়োগ করুন';

  @override
  String get searchMenuOrTypeCode => 'মেনু খুঁজুন বা কোড লিখুন…';

  @override
  String get all => 'সব';

  @override
  String get noMenuItems => 'মেনুতে কোনো আইটেম নেই';

  @override
  String get addItemsInTheMenuSection => 'মেনু বিভাগে আইটেম যোগ করুন।';

  @override
  String get soldOut => 'শেষ';

  @override
  String opened(Object value) {
    return 'খোলা হয়েছে $value';
  }

  @override
  String get saving => 'সংরক্ষণ হচ্ছে…';

  @override
  String get guests => 'অতিথি';

  @override
  String get noItemsYet => 'এখনো কোনো আইটেম নেই';

  @override
  String get tapMenuItemsToAddThem =>
      'এই বিলে যোগ করতে মেনু আইটেমে ট্যাপ করুন।';

  @override
  String get subtotal => 'সাবটোটাল';

  @override
  String discount2(Object value) {
    return 'ছাড় ($value%)';
  }

  @override
  String get add => 'যোগ করুন';

  @override
  String serviceCharge2(Object value) {
    return 'সার্ভিস চার্জ ($value%)';
  }

  @override
  String vat(Object value) {
    return 'ভ্যাট ($value%)';
  }

  @override
  String get total => 'মোট';

  @override
  String paid2(Object methodLabel) {
    return 'পরিশোধিত · $methodLabel';
  }

  @override
  String voidReason(Object voidReason) {
    return 'বাতিলের কারণ: $voidReason';
  }

  @override
  String get noPermissionToSettle => 'পরিশোধ করার অনুমতি নেই';

  @override
  String pay(Object value) {
    return '$value পরিশোধ করুন';
  }

  @override
  String get printReceipt2 => 'রসিদ প্রিন্ট করুন';

  @override
  String get newBill => 'নতুন বিল';

  @override
  String get history => 'ইতিহাস';

  @override
  String get noOpenBills => 'কোনো খোলা বিল নেই';

  @override
  String get startABillFromATable =>
      'ফ্লোরের কোনো টেবিল, বসানো রিজার্ভেশন বা এখান থেকে বিল শুরু করুন।';

  @override
  String itemsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি আইটেম',
      one: '1টি আইটেম',
    );
    return '$_temp0';
  }

  @override
  String guestsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count জন অতিথি',
      one: '1 জন অতিথি',
    );
    return '$_temp0';
  }

  @override
  String msg2(String itemCount, String guests) {
    return '$itemCount · $guests';
  }

  @override
  String get noClosedBills => 'কোনো বন্ধ বিল নেই';

  @override
  String get settledAndVoidedBillsForThis =>
      'এই দিনের পরিশোধিত ও বাতিল বিল এখানে দেখা যাবে।';

  @override
  String get revenue => 'আয়';

  @override
  String get billsPaid => 'পরিশোধিত বিল';

  @override
  String get avgBill => 'গড় বিল';

  @override
  String get startBill => 'বিল শুরু করুন';

  @override
  String get tables => 'টেবিল';

  @override
  String get noTablesConfiguredYetUseThe =>
      'এখনো কোনো টেবিল সেট করা হয়নি — ফ্লোর প্ল্যান এডিটর ব্যবহার করুন।';

  @override
  String get hasAnOpenBill => 'একটি খোলা বিল আছে';

  @override
  String get customerPhoneOptional => 'গ্রাহকের ফোন (ঐচ্ছিক)';

  @override
  String visitsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count বার ভিজিট',
      one: '1 বার ভিজিট',
    );
    return '$_temp0';
  }

  @override
  String msg3(Object customerName, String visitCount) {
    return '$customerName · $visitCount';
  }

  @override
  String get paymentsDoNotCoverTheTotal => 'পেমেন্টে এখনো মোট টাকা পূরণ হয়নি।';

  @override
  String get takePayment => 'পেমেন্ট নিন';

  @override
  String bill2(Object billNumber, Object title) {
    return 'বিল #$billNumber · $title';
  }

  @override
  String complete(Object value) {
    return 'সম্পন্ন করুন · $value';
  }

  @override
  String remaining(Object value) {
    return 'বাকি $value';
  }

  @override
  String get amountDue => 'প্রদেয় পরিমাণ';

  @override
  String get change => 'ফেরত';

  @override
  String get quickCash => 'দ্রুত নগদ';

  @override
  String get exact => 'সঠিক পরিমাণ';

  @override
  String get splitPayment => 'পেমেন্ট ভাগ করুন';

  @override
  String get referenceTrxid => 'রেফারেন্স / ট্রানজ্যাকশন আইডি';

  @override
  String get businessNotFound => 'ব্যবসা পাওয়া যায়নি।';

  @override
  String get unlimited => 'সীমাহীন';

  @override
  String get restaurantProfileSaved => 'রেস্তোরাঁর প্রোফাইল সংরক্ষিত হয়েছে';

  @override
  String get restaurantProfile => 'রেস্তোরাঁর প্রোফাইল';

  @override
  String get onlyOwnersAndManagersCanEdit =>
      'শুধু মালিক ও ম্যানেজাররা রেস্তোরাঁর প্রোফাইল সম্পাদনা করতে পারেন।';

  @override
  String get shownOnReceiptsAndTheLock => 'রসিদ ও লক স্ক্রিনে দেখানো হয়';

  @override
  String get name => 'নাম';

  @override
  String get email => 'ইমেইল';

  @override
  String get currencyVatAndServiceCharge => 'মুদ্রা, ভ্যাট ও সার্ভিস চার্জ';

  @override
  String get receiptFooter => 'রসিদের ফুটার';

  @override
  String get defaultsForNewBookings => 'নতুন বুকিংয়ের ডিফল্ট';

  @override
  String get defaultDuration => 'ডিফল্ট সময়কাল';

  @override
  String openingHours0000(Object value, Object value2) {
    return 'খোলার সময়: $value:00 – $value2:00';
  }

  @override
  String get customerNameIsRequired => 'গ্রাহকের নাম আবশ্যক।';

  @override
  String get enterAValidPhoneNumber => 'একটি সঠিক ফোন নম্বর দিন।';

  @override
  String aCustomerWithThisPhoneAlready(Object existingName) {
    return 'এই ফোন নম্বরের একজন গ্রাহক আগে থেকেই আছেন ($existingName)।';
  }

  @override
  String phoneAlreadyBelongsTo(Object existingName) {
    return 'এই ফোন নম্বরটি ইতিমধ্যে $existingName-এর।';
  }

  @override
  String get customer => 'গ্রাহক';

  @override
  String customersCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count জন গ্রাহক',
      one: '1 জন গ্রাহক',
    );
    return '$_temp0';
  }

  @override
  String thisRestaurantCanHaveAtMost(String maxCustomers) {
    return 'এই রেস্তোরাঁয় সর্বোচ্চ $maxCustomers থাকতে পারে। সীমা বাড়াতে প্ল্যাটফর্ম অ্যাডমিনকে বলুন।';
  }

  @override
  String get addCustomer => 'গ্রাহক যোগ করুন';

  @override
  String get selectACustomer => 'একজন গ্রাহক বেছে নিন';

  @override
  String get seeContactDetailsVisitStatsAnd =>
      'যোগাযোগের তথ্য, ভিজিট পরিসংখ্যান ও আগের রিজার্ভেশন দেখুন।';

  @override
  String get recentlyActiveFirst => 'সম্প্রতি সক্রিয়রা আগে';

  @override
  String recentlyActiveFirstMax(Object maxCustomers) {
    return 'সম্প্রতি সক্রিয়রা আগে · সর্বোচ্চ $maxCustomers';
  }

  @override
  String get searchPhoneOrName => 'ফোন বা নাম খুঁজুন…';

  @override
  String get noCustomersYet => 'এখনো কোনো গ্রাহক নেই';

  @override
  String noMatchFor(Object query) {
    return '“$query”-এর জন্য কোনো মিল নেই';
  }

  @override
  String get customersAreCreatedAutomaticallyWithReservations =>
      'রিজার্ভেশনের সাথে গ্রাহক স্বয়ংক্রিয়ভাবে তৈরি হয়, অথবা এখনই একজন যোগ করুন।';

  @override
  String get searchMatchesTheStartOfA =>
      'সার্চ ফোন নম্বর বা নামের শুরুর অংশ মিলিয়ে দেখে।';

  @override
  String msg4(Object value, String visitCount) {
    return '$value · $visitCount';
  }

  @override
  String get customerNotFound => 'গ্রাহক পাওয়া যায়নি';

  @override
  String get thisCustomerMayHaveBeenDeleted =>
      'এই গ্রাহককে হয়তো মুছে ফেলা হয়েছে।';

  @override
  String delete(Object customerName) {
    return '$customerName-কে মুছবেন?';
  }

  @override
  String get theCustomerProfileIsRemovedPast =>
      'গ্রাহকের প্রোফাইল মুছে যাবে। আগের রিজার্ভেশন ও বিল থেকে যাবে।';

  @override
  String get delete2 => 'মুছুন';

  @override
  String get customerDeleted => 'গ্রাহক মুছে ফেলা হয়েছে';

  @override
  String get vip => 'ভিআইপি';

  @override
  String get newReservation => 'নতুন রিজার্ভেশন';

  @override
  String get call => 'কল করুন';

  @override
  String get edit => 'সম্পাদনা';

  @override
  String get deleteCustomer => 'গ্রাহক মুছুন';

  @override
  String reservationsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি রিজার্ভেশন',
      one: '1টি রিজার্ভেশন',
    );
    return '$_temp0';
  }

  @override
  String frequentNoShowOfConsiderConfirming(
    Object noShowCount,
    String reservationCount,
  ) {
    return 'প্রায়ই আসেননি: $reservationCountটির মধ্যে $noShowCountটি। ফোনে নিশ্চিত করার কথা ভাবুন।';
  }

  @override
  String get visits => 'ভিজিট';

  @override
  String get totalSpent => 'মোট খরচ';

  @override
  String get avgSpend => 'গড় খরচ';

  @override
  String get noShows => 'না আসা';

  @override
  String get lastVisit => 'সর্বশেষ ভিজিট';

  @override
  String get preferences => 'পছন্দ';

  @override
  String birthday(Object value) {
    return 'জন্মদিন · $value';
  }

  @override
  String get reservationHistory => 'রিজার্ভেশনের ইতিহাস';

  @override
  String get refresh => 'রিফ্রেশ';

  @override
  String get noReservationsYet => 'এখনো কোনো রিজার্ভেশন নেই।';

  @override
  String get bills => 'বিল';

  @override
  String get noBillsYet => 'এখনো কোনো বিল নেই।';

  @override
  String get family => 'পরিবার';

  @override
  String get vegetarian => 'নিরামিষ';

  @override
  String get customerUpdated => 'গ্রাহকের তথ্য আপডেট হয়েছে';

  @override
  String get customerAdded => 'গ্রাহক যোগ করা হয়েছে';

  @override
  String get editCustomer => 'গ্রাহক সম্পাদনা করুন';

  @override
  String get newCustomer => 'নতুন গ্রাহক';

  @override
  String get phoneNumberIsRequiredAndMust =>
      'ফোন নম্বর আবশ্যক এবং অনন্য হতে হবে';

  @override
  String get saveCustomer => 'গ্রাহক সংরক্ষণ করুন';

  @override
  String get phone2 => 'ফোন *';

  @override
  String get enterAValidPhoneNumber2 => 'একটি সঠিক ফোন নম্বর দিন';

  @override
  String get fullName2 => 'পুরো নাম *';

  @override
  String get invalidEmail => 'ইমেইল সঠিক নয়';

  @override
  String get birthday2 => 'জন্মদিন';

  @override
  String get addBirthday => 'জন্মদিন যোগ করুন';

  @override
  String get vipGuest => 'ভিআইপি অতিথি';

  @override
  String get tags => 'ট্যাগ';

  @override
  String get custom => 'কাস্টম';

  @override
  String get addTag => 'ট্যাগ যোগ করুন';

  @override
  String get notesAllergiesPreferences => 'নোট (অ্যালার্জি, পছন্দ…)';

  @override
  String get goodMorning => 'শুভ সকাল';

  @override
  String get goodAfternoon => 'শুভ অপরাহ্ন';

  @override
  String get goodEvening => 'শুভ সন্ধ্যা';

  @override
  String get todaySRevenue => 'আজকের আয়';

  @override
  String billsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি বিল',
      one: '1টি বিল',
    );
    return '$_temp0';
  }

  @override
  String avg(String bills, Object value) {
    return '$bills · গড় $value';
  }

  @override
  String get reservationsToday => 'আজকের রিজার্ভেশন';

  @override
  String coversCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count কভার',
      one: '1 কভার',
    );
    return '$_temp0';
  }

  @override
  String expected(String covers) {
    return '$covers প্রত্যাশিত';
  }

  @override
  String get tablesOccupied => 'দখলকৃত টেবিল';

  @override
  String get setUpYourFloorPlan => 'আপনার ফ্লোর প্ল্যান সাজান';

  @override
  String freeNow(Object value) {
    return 'এখন $valueটি খালি';
  }

  @override
  String get openBills => 'খোলা বিল';

  @override
  String get liveFloor => 'লাইভ ফ্লোর';

  @override
  String get revenueLast7Days => 'আয় · গত 7 দিন';

  @override
  String get upNext => 'এরপর';

  @override
  String get viewAll => 'সব দেখুন';

  @override
  String get noMoreArrivalsToday => 'আজ আর কোনো আগমন নেই।';

  @override
  String msg5(String partySize, Object tablesLabel) {
    return '$partySize · $tablesLabel';
  }

  @override
  String get lateLabel => 'দেরি';

  @override
  String get todayAtAGlance => 'আজকের সারসংক্ষেপ';

  @override
  String get guestsServed => 'সেবা দেওয়া অতিথি';

  @override
  String get discountsGiven => 'দেওয়া ছাড়';

  @override
  String get vatCollected => 'আদায়কৃত ভ্যাট';

  @override
  String get cancellationsNoShows => 'বাতিল / না আসা';

  @override
  String get voidedBills => 'বাতিল বিল';

  @override
  String get round => 'গোল';

  @override
  String get rectangle => 'আয়তাকার';

  @override
  String get square => 'বর্গাকার';

  @override
  String get kitchen => 'রান্নাঘর';

  @override
  String get barCounter => 'বার কাউন্টার';

  @override
  String get register => 'ক্যাশ কাউন্টার';

  @override
  String get hostStand => 'হোস্ট স্ট্যান্ড';

  @override
  String get entrance => 'প্রবেশদ্বার';

  @override
  String get restroom => 'ওয়াশরুম';

  @override
  String get stage => 'মঞ্চ';

  @override
  String get buffet => 'বুফে';

  @override
  String get storage => 'স্টোরেজ';

  @override
  String get stairs => 'সিঁড়ি';

  @override
  String get wall => 'দেয়াল';

  @override
  String get window => 'জানালা';

  @override
  String get pillar => 'থাম';

  @override
  String get plant => 'গাছ';

  @override
  String get zoneArea => 'জোন / এলাকা';

  @override
  String get labelIsRequired => 'লেবেল আবশ্যক';

  @override
  String anotherTableAlreadyUses(Object trimmed) {
    return 'অন্য একটি টেবিল ইতিমধ্যে “$trimmed” ব্যবহার করছে';
  }

  @override
  String get available => 'খালি';

  @override
  String get reservedSoon => 'শীঘ্রই রিজার্ভ';

  @override
  String get occupied => 'দখলকৃত';

  @override
  String get discardChanges => 'পরিবর্তন বাতিল করবেন?';

  @override
  String get youHaveUnsavedLayoutChangesLeave =>
      'লেআউটের কিছু পরিবর্তন সংরক্ষিত হয়নি। সংরক্ষণ না করেই বের হবেন?';

  @override
  String get discard => 'বাতিল করুন';

  @override
  String get floorPlanSaved => 'ফ্লোর প্ল্যান সংরক্ষিত হয়েছে';

  @override
  String floorsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি ফ্লোর',
      one: '1টি ফ্লোর',
    );
    return '$_temp0';
  }

  @override
  String thisRestaurantCanHaveAtMost2(String maxFloors) {
    return 'এই রেস্তোরাঁয় সর্বোচ্চ $maxFloors থাকতে পারে। সীমা বাড়াতে প্ল্যাটফর্ম অ্যাডমিনকে বলুন।';
  }

  @override
  String get newFloorArea => 'নতুন ফ্লোর / এলাকা';

  @override
  String get nameEGRooftop => 'নাম (যেমন: ছাদ)';

  @override
  String get create => 'তৈরি করুন';

  @override
  String get renameFloor => 'ফ্লোরের নাম পরিবর্তন করুন';

  @override
  String delete3(Object floorName) {
    return '“$floorName” মুছবেন?';
  }

  @override
  String get allTablesAndStructuresOnThis =>
      'এই ফ্লোরের সব টেবিল ও কাঠামো সরিয়ে ফেলা হবে। বিদ্যমান রিজার্ভেশনে টেবিলের নাম থেকে যাবে।';

  @override
  String get deleteFloor => 'ফ্লোর মুছুন';

  @override
  String get floorPlanEditor => 'ফ্লোর প্ল্যান এডিটর';

  @override
  String get floorPlanEditingHasBeenTurned =>
      'প্ল্যাটফর্ম অ্যাডমিন এই রেস্তোরাঁর জন্য ফ্লোর প্ল্যান সম্পাদনা বন্ধ করে দিয়েছেন।';

  @override
  String get onlyOwnersAndManagersCanEdit2 =>
      'শুধু মালিক ও ম্যানেজাররা ফ্লোর প্ল্যান সম্পাদনা করতে পারেন।';

  @override
  String get back => 'ফিরে যান';

  @override
  String get undoCtrlZ => 'পূর্বাবস্থায় (Ctrl+Z)';

  @override
  String get snapToGridOn => 'গ্রিডে স্ন্যাপ: চালু';

  @override
  String get snapToGridOff => 'গ্রিডে স্ন্যাপ: বন্ধ';

  @override
  String get createYourFirstFloor => 'আপনার প্রথম ফ্লোর তৈরি করুন';

  @override
  String get aFloorIsADiningArea =>
      'ফ্লোর হলো খাবারের এলাকা, যেমন “মেইন হল” বা “টেরেস”। এতে টেবিল ও কাঠামো যোগ করুন।';

  @override
  String thePlatformAdminAllowsAtMost(Object maxFloors) {
    return 'প্ল্যাটফর্ম অ্যাডমিন এই রেস্তোরাঁর জন্য সর্বোচ্চ $maxFloorsটি ফ্লোরের অনুমতি দিয়েছেন।';
  }

  @override
  String get addFloor => 'ফ্লোর যোগ করুন';

  @override
  String get floorOptions => 'ফ্লোরের অপশন';

  @override
  String canvas(Object pLabel) {
    return 'ক্যানভাস: $pLabel';
  }

  @override
  String get tapAddToPlaceTablesAnd =>
      'টেবিল ও কাঠামো বসাতে “যোগ করুন”-এ ট্যাপ করুন';

  @override
  String get pickATableOrStructureFrom =>
      'বাম প্যানেল থেকে একটি টেবিল বা কাঠামো বেছে নিন';

  @override
  String get selectItem => 'আইটেম বেছে নিন';

  @override
  String edit2(Object selectedLabel) {
    return '$selectedLabel সম্পাদনা করুন';
  }

  @override
  String get zoomIn => 'জুম ইন';

  @override
  String get zoomOut => 'জুম আউট';

  @override
  String get fitToScreen => 'স্ক্রিনে ফিট করুন';

  @override
  String availableReservedOccupied(
    Object available,
    Object reserved,
    Object occupied,
  ) {
    return '$available খালি · $reserved রিজার্ভ · $occupied দখলকৃত';
  }

  @override
  String get editLayout => 'লেআউট সম্পাদনা করুন';

  @override
  String get reservation => 'রিজার্ভেশন';

  @override
  String get noFloorPlanYet => 'এখনো কোনো ফ্লোর প্ল্যান নেই';

  @override
  String get designYourDiningRoomAddTables =>
      'আপনার ডাইনিং রুম সাজান: চেয়ারসহ টেবিল, রান্নাঘর, বার ও ক্যাশ কাউন্টার যোগ করুন।';

  @override
  String get openFloorEditor => 'ফ্লোর এডিটর খুলুন';

  @override
  String next(Object value) {
    return 'পরবর্তী $value';
  }

  @override
  String get reserved1h => 'রিজার্ভ (< 1 ঘণ্টা)';

  @override
  String get seatsForNewTable => 'নতুন টেবিলের আসন';

  @override
  String get structures => 'কাঠামো';

  @override
  String add2(Object label) {
    return '$label যোগ করুন';
  }

  @override
  String get table => 'টেবিল';

  @override
  String get structure => 'কাঠামো';

  @override
  String get tableLabel => 'টেবিলের লেবেল';

  @override
  String get label => 'লেবেল';

  @override
  String get shape => 'আকৃতি';

  @override
  String get rect => 'আয়তক্ষেত্র';

  @override
  String get chairs => 'চেয়ার';

  @override
  String get theTableGrowsAutomaticallyWithThe =>
      'চেয়ারের সংখ্যা অনুযায়ী টেবিল নিজে থেকেই বড় হয়।';

  @override
  String get orientation => 'অভিমুখ';

  @override
  String get type => 'ধরন';

  @override
  String get width => 'প্রস্থ';

  @override
  String get height => 'উচ্চতা';

  @override
  String get rotate90 => '90° ঘোরান';

  @override
  String get duplicate => 'ডুপ্লিকেট';

  @override
  String positionSize(
    Object value,
    Object value2,
    Object value3,
    Object value4,
  ) {
    return 'অবস্থান $value, $value2 · আকার $value3×$value4';
  }

  @override
  String get small => 'ছোট';

  @override
  String get medium => 'মাঝারি';

  @override
  String get large => 'বড়';

  @override
  String get extraLarge => 'অতি বড়';

  @override
  String table2(Object tLabel) {
    return 'টেবিল $tLabel';
  }

  @override
  String seatsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি আসন',
      one: '1টি আসন',
    );
    return '$_temp0';
  }

  @override
  String msg6(String seats, Object tableShapeLabel) {
    return '$seats · $tableShapeLabel';
  }

  @override
  String openedBy(Object value, Object openedByName) {
    return '$openedByName খুলেছেন $value';
  }

  @override
  String get openBill => 'বিল খুলুন';

  @override
  String get arrivingSoon => 'শীঘ্রই আসছেন';

  @override
  String get walkIn => 'ওয়াক-ইন';

  @override
  String get seatWalkInStartBill => 'ওয়াক-ইন অতিথি বসান ও বিল শুরু করুন';

  @override
  String get todaySBookings => 'আজকের বুকিং';

  @override
  String get noMoreReservationsToday => 'আজ আর কোনো রিজার্ভেশন নেই।';

  @override
  String msg7(String partySize, Object statusLabel) {
    return '$partySize · $statusLabel';
  }

  @override
  String get categoryNameIsRequired => 'ক্যাটাগরির নাম আবশ্যক।';

  @override
  String get moveOrDeleteTheItemsIn =>
      'আগে এই ক্যাটাগরির আইটেমগুলো সরান বা মুছুন।';

  @override
  String get itemNameIsRequired => 'আইটেমের নাম আবশ্যক।';

  @override
  String get priceCannotBeNegative => 'দাম ঋণাত্মক হতে পারে না।';

  @override
  String thisRestaurantCanHaveAtMost3(Object maxMenuCategories) {
    return 'এই রেস্তোরাঁয় সর্বোচ্চ $maxMenuCategoriesটি মেনু ক্যাটাগরি থাকতে পারে। সীমা বাড়াতে প্ল্যাটফর্ম অ্যাডমিনকে বলুন।';
  }

  @override
  String get newCategory => 'নতুন ক্যাটাগরি';

  @override
  String get nameEGStarters => 'নাম (যেমন: স্টার্টার)';

  @override
  String thisRestaurantCanHaveAtMost4(Object maxMenuItems) {
    return 'এই রেস্তোরাঁয় সর্বোচ্চ $maxMenuItemsটি মেনু আইটেম থাকতে পারে। সীমা বাড়াতে প্ল্যাটফর্ম অ্যাডমিনকে বলুন।';
  }

  @override
  String get renameCategory => 'ক্যাটাগরির নাম পরিবর্তন করুন';

  @override
  String delete4(Object cName) {
    return '“$cName” মুছবেন?';
  }

  @override
  String get onlyEmptyCategoriesCanBeDeleted =>
      'শুধু খালি ক্যাটাগরি মুছে ফেলা যায়।';

  @override
  String get rename => 'নাম পরিবর্তন';

  @override
  String get addCategory => 'ক্যাটাগরি যোগ করুন';

  @override
  String get buildYourMenu => 'আপনার মেনু তৈরি করুন';

  @override
  String get createCategoriesStartersMainsDrinksAnd =>
      'ক্যাটাগরি (স্টার্টার, মেইন, ড্রিংকস…) তৈরি করুন এবং দামসহ আইটেম যোগ করুন।';

  @override
  String get noItemsInThisCategory => 'এই ক্যাটাগরিতে কোনো আইটেম নেই';

  @override
  String get noItemsMatch => 'কোনো আইটেম মেলেনি';

  @override
  String get addItem => 'আইটেম যোগ করুন';

  @override
  String categoriesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি ক্যাটাগরি',
      one: '1টি ক্যাটাগরি',
    );
    return '$_temp0';
  }

  @override
  String msg8(String itemsLength, String categoriesLength) {
    return '$itemsLength · $categoriesLength';
  }

  @override
  String max(String maxMenuCategories) {
    return 'সর্বোচ্চ $maxMenuCategories';
  }

  @override
  String max2(String maxMenuItems) {
    return 'সর্বোচ্চ $maxMenuItems';
  }

  @override
  String get searchItemsOrCode => 'আইটেম বা কোড খুঁজুন';

  @override
  String get category => 'ক্যাটাগরি';

  @override
  String get itemAdded => 'আইটেম যোগ করা হয়েছে';

  @override
  String get itemUpdated => 'আইটেম আপডেট হয়েছে';

  @override
  String delete5(Object itemName) {
    return '$itemName মুছবেন?';
  }

  @override
  String get existingBillsKeepTheItemName =>
      'বিদ্যমান বিলে আইটেমের নাম ও দাম থেকে যাবে।';

  @override
  String get newMenuItem => 'নতুন মেনু আইটেম';

  @override
  String get editMenuItem => 'মেনু আইটেম সম্পাদনা করুন';

  @override
  String get chooseACategory => 'একটি ক্যাটাগরি বেছে নিন';

  @override
  String get price => 'দাম';

  @override
  String get enterAPrice => 'একটি দাম দিন';

  @override
  String get shortCodeOptional => 'শর্ট কোড (ঐচ্ছিক)';

  @override
  String get description => 'বিবরণ';

  @override
  String get spicy => 'ঝাল';

  @override
  String get partySizeMustBeAtLeast => 'অতিথির সংখ্যা কমপক্ষে 1 হতে হবে।';

  @override
  String get durationIsTooShort => 'সময়কাল খুব কম।';

  @override
  String get selectACustomer2 => 'একজন গ্রাহক বেছে নিন।';

  @override
  String get pending => 'অপেক্ষমাণ';

  @override
  String get confirmed => 'নিশ্চিত';

  @override
  String get seated => 'বসানো হয়েছে';

  @override
  String get completed => 'সম্পন্ন';

  @override
  String get cancelled => 'বাতিল';

  @override
  String get noShow => 'আসেননি';

  @override
  String get online => 'অনলাইন';

  @override
  String get socialMedia => 'সোশ্যাল মিডিয়া';

  @override
  String get none => 'কিছু নয়';

  @override
  String get anniversary => 'বার্ষিকী';

  @override
  String get business => 'ব্যবসায়িক';

  @override
  String get dateNight => 'ডেট নাইট';

  @override
  String get celebration => 'উদযাপন';

  @override
  String get noTable => 'টেবিল নেই';

  @override
  String get cancelReservation => 'রিজার্ভেশন বাতিল করবেন?';

  @override
  String get markAsNoShow => '‘আসেননি’ হিসেবে চিহ্নিত করবেন?';

  @override
  String theTablesWillBeReleased(Object customerName, String partySize) {
    return '$customerName · $partySize। টেবিলগুলো ছেড়ে দেওয়া হবে।';
  }

  @override
  String get cancelBooking => 'বুকিং বাতিল করুন';

  @override
  String get markNoShow => 'আসেননি হিসেবে চিহ্নিত করুন';

  @override
  String get keep => 'রাখুন';

  @override
  String get guestSeated => 'অতিথিকে বসানো হয়েছে';

  @override
  String seatedBillOpened(Object customerName) {
    return '$customerName-কে বসানো হয়েছে · বিল খোলা হয়েছে';
  }

  @override
  String markedAs(Object value) {
    return '$value হিসেবে চিহ্নিত';
  }

  @override
  String get doubleBooking => 'ডাবল বুকিং';

  @override
  String tableIsAlreadyBookedInThis(Object labels) {
    return 'টেবিল $labels এই সময়ে ইতিমধ্যে বুক করা আছে। তবুও সংরক্ষণ করবেন?';
  }

  @override
  String get saveAnyway => 'তবুও সংরক্ষণ করুন';

  @override
  String get noTableAssigned => 'কোনো টেবিল বরাদ্দ নেই';

  @override
  String get saveThisReservationWithoutATable =>
      'টেবিল ছাড়াই এই রিজার্ভেশন সংরক্ষণ করবেন? পরে একটি বরাদ্দ করতে পারবেন।';

  @override
  String get reservationUpdated => 'রিজার্ভেশন আপডেট হয়েছে';

  @override
  String reservationBookedFor(Object customerName) {
    return '$customerName-এর জন্য রিজার্ভেশন করা হয়েছে';
  }

  @override
  String get guest => 'অতিথি';

  @override
  String get searchByPhoneOrNameDetails =>
      'ফোন বা নাম দিয়ে খুঁজুন — তথ্য নিজে থেকেই পূরণ হবে';

  @override
  String get guestName => 'অতিথির নাম *';

  @override
  String get emailOptional => 'ইমেইল (ঐচ্ছিক)';

  @override
  String get aNewCustomerProfileWillBe =>
      'সংরক্ষণের সময় একটি নতুন গ্রাহক প্রোফাইল তৈরি হবে (বা ফোন নম্বর দিয়ে মেলানো হবে)।';

  @override
  String get booking => 'বুকিং';

  @override
  String get partySize => 'অতিথির সংখ্যা';

  @override
  String get duration => 'সময়কাল';

  @override
  String get availabilityCheckedForTheSelectedTime =>
      'নির্বাচিত সময়ের জন্য প্রাপ্যতা যাচাই করা হয়েছে';

  @override
  String noFreeTableFitsAtThis(String partySize) {
    return 'এই সময়ে $partySize-এর জন্য উপযুক্ত কোনো খালি টেবিল নেই।';
  }

  @override
  String get auto => 'স্বয়ংক্রিয়';

  @override
  String get noTableSelected => 'কোনো টেবিল বাছা হয়নি';

  @override
  String forLabel(String seats, String partySize) {
    return '$partySize-এর জন্য $seats';
  }

  @override
  String get chooseOnFloorPlan => 'ফ্লোর প্ল্যানে বেছে নিন';

  @override
  String get details => 'বিস্তারিত';

  @override
  String get status => 'অবস্থা';

  @override
  String get source => 'উৎস';

  @override
  String get occasion => 'উপলক্ষ';

  @override
  String get notesSpecialRequests => 'নোট / বিশেষ অনুরোধ';

  @override
  String get selectAReturningGuestToSee =>
      'আগের অতিথি বেছে নিলে তার ভিজিট ও আগের রিজার্ভেশন দেখা যাবে।';

  @override
  String get editReservation => 'রিজার্ভেশন সম্পাদনা করুন';

  @override
  String get changeStatus => 'অবস্থা পরিবর্তন করুন';

  @override
  String mark(Object value) {
    return '$value হিসেবে চিহ্নিত করুন';
  }

  @override
  String get book => 'বুক করুন';

  @override
  String bookingsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি বুকিং',
      one: '1টি বুকিং',
    );
    return '$_temp0';
  }

  @override
  String msg9(String activeLength, String covers) {
    return '$activeLength · $covers';
  }

  @override
  String get list => 'তালিকা';

  @override
  String get timeline => 'টাইমলাইন';

  @override
  String get noReservations => 'কোনো রিজার্ভেশন নেই';

  @override
  String nothingBookedForInThisView(Object value) {
    return 'এই ভিউতে $value-এর জন্য কিছু বুক করা নেই।';
  }

  @override
  String get returningGuest => 'পুনরায় আসা অতিথি';

  @override
  String get bookings => 'বুকিং';

  @override
  String get spent => 'খরচ';

  @override
  String get previousReservations => 'আগের রিজার্ভেশন';

  @override
  String get couldNotLoadHistory => 'ইতিহাস লোড করা যায়নি';

  @override
  String get firstReservationForThisGuest => 'এই অতিথির প্রথম রিজার্ভেশন।';

  @override
  String pax(
    Object value,
    Object value2,
    Object partySize,
    Object tablesLabel,
  ) {
    return '$value · $value2 · $partySize জন · $tablesLabel';
  }

  @override
  String get previousDay => 'আগের দিন';

  @override
  String get today => 'আজ';

  @override
  String get nextDay => 'পরের দিন';

  @override
  String get callGuest => 'অতিথিকে কল করুন';

  @override
  String get seat => 'বসান';

  @override
  String get complete2 => 'সম্পন্ন করুন';

  @override
  String noFreeTableCombinationSeats(Object partySize) {
    return '$partySize-এর জন্য কোনো খালি টেবিল সমন্বয় নেই।';
  }

  @override
  String booked(Object value) {
    return 'বুক করা $value';
  }

  @override
  String get selected => 'নির্বাচিত';

  @override
  String get selectTables => 'টেবিল বেছে নিন';

  @override
  String msg10(String partySize, Object windowLabel) {
    return '$partySize · $windowLabel';
  }

  @override
  String get listView => 'তালিকা ভিউ';

  @override
  String get mapView => 'ম্যাপ ভিউ';

  @override
  String get noTablesConfigured => 'কোনো টেবিল সেট করা নেই';

  @override
  String get createTablesInTheFloorPlan =>
      'আগে ফ্লোর প্ল্যান এডিটরে টেবিল তৈরি করুন।';

  @override
  String ofLabel(Object seats, String partySize) {
    return '$partySize-এর মধ্যে $seats';
  }

  @override
  String get autoAssign => 'স্বয়ংক্রিয় বরাদ্দ';

  @override
  String get done => 'সম্পন্ন';

  @override
  String get diagnostics => 'ডায়াগনস্টিকস';

  @override
  String get onlyThePlatformSuperAdminCan =>
      'শুধু প্ল্যাটফর্ম সুপার অ্যাডমিন ডায়াগনস্টিকস দেখতে পারেন।';

  @override
  String get changePin => 'পিন পরিবর্তন করুন';

  @override
  String get appearance => 'চেহারা';

  @override
  String get system => 'সিস্টেম';

  @override
  String get light => 'লাইট';

  @override
  String get dark => 'ডার্ক';

  @override
  String get security => 'নিরাপত্তা';

  @override
  String get autoLock => 'অটো-লক';

  @override
  String get lockTheAppAfterInactivityOn =>
      'এই ডিভাইসে নিষ্ক্রিয় থাকলে অ্যাপ লক করুন';

  @override
  String get never => 'কখনো না';

  @override
  String get lockNow => 'এখনই লক করুন';

  @override
  String get handTheDeviceToAnotherStaff => 'ডিভাইসটি অন্য কর্মীকে দিন';

  @override
  String get nameAddressVatServiceChargeHours =>
      'নাম, ঠিকানা, ভ্যাট, সার্ভিস চার্জ, সময়সূচি';

  @override
  String get addStaffRolesAndLockScreen =>
      'কর্মী, ভূমিকা ও লক-স্ক্রিন পিন যোগ করুন';

  @override
  String get tablesChairsKitchenBarRegister =>
      'টেবিল, চেয়ার, রান্নাঘর, বার, ক্যাশ কাউন্টার…';

  @override
  String get categoriesItemsAndPrices => 'ক্যাটাগরি, আইটেম ও দাম';

  @override
  String get device => 'ডিভাইস';

  @override
  String get businessId => 'ব্যবসার আইডি';

  @override
  String get copy => 'কপি';

  @override
  String get businessIdCopied => 'ব্যবসার আইডি কপি হয়েছে';

  @override
  String get rebuildCustomerSearchIndex =>
      'গ্রাহক সার্চ ইনডেক্স পুনর্নির্মাণ করুন';

  @override
  String get runOnceAfterImportingCustomersFrom =>
      'অন্য সিস্টেম থেকে গ্রাহক ইমপোর্টের পর একবার চালান';

  @override
  String get diagnosticsLogs => 'ডায়াগনস্টিকস ও লগ';

  @override
  String get deactivateThisDevice => 'এই ডিভাইস নিষ্ক্রিয় করুন';

  @override
  String get deactivateDevice => 'ডিভাইস নিষ্ক্রিয় করবেন?';

  @override
  String get thisDeviceWillBeUnlinkedA =>
      'এই ডিভাইসটি বিচ্ছিন্ন হবে। আবার সক্রিয় করতে কর্মীর ইউজারনেম ও পিন লাগবে।';

  @override
  String get deactivate => 'নিষ্ক্রিয় করুন';

  @override
  String get rebuildSearchIndex => 'সার্চ ইনডেক্স পুনর্নির্মাণ করবেন?';

  @override
  String get everyCustomerDocumentIsReadOnce =>
      'প্রতিটি গ্রাহকের ডকুমেন্ট একবার পড়া হয় এবং প্রয়োজনে সংশোধন করা হয়। প্রায় 17,000 গ্রাহকের ক্ষেত্রে আপনার দৈনিক Firestore কোটার প্রায় 17,000 রিড (এবং সর্বোচ্চ 17,000 রাইট) খরচ হয়। শুধু ইমপোর্টের পরে চালান।';

  @override
  String get runNow => 'এখনই চালান';

  @override
  String get starting => 'শুরু হচ্ছে…';

  @override
  String scannedUpdated(Object scanned, Object patched) {
    return 'স্ক্যান $scanned · আপডেট $patched';
  }

  @override
  String doneScannedUpdated(Object scanned, Object patched) {
    return 'সম্পন্ন: $scannedটি স্ক্যান, $patchedটি আপডেট';
  }

  @override
  String get relTomorrow => 'আগামীকাল';

  @override
  String get relYesterday => 'গতকাল';

  @override
  String get relJustNow => 'এইমাত্র';

  @override
  String relMinutesAgo(num count) {
    return '$count মিনিট আগে';
  }

  @override
  String relHoursAgo(num count) {
    return '$count ঘণ্টা আগে';
  }

  @override
  String relDaysAgo(num count) {
    return '$count দিন আগে';
  }

  @override
  String durationMinutes(num count) {
    return '$count মি.';
  }

  @override
  String durationHours(num count) {
    return '$count ঘণ্টা';
  }

  @override
  String durationHoursMinutes(num hours, num minutes) {
    return '$hours ঘণ্টা $minutes মি.';
  }

  @override
  String minutesShort(num count) {
    return '$count মিনিট';
  }

  @override
  String get stateOn => 'চালু';

  @override
  String get stateOff => 'বন্ধ';

  @override
  String get unlimitedFloors => 'সীমাহীন ফ্লোর';

  @override
  String get unlimitedCustomers => 'সীমাহীন গ্রাহক';

  @override
  String tablesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি টেবিল',
      one: '1টি টেবিল',
    );
    return '$_temp0';
  }

  @override
  String get unsavedChanges => 'অসংরক্ষিত পরিবর্তন';

  @override
  String get thisBusiness => 'এই ব্যবসা';

  @override
  String restaurantEnabled(String name) {
    return '$name চালু করা হয়েছে';
  }

  @override
  String restaurantSuspended(String name) {
    return '$name স্থগিত করা হয়েছে';
  }

  @override
  String adminRestaurantsSummary(String restaurants, num active) {
    return '$restaurants · $activeটি সক্রিয়';
  }

  @override
  String adminRestaurantsShownSummary(
    String restaurants,
    num active,
    num shown,
  ) {
    return '$restaurants · $activeটি সক্রিয় · $shownটি দেখানো হচ্ছে';
  }

  @override
  String adminAccessSummary(
    String layout,
    String floors,
    String menu,
    String customers,
  ) {
    return 'লেআউট $layout · $floors · মেনু $menu · $customers';
  }

  @override
  String billsPendingSummary(num open, String amount) {
    return '$openটি খোলা · $amount বাকি';
  }

  @override
  String billTableLabel(String tables) {
    return 'টেবিল $tables';
  }

  @override
  String seatGuestName(String name) {
    return '$name-কে বসান';
  }

  @override
  String tableAlreadyBooked(String tables, String time, String customer) {
    return '$tables $time-এ ইতিমধ্যে বুক করা আছে ($customer)।';
  }

  @override
  String unlinkFromBusiness(String business) {
    return '$business থেকে বিচ্ছিন্ন করুন';
  }

  @override
  String restaurantsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি রেস্তোরাঁ',
      one: '1টি রেস্তোরাঁ',
    );
    return '$_temp0';
  }

  @override
  String get languageSection => 'ভাষা';

  @override
  String get languageFollowDevice => 'ডিভাইসের ভাষা অনুসরণ করুন';

  @override
  String get languageSectionHint => 'অ্যাপে ব্যবহারের ভাষা বেছে নিন।';

  @override
  String get splashTagline => 'রিজার্ভেশন · ফ্লোর · বিলিং';

  @override
  String get country => 'দেশ';

  @override
  String get selectCountry => 'দেশ নির্বাচন করুন';

  @override
  String get searchCountries => 'নাম বা কোড দিয়ে খুঁজুন';

  @override
  String get noCountriesFound => 'কোনো দেশ পাওয়া যায়নি';

  @override
  String changeCountryCode(String country, String dialCode) {
    return 'দেশের কোড পরিবর্তন করুন, বর্তমানে $country $dialCode';
  }

  @override
  String get enterAPhoneNumber => 'ফোন নম্বর লিখুন';

  @override
  String invalidPhoneForCountry(String country) {
    return '$country-এর জন্য সঠিক নম্বর লিখুন, অথবা + ও দেশের কোড দিয়ে শুরু করুন';
  }

  @override
  String get countryHelper =>
      'ফোন নম্বরের ডিফল্ট দেশের কোড ও মুদ্রা নির্ধারণ করে';

  @override
  String get filterUpcoming => 'আসন্ন';

  @override
  String get filterFinished => 'সমাপ্ত';

  @override
  String get slotThisBooking => 'এই বুকিং';

  @override
  String get slotFree => 'এই সময়ে খালি';

  @override
  String get slotTaken => 'এই সময়ে দখল';

  @override
  String get slotSuggested => 'প্রস্তাবিত';

  @override
  String get slotBooked => 'বুক করা';

  @override
  String get slotClash => 'অন্য বুকিংয়ের সাথে মিলে যাচ্ছে';

  @override
  String get selectBookingHint => 'ফ্লোরে টেবিল দেখতে একটি বুকিং বেছে নিন';

  @override
  String get backToList => 'তালিকায় ফিরুন';

  @override
  String get clearSelection => 'বাছাই মুছুন';

  @override
  String get accountMenu => 'অ্যাকাউন্ট';

  @override
  String get filterDeleted => 'মুছে ফেলা';

  @override
  String get deleteReservationTitle => 'রিজার্ভেশন মুছবেন?';

  @override
  String deleteReservationMessage(String customerName, String partySize) {
    return '$customerName · $partySize। বুকিংটি মুছে ফেলা হিসেবে চিহ্নিত হবে এবং এই সময়ের জন্য টেবিলগুলো খালি হবে। পরে আবার ফিরিয়ে আনা যাবে।';
  }

  @override
  String get reservationDeleted => 'রিজার্ভেশন মুছে ফেলা হয়েছে';

  @override
  String get restoreReservationTitle => 'রিজার্ভেশন ফিরিয়ে আনবেন?';

  @override
  String restoreReservationMessage(String customerName, String partySize) {
    return '$customerName · $partySize। বুকিংটি আবার সক্রিয় হবে এবং টেবিলগুলো খালি থাকলে ফিরে পাবে।';
  }

  @override
  String get restore => 'ফিরিয়ে আনুন';

  @override
  String get reservationRestored => 'রিজার্ভেশন ফিরিয়ে আনা হয়েছে';

  @override
  String restoredTablesTaken(String tables) {
    return '$tables ছাড়া ফিরিয়ে আনা হয়েছে: ইতিমধ্যে অন্যের জন্য বুক করা। নতুন টেবিল দিন।';
  }

  @override
  String get cannotDeleteSeatedReservation =>
      'বসানো বা সম্পন্ন রিজার্ভেশন বিলিং রেকর্ডের অংশ, তাই মুছে ফেলা যায় না।';

  @override
  String get reservationIsDeletedRestoreFirst =>
      'এই রিজার্ভেশন মুছে ফেলা হয়েছে। এডিট করার আগে ফিরিয়ে আনুন।';

  @override
  String get activityTitle => 'কার্যকলাপ';

  @override
  String get activitySubtitle => 'কে এই বুকিং তৈরি, পরিবর্তন বা মুছেছে';

  @override
  String get activityEmpty => 'এখনও কোনো কার্যকলাপ নেই';

  @override
  String logCreatedBy(String name) {
    return '$name তৈরি করেছেন';
  }

  @override
  String logUpdatedBy(String name) {
    return '$name পরিবর্তন করেছেন';
  }

  @override
  String logStatusChangedBy(String name) {
    return '$name স্ট্যাটাস বদলেছেন';
  }

  @override
  String logDeletedBy(String name) {
    return '$name মুছেছেন';
  }

  @override
  String logRestoredBy(String name) {
    return '$name ফিরিয়ে এনেছেন';
  }

  @override
  String get logUnknownUser => 'অজানা ব্যবহারকারী';

  @override
  String logChange(String field, String from, String to) {
    return '$field: $from → $to';
  }

  @override
  String get logEmptyValue => 'নেই';

  @override
  String get logFieldGuest => 'অতিথি';

  @override
  String get logFieldPhone => 'ফোন';

  @override
  String get logFieldPartySize => 'অতিথির সংখ্যা';

  @override
  String get logFieldTime => 'সময়';

  @override
  String get logFieldDuration => 'সময়কাল';

  @override
  String get logFieldTables => 'টেবিল';

  @override
  String get logFieldStatus => 'স্ট্যাটাস';

  @override
  String get logFieldSource => 'উৎস';

  @override
  String get logFieldOccasion => 'উপলক্ষ';

  @override
  String get logFieldNotes => 'নোট';

  @override
  String deletedByOn(String name, String when) {
    return '$name মুছেছেন · $when';
  }

  @override
  String get deletedBanner =>
      'এই রিজার্ভেশন মুছে ফেলা হয়েছে। এটি আর কোনো টেবিল ধরে রাখে না।';

  @override
  String get adminDataTitle => 'ডেটা ও ব্যাকআপ';

  @override
  String get dataIntro =>
      'ব্যাকআপ ডাউনলোড করুন, রিস্টোর করুন বা রেকর্ড মুছুন। স্টাফ অ্যাকাউন্ট ও রেস্তোরাঁর প্রোফাইল কখনোই বদলায় না।';

  @override
  String get dataOverviewTitle => 'রেকর্ড';

  @override
  String get dataOverviewSubtitle => 'এই রেস্তোরাঁয় এখন যা সংরক্ষিত আছে।';

  @override
  String dataRecordsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি রেকর্ড',
      one: '১টি রেকর্ড',
      zero: 'কোনো রেকর্ড নেই',
    );
    return '$_temp0';
  }

  @override
  String dataTotalRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'মোট $countটি রেকর্ড',
      one: 'মোট ১টি রেকর্ড',
      zero: 'মোট কোনো রেকর্ড নেই',
    );
    return '$_temp0';
  }

  @override
  String get dataEmptyTitle => 'এখনও কোনো রেকর্ড নেই';

  @override
  String get dataEmptyMessage =>
      'এই রেস্তোরাঁয় কোনো ডেটা নেই। নিচ থেকে একটি ব্যাকআপ রিস্টোর করতে পারেন।';

  @override
  String get dataScopeReservations => 'রিজার্ভেশন';

  @override
  String get dataScopeReservationsHint => 'বুকিং ও তার কার্যকলাপের ইতিহাস';

  @override
  String get dataScopeCustomers => 'কাস্টমার';

  @override
  String get dataScopeCustomersHint => 'অতিথির রেকর্ড';

  @override
  String get dataScopeFloorPlan => 'ফ্লোর প্ল্যান';

  @override
  String get dataScopeFloorPlanHint => 'ফ্লোর, টেবিল ও দেয়াল';

  @override
  String get dataScopeMenu => 'মেনু';

  @override
  String get dataScopeMenuHint => 'ক্যাটাগরি ও আইটেম';

  @override
  String get dataScopeBills => 'বিল';

  @override
  String get dataScopeBillsHint => 'বিল ও বিল নম্বরের কাউন্টার';

  @override
  String get dataScopeStatistics => 'পরিসংখ্যান';

  @override
  String get dataScopeStatisticsHint => 'দৈনিক ড্যাশবোর্ডের সংখ্যা';

  @override
  String dataClearScopeAction(String scope) {
    return '$scope মুছুন';
  }

  @override
  String dataClearScopeTitle(String scope) {
    return '$scope মুছবেন?';
  }

  @override
  String dataClearScopeMessage(String count, String restaurant) {
    return 'এতে $restaurant-এর $count স্থায়ীভাবে মুছে যাবে। এটি ফেরানো যাবে না। প্রয়োজন হতে পারে মনে হলে আগে একটি ব্যাকআপ ডাউনলোড করুন।';
  }

  @override
  String get dataDeletePermanently => 'স্থায়ীভাবে মুছুন';

  @override
  String dataCleared(String scope) {
    return '$scope মুছে ফেলা হয়েছে।';
  }

  @override
  String get dataClearedAll => 'সব ডেটা মুছে ফেলা হয়েছে।';

  @override
  String get dataClearAllTitle => 'সব ডেটা মুছবেন?';

  @override
  String dataClearAllMessage(String restaurant) {
    return 'এতে $restaurant-এর সব রিজার্ভেশন, কাস্টমার, ফ্লোর, মেনু আইটেম, বিল ও পরিসংখ্যান স্থায়ীভাবে মুছে যাবে। স্টাফ অ্যাকাউন্ট ও রেস্তোরাঁর প্রোফাইল থাকবে। এটি ফেরানো যাবে না।';
  }

  @override
  String get dataClearAllButton => 'সবকিছু মুছুন';

  @override
  String get dataDangerTitle => 'ঝুঁকিপূর্ণ এলাকা';

  @override
  String get dataDangerSubtitle =>
      'এই রেস্তোরাঁর সব রেকর্ড স্থায়ীভাবে মুছে দেয়।';

  @override
  String dataTypeNameToConfirm(String name) {
    return 'নিশ্চিত করতে $name লিখুন';
  }

  @override
  String get dataAdminPin => 'অ্যাডমিন পিন';

  @override
  String get dataAdminPinHelp => 'নিশ্চিত করতে আপনার সুপার অ্যাডমিন পিন দিন।';

  @override
  String get dataBackupTitle => 'ব্যাকআপ';

  @override
  String get dataBackupSubtitle =>
      'এই রেস্তোরাঁর ডেটার একটি কপি ফাইলে সংরক্ষণ করুন।';

  @override
  String get dataBackupIncludes =>
      'এতে ইতিহাসসহ রিজার্ভেশন, কাস্টমার, ফ্লোর প্ল্যান, মেনু, বিল ও পরিসংখ্যান থাকে। স্টাফ অ্যাকাউন্ট ও পিন থাকে না।';

  @override
  String get dataBackupDownload => 'ব্যাকআপ ডাউনলোড করুন';

  @override
  String get dataBackupSaved => 'ব্যাকআপ সংরক্ষিত হয়েছে।';

  @override
  String get dataRestoreTitle => 'রিস্টোর';

  @override
  String get dataRestoreSubtitle => 'ব্যাকআপ ফাইল থেকে রেকর্ড লোড করুন।';

  @override
  String get dataRestoreExplain =>
      'TableNext-এর তৈরি একটি ব্যাকআপ ফাইল বেছে নিন। কিছু বদলানোর আগে তাতে কী আছে দেখতে পাবেন।';

  @override
  String get dataRestoreChoose => 'ব্যাকআপ ফাইল বেছে নিন';

  @override
  String get dataRestorePreviewTitle => 'এই ব্যাকআপ রিস্টোর করবেন?';

  @override
  String dataRestorePreviewMessage(String restaurant) {
    return 'নিচের ব্যাকআপটি দেখুন। এটি $restaurant-এ লেখা হবে।';
  }

  @override
  String dataRestoreFrom(String name, String date) {
    return '$name থেকে, সংরক্ষিত $date';
  }

  @override
  String dataRestoreDifferentRestaurant(String source, String target) {
    return 'এই ব্যাকআপ $target নয়, $source থেকে নেওয়া। এর রেকর্ড $target-এ লেখা হবে।';
  }

  @override
  String get dataRestoreModeReplace => 'প্রতিস্থাপন';

  @override
  String get dataRestoreModeMerge => 'বর্তমানের সঙ্গে যোগ';

  @override
  String get dataRestoreModeReplaceHint =>
      'রেস্তোরাঁ ঠিক ব্যাকআপের মতো হয়ে যাবে। ব্যাকআপে নেই এমন রেকর্ড মুছে যাবে।';

  @override
  String get dataRestoreModeMergeHint =>
      'একই আইডির রেকর্ড ওভাররাইট হবে। বাকি সব থাকবে।';

  @override
  String get dataRestoreButton => 'রিস্টোর করুন';

  @override
  String dataRestored(int written) {
    String _temp0 = intl.Intl.pluralLogic(
      written,
      locale: localeName,
      other: '$writtenটি রেকর্ড রিস্টোর হয়েছে।',
      one: '১টি রেকর্ড রিস্টোর হয়েছে।',
    );
    return '$_temp0';
  }

  @override
  String dataRestoredAndRemoved(int written, int removed) {
    String _temp0 = intl.Intl.pluralLogic(
      written,
      locale: localeName,
      other: '$writtenটি রেকর্ড রিস্টোর হয়েছে',
      one: '১টি রেকর্ড রিস্টোর হয়েছে',
    );
    return '$_temp0, $removedটি সরানো হয়েছে।';
  }

  @override
  String get dataTaskChecking => 'সংযোগ যাচাই করা হচ্ছে…';

  @override
  String get dataTaskReading => 'রেকর্ড পড়া হচ্ছে…';

  @override
  String get dataTaskWriting => 'রেকর্ড লেখা হচ্ছে…';

  @override
  String get dataTaskDeleting => 'রেকর্ড মোছা হচ্ছে…';

  @override
  String get dataProgressKeepOpen =>
      'শেষ না হওয়া পর্যন্ত এই স্ক্রিন খোলা রাখুন।';

  @override
  String get dataBackupNotABackup => 'এই ফাইলটি TableNext-এর ব্যাকআপ নয়।';

  @override
  String get dataBackupNewerVersion =>
      'এই ব্যাকআপ অ্যাপের নতুন সংস্করণে তৈরি। অ্যাপ আপডেট করে আবার চেষ্টা করুন।';

  @override
  String get dataBackupCorrupted =>
      'এই ব্যাকআপ ফাইল নষ্ট বা সম্পাদিত, তাই রিস্টোর করা যাবে না।';

  @override
  String get dataBackupInvalid =>
      'এই ব্যাকআপে এমন ডেটা আছে যা রিস্টোর করা যাবে না।';

  @override
  String get dataBackupTooLarge => 'এই ব্যাকআপ ফাইলটি অনেক বড়।';

  @override
  String get restaurantSettingsTitle => 'রেস্তোরাঁর সেটিংস';

  @override
  String get settingsRestaurantActive => 'রেস্তোরাঁ সক্রিয়';

  @override
  String get settingsActiveHint =>
      'স্টাফরা তাদের ডিভাইস আনলক করে অ্যাপ ব্যবহার করতে পারবে।';

  @override
  String get settingsSuspendedHint =>
      'স্থগিত। স্টাফরা ডিভাইস আনলক করতে পারবে না। কোনো ডেটা মুছে যায় না।';

  @override
  String get settingsResetPinHint => 'লক হয়ে যাওয়া মালিককে নতুন পিন দিন।';

  @override
  String get settingsDataHint =>
      'এই রেস্তোরাঁর রেকর্ড ব্যাকআপ, রিস্টোর বা মুছে ফেলুন।';

  @override
  String get settingsOn => 'চালু';

  @override
  String get settingsOff => 'বন্ধ';
}
