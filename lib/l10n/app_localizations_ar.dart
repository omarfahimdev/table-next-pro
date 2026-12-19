// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get more => 'المزيد';

  @override
  String get lock => 'قفل';

  @override
  String get superAdmin => 'المشرف العام';

  @override
  String superAdminViewing(Object businessName) {
    return 'المشرف العام · عرض $businessName';
  }

  @override
  String get allRestaurants => 'جميع المطاعم';

  @override
  String get lockScreen => 'شاشة القفل';

  @override
  String get dashboard => 'لوحة التحكم';

  @override
  String get floor => 'الطابق';

  @override
  String get reservations => 'الحجوزات';

  @override
  String get billing => 'الفواتير';

  @override
  String get customers => 'العملاء';

  @override
  String get menu => 'القائمة';

  @override
  String get settings => 'الإعدادات';

  @override
  String get youAppearToBeOfflineChanges =>
      'يبدو أنك غير متصل بالإنترنت. ستتم مزامنة التغييرات عند عودة الاتصال.';

  @override
  String get theRequestedRecordWasNotFound =>
      'لم يتم العثور على السجل المطلوب.';

  @override
  String get youDoNotHavePermissionTo => 'ليست لديك صلاحية تنفيذ هذا الإجراء.';

  @override
  String get invalidCredentials => 'بيانات الدخول غير صحيحة.';

  @override
  String get somethingWentWrongPleaseTryAgain =>
      'حدث خطأ ما. يرجى المحاولة مرة أخرى.';

  @override
  String get thisRecordAlreadyExists => 'هذا السجل موجود بالفعل.';

  @override
  String get theDatabaseRejectedTheRequestFailed =>
      'رفضت قاعدة البيانات الطلب (فشل الشرط المسبق).';

  @override
  String aDatabaseErrorOccurred(Object code) {
    return 'حدث خطأ في قاعدة البيانات ($code).';
  }

  @override
  String get unknownError => 'خطأ غير معروف';

  @override
  String pinMustBeDigits(Object pinLength) {
    return 'يجب أن يتكون الرمز السري من $pinLength أرقام';
  }

  @override
  String get pinCannotBeTheSameDigit =>
      'لا يمكن أن يتكرر الرقم نفسه في الرمز السري';

  @override
  String get pinCannotBeASimpleSequence =>
      'لا يمكن أن يكون الرمز السري تسلسلاً بسيطاً';

  @override
  String get clear => 'مسح';

  @override
  String get close => 'إغلاق';

  @override
  String get confirm => 'تأكيد';

  @override
  String get cancel => 'إلغاء';

  @override
  String get save => 'حفظ';

  @override
  String get offlineModeChangesAreSavedOn =>
      'وضع عدم الاتصال — تُحفظ التغييرات على هذا الجهاز وتتم مزامنتها تلقائياً.';

  @override
  String get youAreOffline => 'أنت غير متصل بالإنترنت';

  @override
  String get somethingWentWrong => 'حدث خطأ ما';

  @override
  String get tryAgain => 'حاول مرة أخرى';

  @override
  String get noOwnerAccountWasFoundFor =>
      'لم يتم العثور على حساب مالك لهذا المطعم.';

  @override
  String suspend(Object businessName) {
    return 'هل تريد تعليق $businessName؟';
  }

  @override
  String get staffAtThisRestaurantWillNot =>
      'لن يتمكن موظفو هذا المطعم من فتح أجهزتهم حتى يُعاد تفعيله. لن يتم حذف أي بيانات.';

  @override
  String get suspend2 => 'تعليق';

  @override
  String accessUpdatedFor(Object businessName) {
    return 'تم تحديث صلاحيات $businessName';
  }

  @override
  String get ownerPinUpdated => 'تم تحديث الرمز السري للمالك';

  @override
  String get changeMyPin => 'تغيير رمزي السري';

  @override
  String get thisIsThePinYouUse =>
      'هذا هو الرمز السري الذي تستخدمه لفتح جهاز المشرف العام هذا.';

  @override
  String get updatePin => 'تحديث الرمز السري';

  @override
  String get superAdminPinUpdated => 'تم تحديث الرمز السري للمشرف العام';

  @override
  String get signOutOfThePlatform => 'هل تريد تسجيل الخروج من المنصة؟';

  @override
  String get thisDeviceWillBeUnlinkedFrom =>
      'سيتم فصل هذا الجهاز عن حساب المشرف العام الخاص بك. يمكنك تسجيل الدخول مجدداً باسم المستخدم والرمز السري.';

  @override
  String get signOut => 'تسجيل الخروج';

  @override
  String get restaurants => 'المطاعم';

  @override
  String get platformAdministration => 'إدارة المنصة';

  @override
  String signedInAsSuperAdmin(Object userName) {
    return 'تم تسجيل الدخول باسم $userName · مشرف عام';
  }

  @override
  String get newRestaurant => 'مطعم جديد';

  @override
  String get searchByNamePhoneOrAddress => 'ابحث بالاسم أو الهاتف أو العنوان';

  @override
  String noRestaurantMatches(Object query) {
    return 'لا يوجد مطعم يطابق «$query».';
  }

  @override
  String get active => 'نشط';

  @override
  String get suspended => 'معلّق';

  @override
  String get openDashboard => 'فتح لوحة التحكم';

  @override
  String get accessLimits => 'الصلاحيات والحدود';

  @override
  String get resetOwnerPin => 'إعادة تعيين الرمز السري للمالك';

  @override
  String get noRestaurantsYet => 'لا توجد مطاعم بعد';

  @override
  String get createTheFirstRestaurantAndIts => 'أنشئ المطعم الأول وحساب مالكه.';

  @override
  String get couldNotLoadRestaurants => 'تعذّر تحميل المطاعم';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String aNewPinForTheOwner(Object restaurantName) {
    return 'رمز سري جديد لمالك $restaurantName. يمكنه استخدامه لفتح جهازه فوراً.';
  }

  @override
  String get resetPin => 'إعادة تعيين الرمز السري';

  @override
  String get newPin => 'رمز سري جديد';

  @override
  String get confirmPin => 'تأكيد الرمز السري';

  @override
  String get pinsDoNotMatch => 'الرمزان السريان غير متطابقين';

  @override
  String theseLimitsApplyToTheRestaurant(Object businessName) {
    return '$businessName · تنطبق هذه الحدود على مالك المطعم وموظفيه. المشرفون العامون غير مقيّدين أبداً.';
  }

  @override
  String get floorPlan => 'مخطط الطابق';

  @override
  String get allowFloorPlanEditing => 'السماح بتعديل مخطط الطابق';

  @override
  String get turnOffToMakeTheLayout =>
      'أوقف التفعيل لجعل التخطيط للقراءة فقط لهذا المطعم.';

  @override
  String get maximumFloors => 'الحد الأقصى للطوابق';

  @override
  String get eG2 => 'مثال: 2';

  @override
  String get includesAddingAndAccessingFloors =>
      'يشمل إضافة الطوابق والوصول إليها.';

  @override
  String get allowMenuEditing => 'السماح بتعديل القائمة';

  @override
  String get turnOffToMakeCategoriesAnd =>
      'أوقف التفعيل لجعل الفئات والأصناف للقراءة فقط.';

  @override
  String get maxCategories => 'الحد الأقصى للفئات';

  @override
  String get eG10 => 'مثال: 10';

  @override
  String get maxItems => 'الحد الأقصى للأصناف';

  @override
  String get eG120 => 'مثال: 120';

  @override
  String get maximumCustomers => 'الحد الأقصى للعملاء';

  @override
  String get eG500 => 'مثال: 500';

  @override
  String get blocksManuallyAddingCustomersOnceThe =>
      'يمنع إضافة العملاء يدوياً بعد الوصول إلى الحد.';

  @override
  String get showRebuildCustomerSearchIndex =>
      'إظهار «إعادة بناء فهرس بحث العملاء»';

  @override
  String get ifOffOnlyASuperAdmin =>
      'إذا كان معطّلاً، فلا يستطيع إعادة بناء فهرس البحث سوى المشرف العام. التشخيص والسجلات متاحة للمشرف العام فقط دائماً.';

  @override
  String get leaveEmptyForUnlimited => 'اتركه فارغاً لعدم وجود حد';

  @override
  String get incorrectUsernameOrPin => 'اسم المستخدم أو الرمز السري غير صحيح.';

  @override
  String get incorrectPin => 'الرمز السري غير صحيح.';

  @override
  String get usernameMustBeAtLeast3 => 'يجب ألا يقل اسم المستخدم عن 3 أحرف.';

  @override
  String get thisUsernameIsAlreadyTaken => 'اسم المستخدم هذا مستخدم بالفعل.';

  @override
  String get thisPinIsAlreadyUsedBy =>
      'هذا الرمز السري مستخدم بالفعل من قِبل موظف آخر. اختر رمزاً مختلفاً.';

  @override
  String get owner => 'المالك';

  @override
  String get manager => 'المدير';

  @override
  String get host => 'موظف الاستقبال';

  @override
  String get cashier => 'أمين الصندوق';

  @override
  String get waiter => 'النادل';

  @override
  String get superAdmin2 => 'مشرف عام';

  @override
  String get platformOwnerAllRestaurantsAndAll =>
      'مالك المنصة: جميع المطاعم وجميع الإعدادات';

  @override
  String get fullAccessExceptPlatformDiagnostics =>
      'وصول كامل باستثناء تشخيص المنصة';

  @override
  String get everythingExceptDiagnostics => 'كل شيء باستثناء التشخيص';

  @override
  String get reservationsCustomersAndOpeningTables =>
      'الحجوزات والعملاء وفتح الطاولات';

  @override
  String get billingPaymentsReservationsAndReports =>
      'الفواتير والمدفوعات والحجوزات والتقارير';

  @override
  String get takingOrdersAndReservations => 'أخذ الطلبات والحجوزات';

  @override
  String get thisBusinessAccountIsInactivePlease =>
      'حساب هذا النشاط غير نشط. يرجى التواصل مع الدعم.';

  @override
  String get deviceIsNotActivated => 'الجهاز غير مفعّل.';

  @override
  String get invalidProvisioningCode => 'رمز التهيئة غير صالح.';

  @override
  String get provisioningIsDisabled => 'التهيئة معطّلة.';

  @override
  String tooManyAttemptsTryAgainIn(Object value) {
    return 'محاولات كثيرة جداً. حاول مرة أخرى بعد $value ثانية.';
  }

  @override
  String get activateThisDevice => 'تفعيل هذا الجهاز';

  @override
  String get signInWithYourUsernameAnd =>
      'سجّل الدخول باسم المستخدم والرمز السري. يربط الموظفون هذا الجهاز بمطعمهم، ويحصل المشرفون العامون على لوحة تحكم المنصة.';

  @override
  String get username => 'اسم المستخدم';

  @override
  String get enterYourUsername => 'أدخل اسم المستخدم';

  @override
  String get pin => 'الرمز السري';

  @override
  String get activateDevice => 'تفعيل الجهاز';

  @override
  String createdTheOwnerCanActivateTheir(Object businessName) {
    return 'تم إنشاء $businessName. يمكن للمالك تفعيل جهازه الآن.';
  }

  @override
  String get requiredLabel => 'مطلوب';

  @override
  String get addANewRestaurant => 'أضف مطعماً\nجديداً.';

  @override
  String get openYourRestaurant => 'افتح\nمطعمك.';

  @override
  String get createTheRestaurantWorkspaceAndIts =>
      'أنشئ مساحة عمل المطعم وحساب مالكه. يسجّل المالك الدخول على جهازه باسم المستخدم والرمز السري اللذين تحددهما.';

  @override
  String get createTheBusinessWorkspaceAndThe =>
      'أنشئ مساحة عمل النشاط وحساب المالك. يمكنك إضافة الموظفين والطاولات والقائمة لاحقاً.';

  @override
  String get authorisation => 'التفويض';

  @override
  String get provisioningCode => 'رمز التهيئة';

  @override
  String get restaurant => 'المطعم';

  @override
  String get restaurantName => 'اسم المطعم';

  @override
  String get phone => 'الهاتف';

  @override
  String get address => 'العنوان';

  @override
  String get currencyCode => 'رمز العملة';

  @override
  String get symbol => 'الرمز';

  @override
  String get vatTax => 'ضريبة القيمة المضافة / الضريبة %';

  @override
  String get serviceCharge => 'رسوم الخدمة %';

  @override
  String get ownerAccount => 'حساب المالك';

  @override
  String get fullName => 'الاسم الكامل';

  @override
  String get usedOncePerDeviceToActivate =>
      'يُستخدم مرة واحدة لكل جهاز لتفعيله';

  @override
  String get atLeast3Characters => '3 أحرف على الأقل';

  @override
  String get createRestaurant => 'إنشاء المطعم';

  @override
  String superAdminEnterYourDigitPin(Object pinLength) {
    return 'المشرف العام · أدخل رمزك السري المكوّن من $pinLength أرقام';
  }

  @override
  String enterYourDigitPin(Object pinLength) {
    return 'أدخل رمزك السري المكوّن من $pinLength أرقام';
  }

  @override
  String get staffPins => 'الموظفون والرموز السرية';

  @override
  String get addStaff => 'إضافة موظف';

  @override
  String get restricted => 'مقيّد';

  @override
  String get onlyOwnersAndManagersCanManage =>
      'يمكن للمالكين والمديرين فقط إدارة الموظفين.';

  @override
  String get noStaffYet => 'لا يوجد موظفون بعد';

  @override
  String get addYourTeamSoEveryoneCan =>
      'أضف فريقك ليتمكن الجميع من الدخول برمزهم السري الخاص.';

  @override
  String get you => 'أنت';

  @override
  String get disabled => 'معطّل';

  @override
  String lastIn(Object value) {
    return 'آخر دخول $value';
  }

  @override
  String disable(Object firstName) {
    return 'هل تريد تعطيل $firstName؟';
  }

  @override
  String get theyWillNoLongerBeAble =>
      'لن يتمكن من فتح التطبيق برمزه السري بعد الآن.';

  @override
  String get disable2 => 'تعطيل';

  @override
  String get runYourFloorWithConfidence => 'أدِر صالتك\nبثقة.';

  @override
  String get reservationsLiveTableStatusCustomersAnd =>
      'الحجوزات وحالة الطاولات المباشرة والعملاء والفواتير — متزامنة على جميع الأجهزة.';

  @override
  String get floorPlans => 'مخططات الطوابق';

  @override
  String get realtimeSync => 'مزامنة فورية';

  @override
  String get onlyAnOwnerCanAssignThe => 'يمكن للمالك فقط تعيين دور «المالك».';

  @override
  String get staffMemberUpdated => 'تم تحديث الموظف';

  @override
  String get staffMemberAdded => 'تمت إضافة الموظف';

  @override
  String get editStaffMember => 'تعديل الموظف';

  @override
  String get addStaffMember => 'إضافة موظف';

  @override
  String get eachStaffMemberUnlocksTheApp =>
      'يفتح كل موظف التطبيق برمزه السري الخاص';

  @override
  String get uniqueAcrossAllRestaurantsUsedTo =>
      'فريد عبر جميع المطاعم؛ يُستخدم لتفعيل الأجهزة';

  @override
  String get phoneOptional => 'الهاتف (اختياري)';

  @override
  String get role => 'الدور';

  @override
  String get newPinLeaveEmptyToKeep =>
      'رمز سري جديد (اتركه فارغاً للإبقاء على الحالي)';

  @override
  String get thisBillIsAlreadyClosed => 'هذه الفاتورة مغلقة بالفعل.';

  @override
  String get addAtLeastOneItem => 'أضف صنفاً واحداً على الأقل.';

  @override
  String get paymentsDoNotCoverTheBill => 'المدفوعات لا تغطي إجمالي الفاتورة.';

  @override
  String get onlyOpenBillsCanBeVoided => 'يمكن إلغاء الفواتير المفتوحة فقط.';

  @override
  String get open => 'مفتوحة';

  @override
  String get paid => 'مدفوعة';

  @override
  String get voidLabel => 'ملغاة';

  @override
  String get dineIn => 'داخل المطعم';

  @override
  String get takeaway => 'سفري';

  @override
  String get delivery => 'توصيل';

  @override
  String get cash => 'نقداً';

  @override
  String get card => 'بطاقة';

  @override
  String get mobileBanking => 'الخدمات المصرفية عبر الجوال';

  @override
  String get other => 'أخرى';

  @override
  String get sessionExpiredUnlockAgain => 'انتهت الجلسة. افتح القفل مرة أخرى.';

  @override
  String get selectAtLeastOneTableFor =>
      'اختر طاولة واحدة على الأقل للطلب داخل المطعم.';

  @override
  String get addItemsBeforeTakingPayment => 'أضف أصنافاً قبل استلام الدفع.';

  @override
  String paymentComplete(Object value) {
    return 'اكتمل الدفع · $value';
  }

  @override
  String get printReceipt => 'هل تريد طباعة الإيصال؟';

  @override
  String billHasBeenSettled(Object billNumber) {
    return 'تمت تسوية الفاتورة رقم $billNumber.';
  }

  @override
  String get print => 'طباعة';

  @override
  String get notNow => 'ليس الآن';

  @override
  String get discountCannotExceed100 => 'لا يمكن أن يتجاوز الخصم 100%';

  @override
  String noteFor(Object itemName) {
    return 'ملاحظة على $itemName';
  }

  @override
  String get eGNoOnionExtraSpicy => 'مثال: بدون بصل، حار جداً';

  @override
  String voidBill(Object billNumber) {
    return 'هل تريد إلغاء الفاتورة رقم $billNumber؟';
  }

  @override
  String get reason => 'السبب';

  @override
  String get voidBill2 => 'إلغاء الفاتورة';

  @override
  String get pleaseGiveAReason => 'يرجى ذكر السبب';

  @override
  String get billVoided => 'تم إلغاء الفاتورة';

  @override
  String get billNotFound => 'الفاتورة غير موجودة';

  @override
  String bill(Object billNumber) {
    return 'فاتورة رقم $billNumber';
  }

  @override
  String get sharePdf => 'مشاركة PDF';

  @override
  String ticket(Object itemCount) {
    return 'الطلب ($itemCount)';
  }

  @override
  String get discount => 'خصم';

  @override
  String get percent => 'نسبة %';

  @override
  String amount(Object currencySymbol) {
    return 'المبلغ $currencySymbol';
  }

  @override
  String get percentage => 'نسبة مئوية';

  @override
  String get amount2 => 'المبلغ';

  @override
  String get remove => 'إزالة';

  @override
  String get apply => 'تطبيق';

  @override
  String get searchMenuOrTypeCode => 'ابحث في القائمة أو اكتب الرمز…';

  @override
  String get all => 'الكل';

  @override
  String get noMenuItems => 'لا توجد أصناف في القائمة';

  @override
  String get addItemsInTheMenuSection => 'أضف الأصناف من قسم القائمة.';

  @override
  String get soldOut => 'نفد';

  @override
  String opened(Object value) {
    return 'فُتحت $value';
  }

  @override
  String get saving => 'جارٍ الحفظ…';

  @override
  String get guests => 'الضيوف';

  @override
  String get noItemsYet => 'لا توجد أصناف بعد';

  @override
  String get tapMenuItemsToAddThem =>
      'اضغط على أصناف القائمة لإضافتها إلى هذه الفاتورة.';

  @override
  String get subtotal => 'المجموع الفرعي';

  @override
  String discount2(Object value) {
    return 'الخصم ($value%)';
  }

  @override
  String get add => 'إضافة';

  @override
  String serviceCharge2(Object value) {
    return 'رسوم الخدمة ($value%)';
  }

  @override
  String vat(Object value) {
    return 'ضريبة القيمة المضافة ($value%)';
  }

  @override
  String get total => 'الإجمالي';

  @override
  String paid2(Object methodLabel) {
    return 'مدفوعة · $methodLabel';
  }

  @override
  String voidReason(Object voidReason) {
    return 'سبب الإلغاء: $voidReason';
  }

  @override
  String get noPermissionToSettle => 'لا تملك صلاحية التسوية';

  @override
  String pay(Object value) {
    return 'دفع $value';
  }

  @override
  String get printReceipt2 => 'طباعة الإيصال';

  @override
  String get newBill => 'فاتورة جديدة';

  @override
  String get history => 'السجل';

  @override
  String get noOpenBills => 'لا توجد فواتير مفتوحة';

  @override
  String get startABillFromATable =>
      'ابدأ فاتورة من طاولة في المخطط، أو من حجز تم إجلاسه، أو من هنا.';

  @override
  String itemsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count صنف',
      many: '$count صنفاً',
      few: '$count أصناف',
      two: 'صنفان',
      one: 'صنف واحد',
      zero: 'لا أصناف',
    );
    return '$_temp0';
  }

  @override
  String guestsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ضيف',
      many: '$count ضيفاً',
      few: '$count ضيوف',
      two: 'ضيفان',
      one: 'ضيف واحد',
      zero: 'لا ضيوف',
    );
    return '$_temp0';
  }

  @override
  String msg2(String itemCount, String guests) {
    return '$itemCount · $guests';
  }

  @override
  String get noClosedBills => 'لا توجد فواتير مغلقة';

  @override
  String get settledAndVoidedBillsForThis =>
      'تظهر هنا الفواتير المسدّدة والملغاة لهذا اليوم.';

  @override
  String get revenue => 'الإيرادات';

  @override
  String get billsPaid => 'الفواتير المدفوعة';

  @override
  String get avgBill => 'متوسط الفاتورة';

  @override
  String get startBill => 'بدء الفاتورة';

  @override
  String get tables => 'الطاولات';

  @override
  String get noTablesConfiguredYetUseThe =>
      'لم يتم إعداد أي طاولات بعد — استخدم محرر مخطط الطابق.';

  @override
  String get hasAnOpenBill => 'لديها فاتورة مفتوحة';

  @override
  String get customerPhoneOptional => 'هاتف العميل (اختياري)';

  @override
  String visitsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count زيارة',
      many: '$count زيارة',
      few: '$count زيارات',
      two: 'زيارتان',
      one: 'زيارة واحدة',
      zero: 'لا زيارات',
    );
    return '$_temp0';
  }

  @override
  String msg3(Object customerName, String visitCount) {
    return '$customerName · $visitCount';
  }

  @override
  String get paymentsDoNotCoverTheTotal => 'المدفوعات لا تغطي الإجمالي بعد.';

  @override
  String get takePayment => 'استلام الدفع';

  @override
  String bill2(Object billNumber, Object title) {
    return 'فاتورة رقم $billNumber · $title';
  }

  @override
  String complete(Object value) {
    return 'إتمام · $value';
  }

  @override
  String remaining(Object value) {
    return 'المتبقي $value';
  }

  @override
  String get amountDue => 'المبلغ المستحق';

  @override
  String get change => 'الباقي';

  @override
  String get quickCash => 'نقد سريع';

  @override
  String get exact => 'المبلغ المضبوط';

  @override
  String get splitPayment => 'تقسيم الدفع';

  @override
  String get referenceTrxid => 'المرجع / رقم المعاملة';

  @override
  String get businessNotFound => 'لم يتم العثور على النشاط.';

  @override
  String get unlimited => 'غير محدود';

  @override
  String get restaurantProfileSaved => 'تم حفظ ملف المطعم';

  @override
  String get restaurantProfile => 'ملف المطعم';

  @override
  String get onlyOwnersAndManagersCanEdit =>
      'يمكن للمالكين والمديرين فقط تعديل ملف المطعم.';

  @override
  String get shownOnReceiptsAndTheLock => 'يظهر على الإيصالات وشاشة القفل';

  @override
  String get name => 'الاسم';

  @override
  String get email => 'البريد الإلكتروني';

  @override
  String get currencyVatAndServiceCharge =>
      'العملة وضريبة القيمة المضافة ورسوم الخدمة';

  @override
  String get receiptFooter => 'تذييل الإيصال';

  @override
  String get defaultsForNewBookings => 'القيم الافتراضية للحجوزات الجديدة';

  @override
  String get defaultDuration => 'المدة الافتراضية';

  @override
  String openingHours0000(Object value, Object value2) {
    return 'ساعات العمل: $value:00 – $value2:00';
  }

  @override
  String get customerNameIsRequired => 'اسم العميل مطلوب.';

  @override
  String get enterAValidPhoneNumber => 'أدخل رقم هاتف صحيحاً.';

  @override
  String aCustomerWithThisPhoneAlready(Object existingName) {
    return 'يوجد عميل بهذا الرقم بالفعل ($existingName).';
  }

  @override
  String phoneAlreadyBelongsTo(Object existingName) {
    return 'هذا الرقم مسجّل بالفعل باسم $existingName.';
  }

  @override
  String get customer => 'العميل';

  @override
  String customersCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عميل',
      many: '$count عميلاً',
      few: '$count عملاء',
      two: 'عميلان',
      one: 'عميل واحد',
      zero: 'لا عملاء',
    );
    return '$_temp0';
  }

  @override
  String thisRestaurantCanHaveAtMost(String maxCustomers) {
    return 'يمكن لهذا المطعم أن يضم $maxCustomers كحد أقصى. اطلب من مشرف المنصة رفع الحد.';
  }

  @override
  String get addCustomer => 'إضافة عميل';

  @override
  String get selectACustomer => 'اختر عميلاً';

  @override
  String get seeContactDetailsVisitStatsAnd =>
      'اطّلع على بيانات التواصل وإحصاءات الزيارات والحجوزات السابقة.';

  @override
  String get recentlyActiveFirst => 'الأكثر نشاطاً مؤخراً أولاً';

  @override
  String recentlyActiveFirstMax(Object maxCustomers) {
    return 'الأكثر نشاطاً مؤخراً أولاً · بحد أقصى $maxCustomers';
  }

  @override
  String get searchPhoneOrName => 'ابحث بالهاتف أو الاسم…';

  @override
  String get noCustomersYet => 'لا يوجد عملاء بعد';

  @override
  String noMatchFor(Object query) {
    return 'لا نتائج مطابقة لـ «$query»';
  }

  @override
  String get customersAreCreatedAutomaticallyWithReservations =>
      'يُنشأ العملاء تلقائياً مع الحجوزات، أو يمكنك إضافة عميل الآن.';

  @override
  String get searchMatchesTheStartOfA =>
      'يطابق البحث بداية رقم الهاتف أو الاسم.';

  @override
  String msg4(Object value, String visitCount) {
    return '$value · $visitCount';
  }

  @override
  String get customerNotFound => 'العميل غير موجود';

  @override
  String get thisCustomerMayHaveBeenDeleted => 'ربما تم حذف هذا العميل.';

  @override
  String delete(Object customerName) {
    return 'هل تريد حذف $customerName؟';
  }

  @override
  String get theCustomerProfileIsRemovedPast =>
      'سيتم حذف ملف العميل. تبقى الحجوزات والفواتير السابقة.';

  @override
  String get delete2 => 'حذف';

  @override
  String get customerDeleted => 'تم حذف العميل';

  @override
  String get vip => 'VIP';

  @override
  String get newReservation => 'حجز جديد';

  @override
  String get call => 'اتصال';

  @override
  String get edit => 'تعديل';

  @override
  String get deleteCustomer => 'حذف العميل';

  @override
  String reservationsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count حجز',
      many: '$count حجزاً',
      few: '$count حجوزات',
      two: 'حجزان',
      one: 'حجز واحد',
      zero: 'لا حجوزات',
    );
    return '$_temp0';
  }

  @override
  String frequentNoShowOfConsiderConfirming(
    Object noShowCount,
    String reservationCount,
  ) {
    return 'يتغيّب كثيراً: $noShowCount من $reservationCount. يُفضّل التأكيد هاتفياً.';
  }

  @override
  String get visits => 'الزيارات';

  @override
  String get totalSpent => 'إجمالي الإنفاق';

  @override
  String get avgSpend => 'متوسط الإنفاق';

  @override
  String get noShows => 'حالات التغيّب';

  @override
  String get lastVisit => 'آخر زيارة';

  @override
  String get preferences => 'التفضيلات';

  @override
  String birthday(Object value) {
    return 'تاريخ الميلاد · $value';
  }

  @override
  String get reservationHistory => 'سجل الحجوزات';

  @override
  String get refresh => 'تحديث';

  @override
  String get noReservationsYet => 'لا توجد حجوزات بعد.';

  @override
  String get bills => 'الفواتير';

  @override
  String get noBillsYet => 'لا توجد فواتير بعد.';

  @override
  String get family => 'عائلة';

  @override
  String get vegetarian => 'نباتي';

  @override
  String get customerUpdated => 'تم تحديث العميل';

  @override
  String get customerAdded => 'تمت إضافة العميل';

  @override
  String get editCustomer => 'تعديل العميل';

  @override
  String get newCustomer => 'عميل جديد';

  @override
  String get phoneNumberIsRequiredAndMust =>
      'رقم الهاتف مطلوب ويجب أن يكون فريداً';

  @override
  String get saveCustomer => 'حفظ العميل';

  @override
  String get phone2 => 'الهاتف *';

  @override
  String get enterAValidPhoneNumber2 => 'أدخل رقم هاتف صحيحاً';

  @override
  String get fullName2 => 'الاسم الكامل *';

  @override
  String get invalidEmail => 'بريد إلكتروني غير صالح';

  @override
  String get birthday2 => 'تاريخ الميلاد';

  @override
  String get addBirthday => 'إضافة تاريخ الميلاد';

  @override
  String get vipGuest => 'ضيف VIP';

  @override
  String get tags => 'الوسوم';

  @override
  String get custom => 'مخصّص';

  @override
  String get addTag => 'إضافة وسم';

  @override
  String get notesAllergiesPreferences => 'ملاحظات (حساسية، تفضيلات…)';

  @override
  String get goodMorning => 'صباح الخير';

  @override
  String get goodAfternoon => 'مساء الخير';

  @override
  String get goodEvening => 'مساء النور';

  @override
  String get todaySRevenue => 'إيرادات اليوم';

  @override
  String billsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فاتورة',
      many: '$count فاتورة',
      few: '$count فواتير',
      two: 'فاتورتان',
      one: 'فاتورة واحدة',
      zero: 'لا فواتير',
    );
    return '$_temp0';
  }

  @override
  String avg(String bills, Object value) {
    return '$bills · المتوسط $value';
  }

  @override
  String get reservationsToday => 'حجوزات اليوم';

  @override
  String coversCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مقعد',
      many: '$count مقعداً',
      few: '$count مقاعد',
      two: 'مقعدان',
      one: 'مقعد واحد',
      zero: 'لا مقاعد',
    );
    return '$_temp0';
  }

  @override
  String expected(String covers) {
    return 'المتوقع: $covers';
  }

  @override
  String get tablesOccupied => 'الطاولات المشغولة';

  @override
  String get setUpYourFloorPlan => 'أعدّ مخطط الطابق';

  @override
  String freeNow(Object value) {
    return '$value متاحة الآن';
  }

  @override
  String get openBills => 'الفواتير المفتوحة';

  @override
  String get liveFloor => 'الصالة المباشرة';

  @override
  String get revenueLast7Days => 'الإيرادات · آخر 7 أيام';

  @override
  String get upNext => 'التالي';

  @override
  String get viewAll => 'عرض الكل';

  @override
  String get noMoreArrivalsToday => 'لا مزيد من الوصول اليوم.';

  @override
  String msg5(String partySize, Object tablesLabel) {
    return '$partySize · $tablesLabel';
  }

  @override
  String get lateLabel => 'متأخر';

  @override
  String get todayAtAGlance => 'اليوم في لمحة';

  @override
  String get guestsServed => 'الضيوف الذين تمت خدمتهم';

  @override
  String get discountsGiven => 'الخصومات الممنوحة';

  @override
  String get vatCollected => 'ضريبة القيمة المضافة المحصّلة';

  @override
  String get cancellationsNoShows => 'الإلغاءات / حالات التغيّب';

  @override
  String get voidedBills => 'الفواتير الملغاة';

  @override
  String get round => 'دائرية';

  @override
  String get rectangle => 'مستطيلة';

  @override
  String get square => 'مربعة';

  @override
  String get kitchen => 'المطبخ';

  @override
  String get barCounter => 'منضدة البار';

  @override
  String get register => 'الصندوق';

  @override
  String get hostStand => 'منصة الاستقبال';

  @override
  String get entrance => 'المدخل';

  @override
  String get restroom => 'دورة المياه';

  @override
  String get stage => 'المسرح';

  @override
  String get buffet => 'البوفيه';

  @override
  String get storage => 'المخزن';

  @override
  String get stairs => 'الدرج';

  @override
  String get wall => 'جدار';

  @override
  String get window => 'نافذة';

  @override
  String get pillar => 'عمود';

  @override
  String get plant => 'نبتة';

  @override
  String get zoneArea => 'منطقة / قسم';

  @override
  String get labelIsRequired => 'التسمية مطلوبة';

  @override
  String anotherTableAlreadyUses(Object trimmed) {
    return 'طاولة أخرى تستخدم «$trimmed» بالفعل';
  }

  @override
  String get available => 'متاحة';

  @override
  String get reservedSoon => 'محجوزة قريباً';

  @override
  String get occupied => 'مشغولة';

  @override
  String get discardChanges => 'هل تريد تجاهل التغييرات؟';

  @override
  String get youHaveUnsavedLayoutChangesLeave =>
      'لديك تغييرات غير محفوظة في التخطيط. هل تريد المغادرة دون حفظ؟';

  @override
  String get discard => 'تجاهل';

  @override
  String get floorPlanSaved => 'تم حفظ مخطط الطابق';

  @override
  String floorsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count طابق',
      many: '$count طابقاً',
      few: '$count طوابق',
      two: 'طابقان',
      one: 'طابق واحد',
      zero: 'لا طوابق',
    );
    return '$_temp0';
  }

  @override
  String thisRestaurantCanHaveAtMost2(String maxFloors) {
    return 'يمكن لهذا المطعم أن يضم $maxFloors كحد أقصى. اطلب من مشرف المنصة رفع الحد.';
  }

  @override
  String get newFloorArea => 'طابق / منطقة جديدة';

  @override
  String get nameEGRooftop => 'الاسم (مثال: السطح)';

  @override
  String get create => 'إنشاء';

  @override
  String get renameFloor => 'إعادة تسمية الطابق';

  @override
  String delete3(Object floorName) {
    return 'هل تريد حذف «$floorName»؟';
  }

  @override
  String get allTablesAndStructuresOnThis =>
      'ستتم إزالة جميع الطاولات والعناصر في هذا الطابق. تحتفظ الحجوزات الحالية بأسماء طاولاتها.';

  @override
  String get deleteFloor => 'حذف الطابق';

  @override
  String get floorPlanEditor => 'محرر مخطط الطابق';

  @override
  String get floorPlanEditingHasBeenTurned =>
      'قام مشرف المنصة بإيقاف تعديل مخطط الطابق لهذا المطعم.';

  @override
  String get onlyOwnersAndManagersCanEdit2 =>
      'يمكن للمالكين والمديرين فقط تعديل مخطط الطابق.';

  @override
  String get back => 'رجوع';

  @override
  String get undoCtrlZ => 'تراجع (Ctrl+Z)';

  @override
  String get snapToGridOn => 'المحاذاة إلى الشبكة: مفعّلة';

  @override
  String get snapToGridOff => 'المحاذاة إلى الشبكة: معطّلة';

  @override
  String get createYourFirstFloor => 'أنشئ طابقك الأول';

  @override
  String get aFloorIsADiningArea =>
      'الطابق هو منطقة طعام مثل «القاعة الرئيسية» أو «الشرفة». أضف إليه الطاولات والعناصر.';

  @override
  String thePlatformAdminAllowsAtMost(Object maxFloors) {
    return 'يسمح مشرف المنصة بحد أقصى $maxFloors طابق/طوابق لهذا المطعم.';
  }

  @override
  String get addFloor => 'إضافة طابق';

  @override
  String get floorOptions => 'خيارات الطابق';

  @override
  String canvas(Object pLabel) {
    return 'مساحة الرسم: $pLabel';
  }

  @override
  String get tapAddToPlaceTablesAnd => 'اضغط «إضافة» لوضع الطاولات والعناصر';

  @override
  String get pickATableOrStructureFrom =>
      'اختر طاولة أو عنصراً من اللوحة اليسرى';

  @override
  String get selectItem => 'اختر عنصراً';

  @override
  String edit2(Object selectedLabel) {
    return 'تعديل $selectedLabel';
  }

  @override
  String get zoomIn => 'تكبير';

  @override
  String get zoomOut => 'تصغير';

  @override
  String get fitToScreen => 'ملاءمة الشاشة';

  @override
  String availableReservedOccupied(
    Object available,
    Object reserved,
    Object occupied,
  ) {
    return '$available متاحة · $reserved محجوزة · $occupied مشغولة';
  }

  @override
  String get editLayout => 'تعديل التخطيط';

  @override
  String get reservation => 'حجز';

  @override
  String get noFloorPlanYet => 'لا يوجد مخطط طابق بعد';

  @override
  String get designYourDiningRoomAddTables =>
      'صمّم صالة الطعام: أضف الطاولات مع الكراسي والمطبخ والبار والصندوق.';

  @override
  String get openFloorEditor => 'فتح محرر الطابق';

  @override
  String next(Object value) {
    return 'التالي $value';
  }

  @override
  String get reserved1h => 'محجوزة (أقل من ساعة)';

  @override
  String get seatsForNewTable => 'عدد المقاعد للطاولة الجديدة';

  @override
  String get structures => 'العناصر';

  @override
  String add2(Object label) {
    return 'إضافة $label';
  }

  @override
  String get table => 'طاولة';

  @override
  String get structure => 'عنصر';

  @override
  String get tableLabel => 'تسمية الطاولة';

  @override
  String get label => 'التسمية';

  @override
  String get shape => 'الشكل';

  @override
  String get rect => 'مستطيل';

  @override
  String get chairs => 'الكراسي';

  @override
  String get theTableGrowsAutomaticallyWithThe =>
      'تكبر الطاولة تلقائياً مع زيادة عدد الكراسي.';

  @override
  String get orientation => 'الاتجاه';

  @override
  String get type => 'النوع';

  @override
  String get width => 'العرض';

  @override
  String get height => 'الارتفاع';

  @override
  String get rotate90 => 'تدوير 90°';

  @override
  String get duplicate => 'تكرار';

  @override
  String positionSize(
    Object value,
    Object value2,
    Object value3,
    Object value4,
  ) {
    return 'الموضع $value، $value2 · الحجم $value3×$value4';
  }

  @override
  String get small => 'صغير';

  @override
  String get medium => 'متوسط';

  @override
  String get large => 'كبير';

  @override
  String get extraLarge => 'كبير جداً';

  @override
  String table2(Object tLabel) {
    return 'الطاولة $tLabel';
  }

  @override
  String seatsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مقعد',
      many: '$count مقعداً',
      few: '$count مقاعد',
      two: 'مقعدان',
      one: 'مقعد واحد',
      zero: 'لا مقاعد',
    );
    return '$_temp0';
  }

  @override
  String msg6(String seats, Object tableShapeLabel) {
    return '$seats · $tableShapeLabel';
  }

  @override
  String openedBy(Object value, Object openedByName) {
    return 'فُتحت $value بواسطة $openedByName';
  }

  @override
  String get openBill => 'فتح فاتورة';

  @override
  String get arrivingSoon => 'وصول قريب';

  @override
  String get walkIn => 'زبون بدون حجز';

  @override
  String get seatWalkInStartBill => 'إجلاس زبون بدون حجز وبدء الفاتورة';

  @override
  String get todaySBookings => 'حجوزات اليوم';

  @override
  String get noMoreReservationsToday => 'لا مزيد من الحجوزات اليوم.';

  @override
  String msg7(String partySize, Object statusLabel) {
    return '$partySize · $statusLabel';
  }

  @override
  String get categoryNameIsRequired => 'اسم الفئة مطلوب.';

  @override
  String get moveOrDeleteTheItemsIn => 'انقل أصناف هذه الفئة أو احذفها أولاً.';

  @override
  String get itemNameIsRequired => 'اسم الصنف مطلوب.';

  @override
  String get priceCannotBeNegative => 'لا يمكن أن يكون السعر سالباً.';

  @override
  String thisRestaurantCanHaveAtMost3(Object maxMenuCategories) {
    return 'يمكن لهذا المطعم أن يضم $maxMenuCategories فئة كحد أقصى في القائمة. اطلب من مشرف المنصة رفع الحد.';
  }

  @override
  String get newCategory => 'فئة جديدة';

  @override
  String get nameEGStarters => 'الاسم (مثال: المقبلات)';

  @override
  String thisRestaurantCanHaveAtMost4(Object maxMenuItems) {
    return 'يمكن لهذا المطعم أن يضم $maxMenuItems صنفاً كحد أقصى في القائمة. اطلب من مشرف المنصة رفع الحد.';
  }

  @override
  String get renameCategory => 'إعادة تسمية الفئة';

  @override
  String delete4(Object cName) {
    return 'هل تريد حذف «$cName»؟';
  }

  @override
  String get onlyEmptyCategoriesCanBeDeleted => 'يمكن حذف الفئات الفارغة فقط.';

  @override
  String get rename => 'إعادة تسمية';

  @override
  String get addCategory => 'إضافة فئة';

  @override
  String get buildYourMenu => 'أنشئ قائمتك';

  @override
  String get createCategoriesStartersMainsDrinksAnd =>
      'أنشئ فئات (مقبلات، أطباق رئيسية، مشروبات…) وأضف أصنافاً بأسعارها.';

  @override
  String get noItemsInThisCategory => 'لا توجد أصناف في هذه الفئة';

  @override
  String get noItemsMatch => 'لا توجد أصناف مطابقة';

  @override
  String get addItem => 'إضافة صنف';

  @override
  String categoriesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فئة',
      many: '$count فئة',
      few: '$count فئات',
      two: 'فئتان',
      one: 'فئة واحدة',
      zero: 'لا فئات',
    );
    return '$_temp0';
  }

  @override
  String msg8(String itemsLength, String categoriesLength) {
    return '$itemsLength · $categoriesLength';
  }

  @override
  String max(String maxMenuCategories) {
    return 'الحد الأقصى $maxMenuCategories';
  }

  @override
  String max2(String maxMenuItems) {
    return 'الحد الأقصى $maxMenuItems';
  }

  @override
  String get searchItemsOrCode => 'ابحث عن صنف أو رمز';

  @override
  String get category => 'الفئة';

  @override
  String get itemAdded => 'تمت إضافة الصنف';

  @override
  String get itemUpdated => 'تم تحديث الصنف';

  @override
  String delete5(Object itemName) {
    return 'هل تريد حذف $itemName؟';
  }

  @override
  String get existingBillsKeepTheItemName =>
      'تحتفظ الفواتير الحالية باسم الصنف وسعره.';

  @override
  String get newMenuItem => 'صنف جديد في القائمة';

  @override
  String get editMenuItem => 'تعديل صنف القائمة';

  @override
  String get chooseACategory => 'اختر فئة';

  @override
  String get price => 'السعر';

  @override
  String get enterAPrice => 'أدخل السعر';

  @override
  String get shortCodeOptional => 'رمز مختصر (اختياري)';

  @override
  String get description => 'الوصف';

  @override
  String get spicy => 'حار';

  @override
  String get partySizeMustBeAtLeast => 'يجب ألا يقل عدد الأشخاص عن 1.';

  @override
  String get durationIsTooShort => 'المدة قصيرة جداً.';

  @override
  String get selectACustomer2 => 'اختر عميلاً.';

  @override
  String get pending => 'قيد الانتظار';

  @override
  String get confirmed => 'مؤكد';

  @override
  String get seated => 'تم الإجلاس';

  @override
  String get completed => 'مكتمل';

  @override
  String get cancelled => 'ملغى';

  @override
  String get noShow => 'لم يحضر';

  @override
  String get online => 'عبر الإنترنت';

  @override
  String get socialMedia => 'وسائل التواصل الاجتماعي';

  @override
  String get none => 'لا شيء';

  @override
  String get anniversary => 'ذكرى سنوية';

  @override
  String get business => 'عمل';

  @override
  String get dateNight => 'موعد رومانسي';

  @override
  String get celebration => 'احتفال';

  @override
  String get noTable => 'بدون طاولة';

  @override
  String get cancelReservation => 'هل تريد إلغاء الحجز؟';

  @override
  String get markAsNoShow => 'هل تريد تحديده كـ «لم يحضر»؟';

  @override
  String theTablesWillBeReleased(Object customerName, String partySize) {
    return '$customerName · $partySize. ستُحرَّر الطاولات.';
  }

  @override
  String get cancelBooking => 'إلغاء الحجز';

  @override
  String get markNoShow => 'تحديد كـ «لم يحضر»';

  @override
  String get keep => 'إبقاء';

  @override
  String get guestSeated => 'تم إجلاس الضيف';

  @override
  String seatedBillOpened(Object customerName) {
    return 'تم إجلاس $customerName · فُتحت الفاتورة';
  }

  @override
  String markedAs(Object value) {
    return 'تم التحديد كـ $value';
  }

  @override
  String get doubleBooking => 'حجز مزدوج';

  @override
  String tableIsAlreadyBookedInThis(Object labels) {
    return 'الطاولة $labels محجوزة بالفعل في هذا الوقت. هل تريد الحفظ على أي حال؟';
  }

  @override
  String get saveAnyway => 'حفظ على أي حال';

  @override
  String get noTableAssigned => 'لم تُحدَّد طاولة';

  @override
  String get saveThisReservationWithoutATable =>
      'هل تريد حفظ هذا الحجز بدون طاولة؟ يمكنك تحديد واحدة لاحقاً.';

  @override
  String get reservationUpdated => 'تم تحديث الحجز';

  @override
  String reservationBookedFor(Object customerName) {
    return 'تم حجز موعد لـ $customerName';
  }

  @override
  String get guest => 'الضيف';

  @override
  String get searchByPhoneOrNameDetails =>
      'ابحث بالهاتف أو الاسم — تُملأ البيانات تلقائياً';

  @override
  String get guestName => 'اسم الضيف *';

  @override
  String get emailOptional => 'البريد الإلكتروني (اختياري)';

  @override
  String get aNewCustomerProfileWillBe =>
      'سيتم إنشاء ملف عميل جديد (أو مطابقته بالهاتف) عند الحفظ.';

  @override
  String get booking => 'الحجز';

  @override
  String get partySize => 'عدد الأشخاص';

  @override
  String get duration => 'المدة';

  @override
  String get availabilityCheckedForTheSelectedTime =>
      'تم التحقق من التوفر للوقت المحدد';

  @override
  String noFreeTableFitsAtThis(String partySize) {
    return 'لا توجد طاولة شاغرة تتسع لـ $partySize في هذا الوقت.';
  }

  @override
  String get auto => 'تلقائي';

  @override
  String get noTableSelected => 'لم تُختر طاولة';

  @override
  String forLabel(String seats, String partySize) {
    return '$seats لـ $partySize';
  }

  @override
  String get chooseOnFloorPlan => 'اختر من مخطط الطابق';

  @override
  String get details => 'التفاصيل';

  @override
  String get status => 'الحالة';

  @override
  String get source => 'المصدر';

  @override
  String get occasion => 'المناسبة';

  @override
  String get notesSpecialRequests => 'ملاحظات / طلبات خاصة';

  @override
  String get selectAReturningGuestToSee =>
      'اختر ضيفاً سبق أن زارنا لعرض زياراته وحجوزاته السابقة.';

  @override
  String get editReservation => 'تعديل الحجز';

  @override
  String get changeStatus => 'تغيير الحالة';

  @override
  String mark(Object value) {
    return 'تحديد كـ $value';
  }

  @override
  String get book => 'حجز';

  @override
  String bookingsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count حجز',
      many: '$count حجزاً',
      few: '$count حجوزات',
      two: 'حجزان',
      one: 'حجز واحد',
      zero: 'لا حجوزات',
    );
    return '$_temp0';
  }

  @override
  String msg9(String activeLength, String covers) {
    return '$activeLength · $covers';
  }

  @override
  String get list => 'قائمة';

  @override
  String get timeline => 'الجدول الزمني';

  @override
  String get noReservations => 'لا توجد حجوزات';

  @override
  String nothingBookedForInThisView(Object value) {
    return 'لا توجد حجوزات لـ $value في هذا العرض.';
  }

  @override
  String get returningGuest => 'ضيف عائد';

  @override
  String get bookings => 'الحجوزات';

  @override
  String get spent => 'المُنفَق';

  @override
  String get previousReservations => 'الحجوزات السابقة';

  @override
  String get couldNotLoadHistory => 'تعذّر تحميل السجل';

  @override
  String get firstReservationForThisGuest => 'هذا أول حجز لهذا الضيف.';

  @override
  String pax(
    Object value,
    Object value2,
    Object partySize,
    Object tablesLabel,
  ) {
    return '$value · $value2 · $partySize أشخاص · $tablesLabel';
  }

  @override
  String get previousDay => 'اليوم السابق';

  @override
  String get today => 'اليوم';

  @override
  String get nextDay => 'اليوم التالي';

  @override
  String get callGuest => 'الاتصال بالضيف';

  @override
  String get seat => 'إجلاس';

  @override
  String get complete2 => 'إكمال';

  @override
  String noFreeTableCombinationSeats(Object partySize) {
    return 'لا توجد مجموعة طاولات شاغرة تتسع لـ $partySize.';
  }

  @override
  String booked(Object value) {
    return 'محجوزة $value';
  }

  @override
  String get selected => 'محدّدة';

  @override
  String get selectTables => 'اختر الطاولات';

  @override
  String msg10(String partySize, Object windowLabel) {
    return '$partySize · $windowLabel';
  }

  @override
  String get listView => 'عرض القائمة';

  @override
  String get mapView => 'عرض المخطط';

  @override
  String get noTablesConfigured => 'لم يتم إعداد طاولات';

  @override
  String get createTablesInTheFloorPlan =>
      'أنشئ الطاولات أولاً في محرر مخطط الطابق.';

  @override
  String ofLabel(Object seats, String partySize) {
    return '$seats من $partySize';
  }

  @override
  String get autoAssign => 'تعيين تلقائي';

  @override
  String get done => 'تم';

  @override
  String get diagnostics => 'التشخيص';

  @override
  String get onlyThePlatformSuperAdminCan =>
      'يمكن لمشرف المنصة العام فقط عرض التشخيص.';

  @override
  String get changePin => 'تغيير الرمز السري';

  @override
  String get appearance => 'المظهر';

  @override
  String get system => 'النظام';

  @override
  String get light => 'فاتح';

  @override
  String get dark => 'داكن';

  @override
  String get security => 'الأمان';

  @override
  String get autoLock => 'القفل التلقائي';

  @override
  String get lockTheAppAfterInactivityOn =>
      'قفل التطبيق بعد فترة من عدم النشاط على هذا الجهاز';

  @override
  String get never => 'أبداً';

  @override
  String get lockNow => 'قفل الآن';

  @override
  String get handTheDeviceToAnotherStaff => 'تسليم الجهاز لموظف آخر';

  @override
  String get nameAddressVatServiceChargeHours =>
      'الاسم والعنوان وضريبة القيمة المضافة ورسوم الخدمة وساعات العمل';

  @override
  String get addStaffRolesAndLockScreen =>
      'أضف الموظفين والأدوار ورموز شاشة القفل';

  @override
  String get tablesChairsKitchenBarRegister =>
      'الطاولات والكراسي والمطبخ والبار والصندوق…';

  @override
  String get categoriesItemsAndPrices => 'الفئات والأصناف والأسعار';

  @override
  String get device => 'الجهاز';

  @override
  String get businessId => 'معرّف النشاط';

  @override
  String get copy => 'نسخ';

  @override
  String get businessIdCopied => 'تم نسخ معرّف النشاط';

  @override
  String get rebuildCustomerSearchIndex => 'إعادة بناء فهرس بحث العملاء';

  @override
  String get runOnceAfterImportingCustomersFrom =>
      'شغّله مرة واحدة بعد استيراد العملاء من نظام آخر';

  @override
  String get diagnosticsLogs => 'التشخيص والسجلات';

  @override
  String get deactivateThisDevice => 'إلغاء تفعيل هذا الجهاز';

  @override
  String get deactivateDevice => 'هل تريد إلغاء تفعيل الجهاز؟';

  @override
  String get thisDeviceWillBeUnlinkedA =>
      'سيتم فصل هذا الجهاز. ستحتاج إلى اسم مستخدم ورمز سري لأحد الموظفين لتفعيله مجدداً.';

  @override
  String get deactivate => 'إلغاء التفعيل';

  @override
  String get rebuildSearchIndex => 'هل تريد إعادة بناء فهرس البحث؟';

  @override
  String get everyCustomerDocumentIsReadOnce =>
      'تتم قراءة مستند كل عميل مرة واحدة وتعديله عند الحاجة. مع نحو 17 ألف عميل يستهلك ذلك نحو 17 ألف عملية قراءة (وحتى 17 ألف عملية كتابة) من حصتك اليومية في Firestore. شغّله بعد الاستيراد فقط.';

  @override
  String get runNow => 'تشغيل الآن';

  @override
  String get starting => 'جارٍ البدء…';

  @override
  String scannedUpdated(Object scanned, Object patched) {
    return 'تم فحص $scanned · تم تحديث $patched';
  }

  @override
  String doneScannedUpdated(Object scanned, Object patched) {
    return 'تم: فُحص $scanned، وحُدّث $patched';
  }

  @override
  String get relTomorrow => 'غداً';

  @override
  String get relYesterday => 'أمس';

  @override
  String get relJustNow => 'الآن';

  @override
  String relMinutesAgo(num count) {
    return 'منذ $count د';
  }

  @override
  String relHoursAgo(num count) {
    return 'منذ $count س';
  }

  @override
  String relDaysAgo(num count) {
    return 'منذ $count ي';
  }

  @override
  String durationMinutes(num count) {
    return '$count د';
  }

  @override
  String durationHours(num count) {
    return '$count س';
  }

  @override
  String durationHoursMinutes(num hours, num minutes) {
    return '$hours س $minutes د';
  }

  @override
  String minutesShort(num count) {
    return '$count دقيقة';
  }

  @override
  String get stateOn => 'مفعّل';

  @override
  String get stateOff => 'معطّل';

  @override
  String get unlimitedFloors => 'طوابق غير محدودة';

  @override
  String get unlimitedCustomers => 'عملاء غير محدودين';

  @override
  String tablesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count طاولة',
      many: '$count طاولة',
      few: '$count طاولات',
      two: 'طاولتان',
      one: 'طاولة واحدة',
      zero: 'لا طاولات',
    );
    return '$_temp0';
  }

  @override
  String get unsavedChanges => 'تغييرات غير محفوظة';

  @override
  String get thisBusiness => 'هذا النشاط';

  @override
  String restaurantEnabled(String name) {
    return 'تم تفعيل $name';
  }

  @override
  String restaurantSuspended(String name) {
    return 'تم تعليق $name';
  }

  @override
  String adminRestaurantsSummary(String restaurants, num active) {
    return '$restaurants · $active نشط';
  }

  @override
  String adminRestaurantsShownSummary(
    String restaurants,
    num active,
    num shown,
  ) {
    return '$restaurants · $active نشط · $shown معروض';
  }

  @override
  String adminAccessSummary(
    String layout,
    String floors,
    String menu,
    String customers,
  ) {
    return 'التخطيط $layout · $floors · القائمة $menu · $customers';
  }

  @override
  String billsPendingSummary(num open, String amount) {
    return '$open مفتوحة · $amount معلّق';
  }

  @override
  String billTableLabel(String tables) {
    return 'الطاولة $tables';
  }

  @override
  String seatGuestName(String name) {
    return 'إجلاس $name';
  }

  @override
  String tableAlreadyBooked(String tables, String time, String customer) {
    return '$tables محجوزة بالفعل في $time ($customer).';
  }

  @override
  String unlinkFromBusiness(String business) {
    return 'فصل الجهاز عن $business';
  }

  @override
  String restaurantsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مطعم',
      many: '$count مطعماً',
      few: '$count مطاعم',
      two: 'مطعمان',
      one: 'مطعم واحد',
      zero: 'لا مطاعم',
    );
    return '$_temp0';
  }

  @override
  String get languageSection => 'اللغة';

  @override
  String get languageFollowDevice => 'اتباع لغة الجهاز';

  @override
  String get languageSectionHint => 'اختر اللغة المستخدمة في التطبيق.';

  @override
  String get splashTagline => 'الحجوزات · الطابق · الفواتير';

  @override
  String get country => 'الدولة';

  @override
  String get selectCountry => 'اختيار الدولة';

  @override
  String get searchCountries => 'ابحث بالاسم أو الرمز';

  @override
  String get noCountriesFound => 'لا توجد دول مطابقة';

  @override
  String changeCountryCode(String country, String dialCode) {
    return 'تغيير رمز الدولة، الحالي $country $dialCode';
  }

  @override
  String get enterAPhoneNumber => 'أدخل رقم هاتف';

  @override
  String invalidPhoneForCountry(String country) {
    return 'أدخل رقمًا صالحًا لـ$country أو ابدأ بـ + ثم رمز الدولة';
  }

  @override
  String get countryHelper => 'يحدد رمز الدولة الافتراضي لأرقام الهاتف والعملة';

  @override
  String get filterUpcoming => 'القادمة';

  @override
  String get filterFinished => 'المنتهية';

  @override
  String get slotThisBooking => 'هذا الحجز';

  @override
  String get slotFree => 'متاحة في هذا الوقت';

  @override
  String get slotTaken => 'محجوزة في هذا الوقت';

  @override
  String get slotSuggested => 'مقترحة';

  @override
  String get slotBooked => 'محجوزة';

  @override
  String get slotClash => 'يتداخل مع حجز آخر';

  @override
  String get selectBookingHint => 'اختر حجزًا لعرض طاولاته على المخطط';

  @override
  String get backToList => 'العودة إلى القائمة';

  @override
  String get clearSelection => 'إلغاء التحديد';

  @override
  String get accountMenu => 'الحساب';

  @override
  String get filterDeleted => 'المحذوفة';

  @override
  String get deleteReservationTitle => 'حذف الحجز؟';

  @override
  String deleteReservationMessage(String customerName, String partySize) {
    return '$customerName · $partySize. سيتم وضع علامة محذوف على الحجز وتحرير طاولاته في هذا الوقت. يمكنك استعادته لاحقًا.';
  }

  @override
  String get reservationDeleted => 'تم حذف الحجز';

  @override
  String get restoreReservationTitle => 'استعادة الحجز؟';

  @override
  String restoreReservationMessage(String customerName, String partySize) {
    return '$customerName · $partySize. سيعود الحجز نشطًا ويستعيد طاولاته إن كانت لا تزال متاحة.';
  }

  @override
  String get restore => 'استعادة';

  @override
  String get reservationRestored => 'تمت استعادة الحجز';

  @override
  String restoredTablesTaken(String tables) {
    return 'تمت الاستعادة بدون $tables: محجوزة لدى شخص آخر. عيّن طاولات جديدة.';
  }

  @override
  String get cannotDeleteSeatedReservation =>
      'الحجوزات التي تم إجلاسها أو اكتملت جزء من سجل الفواتير ولا يمكن حذفها.';

  @override
  String get reservationIsDeletedRestoreFirst =>
      'هذا الحجز محذوف. استعده قبل التعديل.';

  @override
  String get activityTitle => 'النشاط';

  @override
  String get activitySubtitle => 'من أنشأ هذا الحجز أو عدّله أو حذفه';

  @override
  String get activityEmpty => 'لا يوجد نشاط مسجل بعد';

  @override
  String logCreatedBy(String name) {
    return 'أنشأه $name';
  }

  @override
  String logUpdatedBy(String name) {
    return 'عدّله $name';
  }

  @override
  String logStatusChangedBy(String name) {
    return 'غيّر $name الحالة';
  }

  @override
  String logDeletedBy(String name) {
    return 'حذفه $name';
  }

  @override
  String logRestoredBy(String name) {
    return 'استعاده $name';
  }

  @override
  String get logUnknownUser => 'مستخدم غير معروف';

  @override
  String logChange(String field, String from, String to) {
    return '$field: $from ← $to';
  }

  @override
  String get logEmptyValue => 'لا شيء';

  @override
  String get logFieldGuest => 'الضيف';

  @override
  String get logFieldPhone => 'الهاتف';

  @override
  String get logFieldPartySize => 'عدد الأشخاص';

  @override
  String get logFieldTime => 'الوقت';

  @override
  String get logFieldDuration => 'المدة';

  @override
  String get logFieldTables => 'الطاولات';

  @override
  String get logFieldStatus => 'الحالة';

  @override
  String get logFieldSource => 'المصدر';

  @override
  String get logFieldOccasion => 'المناسبة';

  @override
  String get logFieldNotes => 'ملاحظات';

  @override
  String deletedByOn(String name, String when) {
    return 'حذفه $name · $when';
  }

  @override
  String get deletedBanner => 'هذا الحجز محذوف. لم يعد يحجز أي طاولات.';

  @override
  String get adminDataTitle => 'البيانات والنسخ الاحتياطي';

  @override
  String get dataIntro =>
      'نزّل نسخة احتياطية أو استعدها أو امسح السجلات. حسابات الموظفين وملف المطعم لا يتغيّران أبدًا.';

  @override
  String get dataOverviewTitle => 'السجلات';

  @override
  String get dataOverviewSubtitle => 'ما يخزّنه هذا المطعم حاليًا.';

  @override
  String dataRecordsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count سجل',
      many: '$count سجلًا',
      few: '$count سجلات',
      two: 'سجلان',
      one: 'سجل واحد',
      zero: 'لا توجد سجلات',
    );
    return '$_temp0';
  }

  @override
  String dataTotalRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count سجل إجمالًا',
      many: '$count سجلًا إجمالًا',
      few: '$count سجلات إجمالًا',
      two: 'سجلان إجمالًا',
      one: 'سجل واحد إجمالًا',
      zero: 'لا توجد سجلات إجمالًا',
    );
    return '$_temp0';
  }

  @override
  String get dataEmptyTitle => 'لا توجد سجلات بعد';

  @override
  String get dataEmptyMessage =>
      'لا توجد بيانات لدى هذا المطعم. يمكنك استعادة نسخة احتياطية أدناه.';

  @override
  String get dataScopeReservations => 'الحجوزات';

  @override
  String get dataScopeReservationsHint => 'الحجوزات وسجل نشاطها';

  @override
  String get dataScopeCustomers => 'العملاء';

  @override
  String get dataScopeCustomersHint => 'سجلات الضيوف';

  @override
  String get dataScopeFloorPlan => 'مخطط الصالة';

  @override
  String get dataScopeFloorPlanHint => 'الطوابق والطاولات والجدران';

  @override
  String get dataScopeMenu => 'القائمة';

  @override
  String get dataScopeMenuHint => 'الفئات والأصناف';

  @override
  String get dataScopeBills => 'الفواتير';

  @override
  String get dataScopeBillsHint => 'الفواتير وعدّاد أرقام الفواتير';

  @override
  String get dataScopeStatistics => 'الإحصائيات';

  @override
  String get dataScopeStatisticsHint => 'أرقام لوحة المعلومات اليومية';

  @override
  String dataClearScopeAction(String scope) {
    return 'مسح $scope';
  }

  @override
  String dataClearScopeTitle(String scope) {
    return 'مسح $scope؟';
  }

  @override
  String dataClearScopeMessage(String count, String restaurant) {
    return 'سيؤدي هذا إلى حذف $count من $restaurant نهائيًا ولا يمكن التراجع عنه. نزّل نسخة احتياطية أولًا إن كنت قد تحتاجها.';
  }

  @override
  String get dataDeletePermanently => 'حذف نهائي';

  @override
  String dataCleared(String scope) {
    return 'تم مسح $scope.';
  }

  @override
  String get dataClearedAll => 'تم مسح جميع البيانات.';

  @override
  String get dataClearAllTitle => 'مسح جميع البيانات؟';

  @override
  String dataClearAllMessage(String restaurant) {
    return 'سيؤدي هذا إلى حذف كل الحجوزات والعملاء والطوابق وأصناف القائمة والفواتير والإحصائيات الخاصة بـ $restaurant نهائيًا. تبقى حسابات الموظفين وملف المطعم. لا يمكن التراجع عن ذلك.';
  }

  @override
  String get dataClearAllButton => 'مسح كل شيء';

  @override
  String get dataDangerTitle => 'منطقة الخطر';

  @override
  String get dataDangerSubtitle => 'يحذف جميع سجلات هذا المطعم نهائيًا.';

  @override
  String dataTypeNameToConfirm(String name) {
    return 'اكتب $name للتأكيد';
  }

  @override
  String get dataAdminPin => 'رمز PIN للمسؤول';

  @override
  String get dataAdminPinHelp => 'أدخل رمز PIN الخاص بالمسؤول الأعلى للتأكيد.';

  @override
  String get dataBackupTitle => 'نسخة احتياطية';

  @override
  String get dataBackupSubtitle => 'احفظ نسخة من بيانات هذا المطعم في ملف.';

  @override
  String get dataBackupIncludes =>
      'تشمل الحجوزات مع سجلها والعملاء ومخطط الصالة والقائمة والفواتير والإحصائيات. لا تشمل حسابات الموظفين ولا رموز PIN.';

  @override
  String get dataBackupDownload => 'تنزيل النسخة الاحتياطية';

  @override
  String get dataBackupSaved => 'تم حفظ النسخة الاحتياطية.';

  @override
  String get dataRestoreTitle => 'استعادة';

  @override
  String get dataRestoreSubtitle => 'حمّل السجلات من ملف نسخة احتياطية.';

  @override
  String get dataRestoreExplain =>
      'اختر ملف نسخة احتياطية أنشأه TableNext. سترى محتواه قبل تغيير أي شيء.';

  @override
  String get dataRestoreChoose => 'اختيار ملف النسخة الاحتياطية';

  @override
  String get dataRestorePreviewTitle => 'استعادة هذه النسخة الاحتياطية؟';

  @override
  String dataRestorePreviewMessage(String restaurant) {
    return 'راجع النسخة الاحتياطية أدناه. ستُكتب في $restaurant.';
  }

  @override
  String dataRestoreFrom(String name, String date) {
    return 'من $name، حُفظت في $date';
  }

  @override
  String dataRestoreDifferentRestaurant(String source, String target) {
    return 'أُخذت هذه النسخة الاحتياطية من $source وليس من $target. ستُكتب سجلاتها في $target.';
  }

  @override
  String get dataRestoreModeReplace => 'استبدال';

  @override
  String get dataRestoreModeMerge => 'إضافة إلى الحالي';

  @override
  String get dataRestoreModeReplaceHint =>
      'يصبح المطعم مطابقًا للنسخة الاحتياطية تمامًا. تُحذف السجلات غير الموجودة فيها.';

  @override
  String get dataRestoreModeMergeHint =>
      'تُستبدل السجلات ذات المعرّف نفسه. يبقى كل ما عداها.';

  @override
  String get dataRestoreButton => 'استعادة';

  @override
  String dataRestored(int written) {
    String _temp0 = intl.Intl.pluralLogic(
      written,
      locale: localeName,
      other: 'تمت استعادة $written سجل.',
      many: 'تمت استعادة $written سجلًا.',
      few: 'تمت استعادة $written سجلات.',
      two: 'تمت استعادة سجلين.',
      one: 'تمت استعادة سجل واحد.',
    );
    return '$_temp0';
  }

  @override
  String dataRestoredAndRemoved(int written, int removed) {
    String _temp0 = intl.Intl.pluralLogic(
      written,
      locale: localeName,
      other: 'تمت استعادة $written سجل',
      many: 'تمت استعادة $written سجلًا',
      few: 'تمت استعادة $written سجلات',
      two: 'تمت استعادة سجلين',
      one: 'تمت استعادة سجل واحد',
    );
    return '$_temp0، وحُذف $removed.';
  }

  @override
  String get dataTaskChecking => 'جارٍ التحقق من الاتصال…';

  @override
  String get dataTaskReading => 'جارٍ قراءة السجلات…';

  @override
  String get dataTaskWriting => 'جارٍ كتابة السجلات…';

  @override
  String get dataTaskDeleting => 'جارٍ حذف السجلات…';

  @override
  String get dataProgressKeepOpen =>
      'أبقِ هذه الشاشة مفتوحة حتى ينتهي الإجراء.';

  @override
  String get dataBackupNotABackup =>
      'هذا الملف ليس نسخة احتياطية من TableNext.';

  @override
  String get dataBackupNewerVersion =>
      'أُنشئت هذه النسخة الاحتياطية بإصدار أحدث من التطبيق. حدّث التطبيق وحاول مرة أخرى.';

  @override
  String get dataBackupCorrupted =>
      'ملف النسخة الاحتياطية تالف أو جرى تعديله، لذلك لا يمكن استعادته.';

  @override
  String get dataBackupInvalid =>
      'تحتوي هذه النسخة الاحتياطية على بيانات لا يمكن استعادتها.';

  @override
  String get dataBackupTooLarge => 'ملف النسخة الاحتياطية كبير جدًا.';

  @override
  String get restaurantSettingsTitle => 'إعدادات المطعم';

  @override
  String get settingsRestaurantActive => 'المطعم نشط';

  @override
  String get settingsActiveHint =>
      'يمكن للموظفين فتح أجهزتهم واستخدام التطبيق.';

  @override
  String get settingsSuspendedHint =>
      'معلّق. لا يستطيع الموظفون فتح أجهزتهم. لا تُحذف أي بيانات.';

  @override
  String get settingsResetPinHint =>
      'امنح المالك المحظور من الدخول رمز PIN جديدًا.';

  @override
  String get settingsDataHint =>
      'انسخ سجلات هذا المطعم احتياطيًا أو استعدها أو امسحها.';

  @override
  String get settingsOn => 'مفعّل';

  @override
  String get settingsOff => 'متوقف';
}
