// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get more => 'Mehr';

  @override
  String get lock => 'Sperren';

  @override
  String get superAdmin => 'Super-Admin';

  @override
  String superAdminViewing(Object businessName) {
    return 'Super-Admin · Ansicht: $businessName';
  }

  @override
  String get allRestaurants => 'Alle Restaurants';

  @override
  String get lockScreen => 'Sperrbildschirm';

  @override
  String get dashboard => 'Übersicht';

  @override
  String get floor => 'Etage';

  @override
  String get reservations => 'Reservierungen';

  @override
  String get billing => 'Abrechnung';

  @override
  String get customers => 'Kunden';

  @override
  String get menu => 'Speisekarte';

  @override
  String get settings => 'Einstellungen';

  @override
  String get youAppearToBeOfflineChanges =>
      'Du scheinst offline zu sein. Änderungen werden synchronisiert, sobald die Verbindung wieder besteht.';

  @override
  String get theRequestedRecordWasNotFound =>
      'Der angeforderte Datensatz wurde nicht gefunden.';

  @override
  String get youDoNotHavePermissionTo =>
      'Du hast keine Berechtigung für diese Aktion.';

  @override
  String get invalidCredentials => 'Ungültige Zugangsdaten.';

  @override
  String get somethingWentWrongPleaseTryAgain =>
      'Etwas ist schiefgelaufen. Bitte versuche es erneut.';

  @override
  String get thisRecordAlreadyExists => 'Dieser Datensatz existiert bereits.';

  @override
  String get theDatabaseRejectedTheRequestFailed =>
      'Die Datenbank hat die Anfrage abgelehnt (Vorbedingung nicht erfüllt).';

  @override
  String aDatabaseErrorOccurred(Object code) {
    return 'Ein Datenbankfehler ist aufgetreten ($code).';
  }

  @override
  String get unknownError => 'Unbekannter Fehler';

  @override
  String pinMustBeDigits(Object pinLength) {
    return 'Die PIN muss $pinLength Ziffern haben';
  }

  @override
  String get pinCannotBeTheSameDigit =>
      'Die PIN darf nicht aus derselben Ziffer bestehen';

  @override
  String get pinCannotBeASimpleSequence =>
      'Die PIN darf keine einfache Zahlenfolge sein';

  @override
  String get clear => 'Löschen';

  @override
  String get close => 'Schließen';

  @override
  String get confirm => 'Bestätigen';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get save => 'Speichern';

  @override
  String get offlineModeChangesAreSavedOn =>
      'Offline-Modus – Änderungen werden auf diesem Gerät gespeichert und automatisch synchronisiert.';

  @override
  String get youAreOffline => 'Du bist offline';

  @override
  String get somethingWentWrong => 'Etwas ist schiefgelaufen';

  @override
  String get tryAgain => 'Erneut versuchen';

  @override
  String get noOwnerAccountWasFoundFor =>
      'Für dieses Restaurant wurde kein Inhaberkonto gefunden.';

  @override
  String suspend(Object businessName) {
    return '$businessName sperren?';
  }

  @override
  String get staffAtThisRestaurantWillNot =>
      'Mitarbeitende dieses Restaurants können ihr Gerät erst wieder entsperren, wenn es wieder aktiviert wird. Es werden keine Daten gelöscht.';

  @override
  String get suspend2 => 'Sperren';

  @override
  String accessUpdatedFor(Object businessName) {
    return 'Zugriff für $businessName aktualisiert';
  }

  @override
  String get ownerPinUpdated => 'Inhaber-PIN aktualisiert';

  @override
  String get changeMyPin => 'Meine PIN ändern';

  @override
  String get thisIsThePinYouUse =>
      'Mit dieser PIN entsperrst du dieses Super-Admin-Gerät.';

  @override
  String get updatePin => 'PIN aktualisieren';

  @override
  String get superAdminPinUpdated => 'Super-Admin-PIN aktualisiert';

  @override
  String get signOutOfThePlatform => 'Von der Plattform abmelden?';

  @override
  String get thisDeviceWillBeUnlinkedFrom =>
      'Dieses Gerät wird von deinem Super-Admin-Konto getrennt. Du kannst dich jederzeit mit Benutzername und PIN erneut anmelden.';

  @override
  String get signOut => 'Abmelden';

  @override
  String get restaurants => 'Restaurants';

  @override
  String get platformAdministration => 'Plattformverwaltung';

  @override
  String signedInAsSuperAdmin(Object userName) {
    return 'Angemeldet als $userName · Super-Admin';
  }

  @override
  String get newRestaurant => 'Neues Restaurant';

  @override
  String get searchByNamePhoneOrAddress =>
      'Nach Name, Telefon oder Adresse suchen';

  @override
  String noRestaurantMatches(Object query) {
    return 'Kein Restaurant passt zu „$query“.';
  }

  @override
  String get active => 'Aktiv';

  @override
  String get suspended => 'Gesperrt';

  @override
  String get openDashboard => 'Übersicht öffnen';

  @override
  String get accessLimits => 'Zugriff & Limits';

  @override
  String get resetOwnerPin => 'Inhaber-PIN zurücksetzen';

  @override
  String get noRestaurantsYet => 'Noch keine Restaurants';

  @override
  String get createTheFirstRestaurantAndIts =>
      'Lege das erste Restaurant und sein Inhaberkonto an.';

  @override
  String get couldNotLoadRestaurants =>
      'Restaurants konnten nicht geladen werden';

  @override
  String get retry => 'Erneut versuchen';

  @override
  String aNewPinForTheOwner(Object restaurantName) {
    return 'Eine neue PIN für den Inhaber von $restaurantName. Damit kann er sein Gerät sofort entsperren.';
  }

  @override
  String get resetPin => 'PIN zurücksetzen';

  @override
  String get newPin => 'Neue PIN';

  @override
  String get confirmPin => 'PIN bestätigen';

  @override
  String get pinsDoNotMatch => 'Die PINs stimmen nicht überein';

  @override
  String theseLimitsApplyToTheRestaurant(Object businessName) {
    return '$businessName · Diese Limits gelten für den Inhaber und das Personal des Restaurants. Super-Admins sind nie eingeschränkt.';
  }

  @override
  String get floorPlan => 'Raumplan';

  @override
  String get allowFloorPlanEditing => 'Bearbeiten des Raumplans erlauben';

  @override
  String get turnOffToMakeTheLayout =>
      'Ausschalten, um das Layout für dieses Restaurant schreibgeschützt zu machen.';

  @override
  String get maximumFloors => 'Maximale Etagen';

  @override
  String get eG2 => 'z. B. 2';

  @override
  String get includesAddingAndAccessingFloors =>
      'Gilt für das Hinzufügen von und den Zugriff auf Etagen.';

  @override
  String get allowMenuEditing => 'Bearbeiten der Speisekarte erlauben';

  @override
  String get turnOffToMakeCategoriesAnd =>
      'Ausschalten, um Kategorien und Artikel schreibgeschützt zu machen.';

  @override
  String get maxCategories => 'Max. Kategorien';

  @override
  String get eG10 => 'z. B. 10';

  @override
  String get maxItems => 'Max. Artikel';

  @override
  String get eG120 => 'z. B. 120';

  @override
  String get maximumCustomers => 'Maximale Kundenzahl';

  @override
  String get eG500 => 'z. B. 500';

  @override
  String get blocksManuallyAddingCustomersOnceThe =>
      'Verhindert das manuelle Hinzufügen von Kunden, sobald das Limit erreicht ist.';

  @override
  String get showRebuildCustomerSearchIndex =>
      '„Kunden-Suchindex neu aufbauen“ anzeigen';

  @override
  String get ifOffOnlyASuperAdmin =>
      'Wenn aus, kann nur ein Super-Admin den Suchindex neu aufbauen. Diagnose und Protokolle sind immer nur für Super-Admins zugänglich.';

  @override
  String get leaveEmptyForUnlimited => 'Leer lassen für unbegrenzt';

  @override
  String get incorrectUsernameOrPin => 'Benutzername oder PIN ist falsch.';

  @override
  String get incorrectPin => 'Falsche PIN.';

  @override
  String get usernameMustBeAtLeast3 =>
      'Der Benutzername muss mindestens 3 Zeichen lang sein.';

  @override
  String get thisUsernameIsAlreadyTaken =>
      'Dieser Benutzername ist bereits vergeben.';

  @override
  String get thisPinIsAlreadyUsedBy =>
      'Diese PIN wird bereits von einer anderen Person im Team verwendet. Wähle eine andere PIN.';

  @override
  String get owner => 'Inhaber';

  @override
  String get manager => 'Manager';

  @override
  String get host => 'Empfang';

  @override
  String get cashier => 'Kasse';

  @override
  String get waiter => 'Service';

  @override
  String get superAdmin2 => 'Super-Admin';

  @override
  String get platformOwnerAllRestaurantsAndAll =>
      'Plattformbetreiber: alle Restaurants und alle Einstellungen';

  @override
  String get fullAccessExceptPlatformDiagnostics =>
      'Voller Zugriff außer Plattform-Diagnose';

  @override
  String get everythingExceptDiagnostics => 'Alles außer Diagnose';

  @override
  String get reservationsCustomersAndOpeningTables =>
      'Reservierungen, Kunden und Tische öffnen';

  @override
  String get billingPaymentsReservationsAndReports =>
      'Abrechnung, Zahlungen, Reservierungen und Berichte';

  @override
  String get takingOrdersAndReservations =>
      'Bestellungen und Reservierungen aufnehmen';

  @override
  String get thisBusinessAccountIsInactivePlease =>
      'Dieses Geschäftskonto ist inaktiv. Bitte kontaktiere den Support.';

  @override
  String get deviceIsNotActivated => 'Das Gerät ist nicht aktiviert.';

  @override
  String get invalidProvisioningCode => 'Ungültiger Bereitstellungscode.';

  @override
  String get provisioningIsDisabled => 'Die Bereitstellung ist deaktiviert.';

  @override
  String tooManyAttemptsTryAgainIn(Object value) {
    return 'Zu viele Versuche. Versuche es in $value s erneut.';
  }

  @override
  String get activateThisDevice => 'Dieses Gerät aktivieren';

  @override
  String get signInWithYourUsernameAnd =>
      'Melde dich mit Benutzername und PIN an. Mitarbeitende verknüpfen dieses Gerät mit ihrem Restaurant; Super-Admins erhalten die Plattform-Übersicht.';

  @override
  String get username => 'Benutzername';

  @override
  String get enterYourUsername => 'Benutzername eingeben';

  @override
  String get pin => 'PIN';

  @override
  String get activateDevice => 'Gerät aktivieren';

  @override
  String createdTheOwnerCanActivateTheir(Object businessName) {
    return '$businessName wurde angelegt. Der Inhaber kann sein Gerät jetzt aktivieren.';
  }

  @override
  String get requiredLabel => 'Pflichtfeld';

  @override
  String get addANewRestaurant => 'Neues Restaurant\nhinzufügen.';

  @override
  String get openYourRestaurant => 'Eröffne dein\nRestaurant.';

  @override
  String get createTheRestaurantWorkspaceAndIts =>
      'Lege den Restaurantbereich und sein Inhaberkonto an. Der Inhaber meldet sich auf seinem eigenen Gerät mit dem von dir festgelegten Benutzernamen und der PIN an.';

  @override
  String get createTheBusinessWorkspaceAndThe =>
      'Lege den Geschäftsbereich und das Inhaberkonto an. Mitarbeitende, Tische und Speisekarte kannst du danach hinzufügen.';

  @override
  String get authorisation => 'Autorisierung';

  @override
  String get provisioningCode => 'Bereitstellungscode';

  @override
  String get restaurant => 'Restaurant';

  @override
  String get restaurantName => 'Name des Restaurants';

  @override
  String get phone => 'Telefon';

  @override
  String get address => 'Adresse';

  @override
  String get currencyCode => 'Währungscode';

  @override
  String get symbol => 'Symbol';

  @override
  String get vatTax => 'MwSt. / Steuer %';

  @override
  String get serviceCharge => 'Servicegebühr %';

  @override
  String get ownerAccount => 'Inhaberkonto';

  @override
  String get fullName => 'Vollständiger Name';

  @override
  String get usedOncePerDeviceToActivate =>
      'Wird einmal pro Gerät zur Aktivierung benötigt';

  @override
  String get atLeast3Characters => 'Mindestens 3 Zeichen';

  @override
  String get createRestaurant => 'Restaurant anlegen';

  @override
  String superAdminEnterYourDigitPin(Object pinLength) {
    return 'Super-Admin · Gib deine $pinLength-stellige PIN ein';
  }

  @override
  String enterYourDigitPin(Object pinLength) {
    return 'Gib deine $pinLength-stellige PIN ein';
  }

  @override
  String get staffPins => 'Personal & PINs';

  @override
  String get addStaff => 'Mitarbeiter hinzufügen';

  @override
  String get restricted => 'Eingeschränkt';

  @override
  String get onlyOwnersAndManagersCanManage =>
      'Nur Inhaber und Manager können das Personal verwalten.';

  @override
  String get noStaffYet => 'Noch kein Personal';

  @override
  String get addYourTeamSoEveryoneCan =>
      'Füge dein Team hinzu, damit sich alle mit ihrer eigenen PIN anmelden können.';

  @override
  String get you => 'Du';

  @override
  String get disabled => 'Deaktiviert';

  @override
  String lastIn(Object value) {
    return 'Zuletzt $value';
  }

  @override
  String disable(Object firstName) {
    return '$firstName deaktivieren?';
  }

  @override
  String get theyWillNoLongerBeAble =>
      'Die Person kann die App dann nicht mehr mit ihrer PIN entsperren.';

  @override
  String get disable2 => 'Deaktivieren';

  @override
  String get runYourFloorWithConfidence =>
      'Führe deinen Service\nmit Zuversicht.';

  @override
  String get reservationsLiveTableStatusCustomersAnd =>
      'Reservierungen, Live-Tischstatus, Kunden und Abrechnung – auf allen Geräten synchron.';

  @override
  String get floorPlans => 'Raumpläne';

  @override
  String get realtimeSync => 'Echtzeit-Sync';

  @override
  String get onlyAnOwnerCanAssignThe =>
      'Nur ein Inhaber kann die Rolle „Inhaber“ vergeben.';

  @override
  String get staffMemberUpdated => 'Mitarbeiter aktualisiert';

  @override
  String get staffMemberAdded => 'Mitarbeiter hinzugefügt';

  @override
  String get editStaffMember => 'Mitarbeiter bearbeiten';

  @override
  String get addStaffMember => 'Mitarbeiter hinzufügen';

  @override
  String get eachStaffMemberUnlocksTheApp =>
      'Jeder Mitarbeiter entsperrt die App mit seiner eigenen PIN';

  @override
  String get uniqueAcrossAllRestaurantsUsedTo =>
      'Einmalig über alle Restaurants hinweg; dient zur Geräteaktivierung';

  @override
  String get phoneOptional => 'Telefon (optional)';

  @override
  String get role => 'Rolle';

  @override
  String get newPinLeaveEmptyToKeep =>
      'Neue PIN (leer lassen, um die alte zu behalten)';

  @override
  String get thisBillIsAlreadyClosed =>
      'Diese Rechnung ist bereits abgeschlossen.';

  @override
  String get addAtLeastOneItem => 'Füge mindestens einen Artikel hinzu.';

  @override
  String get paymentsDoNotCoverTheBill =>
      'Die Zahlungen decken den Rechnungsbetrag nicht.';

  @override
  String get onlyOpenBillsCanBeVoided =>
      'Nur offene Rechnungen können storniert werden.';

  @override
  String get open => 'Offen';

  @override
  String get paid => 'Bezahlt';

  @override
  String get voidLabel => 'Storniert';

  @override
  String get dineIn => 'Im Restaurant';

  @override
  String get takeaway => 'Zum Mitnehmen';

  @override
  String get delivery => 'Lieferung';

  @override
  String get cash => 'Bar';

  @override
  String get card => 'Karte';

  @override
  String get mobileBanking => 'Mobile Banking';

  @override
  String get other => 'Sonstige';

  @override
  String get sessionExpiredUnlockAgain =>
      'Sitzung abgelaufen. Bitte erneut entsperren.';

  @override
  String get selectAtLeastOneTableFor =>
      'Wähle mindestens einen Tisch für „Im Restaurant“.';

  @override
  String get addItemsBeforeTakingPayment =>
      'Füge vor der Zahlung Artikel hinzu.';

  @override
  String paymentComplete(Object value) {
    return 'Zahlung abgeschlossen · $value';
  }

  @override
  String get printReceipt => 'Beleg drucken?';

  @override
  String billHasBeenSettled(Object billNumber) {
    return 'Rechnung #$billNumber wurde beglichen.';
  }

  @override
  String get print => 'Drucken';

  @override
  String get notNow => 'Jetzt nicht';

  @override
  String get discountCannotExceed100 =>
      'Der Rabatt darf 100 % nicht überschreiten';

  @override
  String noteFor(Object itemName) {
    return 'Notiz für $itemName';
  }

  @override
  String get eGNoOnionExtraSpicy => 'z. B. ohne Zwiebeln, extra scharf';

  @override
  String voidBill(Object billNumber) {
    return 'Rechnung #$billNumber stornieren?';
  }

  @override
  String get reason => 'Grund';

  @override
  String get voidBill2 => 'Rechnung stornieren';

  @override
  String get pleaseGiveAReason => 'Bitte gib einen Grund an';

  @override
  String get billVoided => 'Rechnung storniert';

  @override
  String get billNotFound => 'Rechnung nicht gefunden';

  @override
  String bill(Object billNumber) {
    return 'Rechnung #$billNumber';
  }

  @override
  String get sharePdf => 'PDF teilen';

  @override
  String ticket(Object itemCount) {
    return 'Bestellung ($itemCount)';
  }

  @override
  String get discount => 'Rabatt';

  @override
  String get percent => 'Prozent %';

  @override
  String amount(Object currencySymbol) {
    return 'Betrag $currencySymbol';
  }

  @override
  String get percentage => 'Prozentsatz';

  @override
  String get amount2 => 'Betrag';

  @override
  String get remove => 'Entfernen';

  @override
  String get apply => 'Anwenden';

  @override
  String get searchMenuOrTypeCode =>
      'Speisekarte durchsuchen oder Code eingeben …';

  @override
  String get all => 'Alle';

  @override
  String get noMenuItems => 'Keine Artikel auf der Speisekarte';

  @override
  String get addItemsInTheMenuSection =>
      'Füge Artikel im Bereich „Speisekarte“ hinzu.';

  @override
  String get soldOut => 'Ausverkauft';

  @override
  String opened(Object value) {
    return 'Geöffnet $value';
  }

  @override
  String get saving => 'Wird gespeichert …';

  @override
  String get guests => 'Gäste';

  @override
  String get noItemsYet => 'Noch keine Artikel';

  @override
  String get tapMenuItemsToAddThem =>
      'Tippe auf Artikel der Speisekarte, um sie zu dieser Rechnung hinzuzufügen.';

  @override
  String get subtotal => 'Zwischensumme';

  @override
  String discount2(Object value) {
    return 'Rabatt ($value %)';
  }

  @override
  String get add => 'Hinzufügen';

  @override
  String serviceCharge2(Object value) {
    return 'Servicegebühr ($value %)';
  }

  @override
  String vat(Object value) {
    return 'MwSt. ($value %)';
  }

  @override
  String get total => 'Gesamt';

  @override
  String paid2(Object methodLabel) {
    return 'Bezahlt · $methodLabel';
  }

  @override
  String voidReason(Object voidReason) {
    return 'Stornogrund: $voidReason';
  }

  @override
  String get noPermissionToSettle => 'Keine Berechtigung zum Abrechnen';

  @override
  String pay(Object value) {
    return '$value bezahlen';
  }

  @override
  String get printReceipt2 => 'Beleg drucken';

  @override
  String get newBill => 'Neue Rechnung';

  @override
  String get history => 'Verlauf';

  @override
  String get noOpenBills => 'Keine offenen Rechnungen';

  @override
  String get startABillFromATable =>
      'Starte eine Rechnung über einen Tisch im Raumplan, eine Reservierung mit Platzierung oder direkt hier.';

  @override
  String itemsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Artikel',
      one: '1 Artikel',
    );
    return '$_temp0';
  }

  @override
  String guestsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Gäste',
      one: '1 Gast',
    );
    return '$_temp0';
  }

  @override
  String msg2(String itemCount, String guests) {
    return '$itemCount · $guests';
  }

  @override
  String get noClosedBills => 'Keine abgeschlossenen Rechnungen';

  @override
  String get settledAndVoidedBillsForThis =>
      'Beglichene und stornierte Rechnungen dieses Tages erscheinen hier.';

  @override
  String get revenue => 'Umsatz';

  @override
  String get billsPaid => 'Bezahlte Rechnungen';

  @override
  String get avgBill => 'Ø Rechnung';

  @override
  String get startBill => 'Rechnung starten';

  @override
  String get tables => 'Tische';

  @override
  String get noTablesConfiguredYetUseThe =>
      'Noch keine Tische eingerichtet – nutze den Raumplan-Editor.';

  @override
  String get hasAnOpenBill => 'Hat eine offene Rechnung';

  @override
  String get customerPhoneOptional => 'Telefon des Kunden (optional)';

  @override
  String visitsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Besuche',
      one: '1 Besuch',
    );
    return '$_temp0';
  }

  @override
  String msg3(Object customerName, String visitCount) {
    return '$customerName · $visitCount';
  }

  @override
  String get paymentsDoNotCoverTheTotal =>
      'Die Zahlungen decken den Gesamtbetrag noch nicht.';

  @override
  String get takePayment => 'Zahlung entgegennehmen';

  @override
  String bill2(Object billNumber, Object title) {
    return 'Rechnung #$billNumber · $title';
  }

  @override
  String complete(Object value) {
    return 'Abschließen · $value';
  }

  @override
  String remaining(Object value) {
    return 'Offen $value';
  }

  @override
  String get amountDue => 'Fälliger Betrag';

  @override
  String get change => 'Rückgeld';

  @override
  String get quickCash => 'Schnellbetrag';

  @override
  String get exact => 'Passend';

  @override
  String get splitPayment => 'Zahlung aufteilen';

  @override
  String get referenceTrxid => 'Referenz / Transaktions-ID';

  @override
  String get businessNotFound => 'Geschäft nicht gefunden.';

  @override
  String get unlimited => 'Unbegrenzt';

  @override
  String get restaurantProfileSaved => 'Restaurantprofil gespeichert';

  @override
  String get restaurantProfile => 'Restaurantprofil';

  @override
  String get onlyOwnersAndManagersCanEdit =>
      'Nur Inhaber und Manager können das Restaurantprofil bearbeiten.';

  @override
  String get shownOnReceiptsAndTheLock =>
      'Wird auf Belegen und dem Sperrbildschirm angezeigt';

  @override
  String get name => 'Name';

  @override
  String get email => 'E-Mail';

  @override
  String get currencyVatAndServiceCharge => 'Währung, MwSt. und Servicegebühr';

  @override
  String get receiptFooter => 'Belegfußzeile';

  @override
  String get defaultsForNewBookings => 'Standardwerte für neue Buchungen';

  @override
  String get defaultDuration => 'Standarddauer';

  @override
  String openingHours0000(Object value, Object value2) {
    return 'Öffnungszeiten: $value:00 – $value2:00';
  }

  @override
  String get customerNameIsRequired => 'Der Kundenname ist erforderlich.';

  @override
  String get enterAValidPhoneNumber => 'Gib eine gültige Telefonnummer ein.';

  @override
  String aCustomerWithThisPhoneAlready(Object existingName) {
    return 'Ein Kunde mit dieser Telefonnummer existiert bereits ($existingName).';
  }

  @override
  String phoneAlreadyBelongsTo(Object existingName) {
    return 'Die Telefonnummer gehört bereits $existingName.';
  }

  @override
  String get customer => 'Kunde';

  @override
  String customersCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Kunden',
      one: '1 Kunde',
    );
    return '$_temp0';
  }

  @override
  String thisRestaurantCanHaveAtMost(String maxCustomers) {
    return 'Dieses Restaurant darf höchstens $maxCustomers haben. Bitte den Plattform-Admin, das Limit zu erhöhen.';
  }

  @override
  String get addCustomer => 'Kunde hinzufügen';

  @override
  String get selectACustomer => 'Kunde auswählen';

  @override
  String get seeContactDetailsVisitStatsAnd =>
      'Kontaktdaten, Besuchsstatistiken und frühere Reservierungen ansehen.';

  @override
  String get recentlyActiveFirst => 'Zuletzt aktive zuerst';

  @override
  String recentlyActiveFirstMax(Object maxCustomers) {
    return 'Zuletzt aktive zuerst · max. $maxCustomers';
  }

  @override
  String get searchPhoneOrName => 'Telefon oder Name suchen …';

  @override
  String get noCustomersYet => 'Noch keine Kunden';

  @override
  String noMatchFor(Object query) {
    return 'Keine Treffer für „$query“';
  }

  @override
  String get customersAreCreatedAutomaticallyWithReservations =>
      'Kunden werden automatisch bei Reservierungen angelegt – oder füge jetzt einen hinzu.';

  @override
  String get searchMatchesTheStartOfA =>
      'Die Suche findet den Anfang einer Telefonnummer oder eines Namens.';

  @override
  String msg4(Object value, String visitCount) {
    return '$value · $visitCount';
  }

  @override
  String get customerNotFound => 'Kunde nicht gefunden';

  @override
  String get thisCustomerMayHaveBeenDeleted =>
      'Dieser Kunde wurde möglicherweise gelöscht.';

  @override
  String delete(Object customerName) {
    return '$customerName löschen?';
  }

  @override
  String get theCustomerProfileIsRemovedPast =>
      'Das Kundenprofil wird entfernt. Frühere Reservierungen und Rechnungen bleiben erhalten.';

  @override
  String get delete2 => 'Löschen';

  @override
  String get customerDeleted => 'Kunde gelöscht';

  @override
  String get vip => 'VIP';

  @override
  String get newReservation => 'Neue Reservierung';

  @override
  String get call => 'Anrufen';

  @override
  String get edit => 'Bearbeiten';

  @override
  String get deleteCustomer => 'Kunde löschen';

  @override
  String reservationsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Reservierungen',
      one: '1 Reservierung',
    );
    return '$_temp0';
  }

  @override
  String frequentNoShowOfConsiderConfirming(
    Object noShowCount,
    String reservationCount,
  ) {
    return 'Häufig nicht erschienen: $noShowCount von $reservationCount. Bitte telefonisch bestätigen.';
  }

  @override
  String get visits => 'Besuche';

  @override
  String get totalSpent => 'Gesamtausgaben';

  @override
  String get avgSpend => 'Ø Ausgaben';

  @override
  String get noShows => 'Nicht erschienen';

  @override
  String get lastVisit => 'Letzter Besuch';

  @override
  String get preferences => 'Vorlieben';

  @override
  String birthday(Object value) {
    return 'Geburtstag · $value';
  }

  @override
  String get reservationHistory => 'Reservierungsverlauf';

  @override
  String get refresh => 'Aktualisieren';

  @override
  String get noReservationsYet => 'Noch keine Reservierungen.';

  @override
  String get bills => 'Rechnungen';

  @override
  String get noBillsYet => 'Noch keine Rechnungen.';

  @override
  String get family => 'Familie';

  @override
  String get vegetarian => 'Vegetarisch';

  @override
  String get customerUpdated => 'Kunde aktualisiert';

  @override
  String get customerAdded => 'Kunde hinzugefügt';

  @override
  String get editCustomer => 'Kunde bearbeiten';

  @override
  String get newCustomer => 'Neuer Kunde';

  @override
  String get phoneNumberIsRequiredAndMust =>
      'Die Telefonnummer ist erforderlich und muss eindeutig sein';

  @override
  String get saveCustomer => 'Kunde speichern';

  @override
  String get phone2 => 'Telefon *';

  @override
  String get enterAValidPhoneNumber2 => 'Gib eine gültige Telefonnummer ein';

  @override
  String get fullName2 => 'Vollständiger Name *';

  @override
  String get invalidEmail => 'Ungültige E-Mail-Adresse';

  @override
  String get birthday2 => 'Geburtstag';

  @override
  String get addBirthday => 'Geburtstag hinzufügen';

  @override
  String get vipGuest => 'VIP-Gast';

  @override
  String get tags => 'Tags';

  @override
  String get custom => 'Eigene';

  @override
  String get addTag => 'Tag hinzufügen';

  @override
  String get notesAllergiesPreferences => 'Notizen (Allergien, Vorlieben …)';

  @override
  String get goodMorning => 'Guten Morgen';

  @override
  String get goodAfternoon => 'Guten Tag';

  @override
  String get goodEvening => 'Guten Abend';

  @override
  String get todaySRevenue => 'Heutiger Umsatz';

  @override
  String billsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Rechnungen',
      one: '1 Rechnung',
    );
    return '$_temp0';
  }

  @override
  String avg(String bills, Object value) {
    return '$bills · Ø $value';
  }

  @override
  String get reservationsToday => 'Reservierungen heute';

  @override
  String coversCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Gedecke',
      one: '1 Gedeck',
    );
    return '$_temp0';
  }

  @override
  String expected(String covers) {
    return '$covers erwartet';
  }

  @override
  String get tablesOccupied => 'Belegte Tische';

  @override
  String get setUpYourFloorPlan => 'Richte deinen Raumplan ein';

  @override
  String freeNow(Object value) {
    return '$value jetzt frei';
  }

  @override
  String get openBills => 'Offene Rechnungen';

  @override
  String get liveFloor => 'Live-Raumplan';

  @override
  String get revenueLast7Days => 'Umsatz · letzte 7 Tage';

  @override
  String get upNext => 'Als Nächstes';

  @override
  String get viewAll => 'Alle anzeigen';

  @override
  String get noMoreArrivalsToday => 'Heute keine weiteren Ankünfte.';

  @override
  String msg5(String partySize, Object tablesLabel) {
    return '$partySize · $tablesLabel';
  }

  @override
  String get lateLabel => 'Verspätet';

  @override
  String get todayAtAGlance => 'Heute auf einen Blick';

  @override
  String get guestsServed => 'Bediente Gäste';

  @override
  String get discountsGiven => 'Gewährte Rabatte';

  @override
  String get vatCollected => 'Eingenommene MwSt.';

  @override
  String get cancellationsNoShows => 'Stornierungen / Nichterscheinen';

  @override
  String get voidedBills => 'Stornierte Rechnungen';

  @override
  String get round => 'Rund';

  @override
  String get rectangle => 'Rechteckig';

  @override
  String get square => 'Quadratisch';

  @override
  String get kitchen => 'Küche';

  @override
  String get barCounter => 'Theke';

  @override
  String get register => 'Kasse';

  @override
  String get hostStand => 'Empfangspult';

  @override
  String get entrance => 'Eingang';

  @override
  String get restroom => 'Toilette';

  @override
  String get stage => 'Bühne';

  @override
  String get buffet => 'Buffet';

  @override
  String get storage => 'Lager';

  @override
  String get stairs => 'Treppe';

  @override
  String get wall => 'Wand';

  @override
  String get window => 'Fenster';

  @override
  String get pillar => 'Säule';

  @override
  String get plant => 'Pflanze';

  @override
  String get zoneArea => 'Zone / Bereich';

  @override
  String get labelIsRequired => 'Die Bezeichnung ist erforderlich';

  @override
  String anotherTableAlreadyUses(Object trimmed) {
    return 'Ein anderer Tisch verwendet bereits „$trimmed“';
  }

  @override
  String get available => 'Frei';

  @override
  String get reservedSoon => 'Bald reserviert';

  @override
  String get occupied => 'Belegt';

  @override
  String get discardChanges => 'Änderungen verwerfen?';

  @override
  String get youHaveUnsavedLayoutChangesLeave =>
      'Du hast ungespeicherte Layout-Änderungen. Ohne Speichern verlassen?';

  @override
  String get discard => 'Verwerfen';

  @override
  String get floorPlanSaved => 'Raumplan gespeichert';

  @override
  String floorsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Etagen',
      one: '1 Etage',
    );
    return '$_temp0';
  }

  @override
  String thisRestaurantCanHaveAtMost2(String maxFloors) {
    return 'Dieses Restaurant darf höchstens $maxFloors haben. Bitte den Plattform-Admin, das Limit zu erhöhen.';
  }

  @override
  String get newFloorArea => 'Neue Etage / Bereich';

  @override
  String get nameEGRooftop => 'Name (z. B. Dachterrasse)';

  @override
  String get create => 'Erstellen';

  @override
  String get renameFloor => 'Etage umbenennen';

  @override
  String delete3(Object floorName) {
    return '„$floorName“ löschen?';
  }

  @override
  String get allTablesAndStructuresOnThis =>
      'Alle Tische und Strukturen dieser Etage werden entfernt. Bestehende Reservierungen behalten ihre Tischnamen.';

  @override
  String get deleteFloor => 'Etage löschen';

  @override
  String get floorPlanEditor => 'Raumplan-Editor';

  @override
  String get floorPlanEditingHasBeenTurned =>
      'Das Bearbeiten des Raumplans wurde für dieses Restaurant vom Plattform-Admin deaktiviert.';

  @override
  String get onlyOwnersAndManagersCanEdit2 =>
      'Nur Inhaber und Manager können den Raumplan bearbeiten.';

  @override
  String get back => 'Zurück';

  @override
  String get undoCtrlZ => 'Rückgängig (Strg+Z)';

  @override
  String get snapToGridOn => 'Am Raster ausrichten: an';

  @override
  String get snapToGridOff => 'Am Raster ausrichten: aus';

  @override
  String get createYourFirstFloor => 'Erstelle deine erste Etage';

  @override
  String get aFloorIsADiningArea =>
      'Eine Etage ist ein Gastbereich wie „Hauptsaal“ oder „Terrasse“. Füge Tische und Strukturen hinzu.';

  @override
  String thePlatformAdminAllowsAtMost(Object maxFloors) {
    return 'Der Plattform-Admin erlaubt für dieses Restaurant höchstens $maxFloors Etage(n).';
  }

  @override
  String get addFloor => 'Etage hinzufügen';

  @override
  String get floorOptions => 'Etagen-Optionen';

  @override
  String canvas(Object pLabel) {
    return 'Zeichenfläche: $pLabel';
  }

  @override
  String get tapAddToPlaceTablesAnd =>
      'Tippe auf „Hinzufügen“, um Tische und Strukturen zu platzieren';

  @override
  String get pickATableOrStructureFrom =>
      'Wähle im linken Bereich einen Tisch oder eine Struktur aus';

  @override
  String get selectItem => 'Element auswählen';

  @override
  String edit2(Object selectedLabel) {
    return '$selectedLabel bearbeiten';
  }

  @override
  String get zoomIn => 'Vergrößern';

  @override
  String get zoomOut => 'Verkleinern';

  @override
  String get fitToScreen => 'An Bildschirm anpassen';

  @override
  String availableReservedOccupied(
    Object available,
    Object reserved,
    Object occupied,
  ) {
    return '$available frei · $reserved reserviert · $occupied belegt';
  }

  @override
  String get editLayout => 'Layout bearbeiten';

  @override
  String get reservation => 'Reservierung';

  @override
  String get noFloorPlanYet => 'Noch kein Raumplan';

  @override
  String get designYourDiningRoomAddTables =>
      'Gestalte deinen Gastraum: Füge Tische mit Stühlen, Küche, Theke und Kasse hinzu.';

  @override
  String get openFloorEditor => 'Raumplan-Editor öffnen';

  @override
  String next(Object value) {
    return 'Als Nächstes $value';
  }

  @override
  String get reserved1h => 'Reserviert (< 1 Std.)';

  @override
  String get seatsForNewTable => 'Sitzplätze für neuen Tisch';

  @override
  String get structures => 'Strukturen';

  @override
  String add2(Object label) {
    return '$label hinzufügen';
  }

  @override
  String get table => 'Tisch';

  @override
  String get structure => 'Struktur';

  @override
  String get tableLabel => 'Tischbezeichnung';

  @override
  String get label => 'Bezeichnung';

  @override
  String get shape => 'Form';

  @override
  String get rect => 'Rechteck';

  @override
  String get chairs => 'Stühle';

  @override
  String get theTableGrowsAutomaticallyWithThe =>
      'Der Tisch wächst automatisch mit der Anzahl der Stühle.';

  @override
  String get orientation => 'Ausrichtung';

  @override
  String get type => 'Typ';

  @override
  String get width => 'Breite';

  @override
  String get height => 'Höhe';

  @override
  String get rotate90 => '90° drehen';

  @override
  String get duplicate => 'Duplizieren';

  @override
  String positionSize(
    Object value,
    Object value2,
    Object value3,
    Object value4,
  ) {
    return 'Position $value, $value2 · Größe $value3×$value4';
  }

  @override
  String get small => 'Klein';

  @override
  String get medium => 'Mittel';

  @override
  String get large => 'Groß';

  @override
  String get extraLarge => 'Sehr groß';

  @override
  String table2(Object tLabel) {
    return 'Tisch $tLabel';
  }

  @override
  String seatsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Plätze',
      one: '1 Platz',
    );
    return '$_temp0';
  }

  @override
  String msg6(String seats, Object tableShapeLabel) {
    return '$seats · $tableShapeLabel';
  }

  @override
  String openedBy(Object value, Object openedByName) {
    return 'Geöffnet $value von $openedByName';
  }

  @override
  String get openBill => 'Rechnung öffnen';

  @override
  String get arrivingSoon => 'Kommt bald';

  @override
  String get walkIn => 'Laufkundschaft';

  @override
  String get seatWalkInStartBill =>
      'Laufkundschaft platzieren & Rechnung starten';

  @override
  String get todaySBookings => 'Heutige Buchungen';

  @override
  String get noMoreReservationsToday => 'Heute keine weiteren Reservierungen.';

  @override
  String msg7(String partySize, Object statusLabel) {
    return '$partySize · $statusLabel';
  }

  @override
  String get categoryNameIsRequired => 'Der Kategoriename ist erforderlich.';

  @override
  String get moveOrDeleteTheItemsIn =>
      'Verschiebe oder lösche zuerst die Artikel dieser Kategorie.';

  @override
  String get itemNameIsRequired => 'Der Artikelname ist erforderlich.';

  @override
  String get priceCannotBeNegative => 'Der Preis darf nicht negativ sein.';

  @override
  String thisRestaurantCanHaveAtMost3(Object maxMenuCategories) {
    return 'Dieses Restaurant darf höchstens $maxMenuCategories Menükategorien haben. Bitte den Plattform-Admin, das Limit zu erhöhen.';
  }

  @override
  String get newCategory => 'Neue Kategorie';

  @override
  String get nameEGStarters => 'Name (z. B. Vorspeisen)';

  @override
  String thisRestaurantCanHaveAtMost4(Object maxMenuItems) {
    return 'Dieses Restaurant darf höchstens $maxMenuItems Artikel auf der Speisekarte haben. Bitte den Plattform-Admin, das Limit zu erhöhen.';
  }

  @override
  String get renameCategory => 'Kategorie umbenennen';

  @override
  String delete4(Object cName) {
    return '„$cName“ löschen?';
  }

  @override
  String get onlyEmptyCategoriesCanBeDeleted =>
      'Nur leere Kategorien können gelöscht werden.';

  @override
  String get rename => 'Umbenennen';

  @override
  String get addCategory => 'Kategorie hinzufügen';

  @override
  String get buildYourMenu => 'Erstelle deine Speisekarte';

  @override
  String get createCategoriesStartersMainsDrinksAnd =>
      'Lege Kategorien an (Vorspeisen, Hauptgerichte, Getränke …) und füge Artikel mit Preisen hinzu.';

  @override
  String get noItemsInThisCategory => 'Keine Artikel in dieser Kategorie';

  @override
  String get noItemsMatch => 'Keine passenden Artikel';

  @override
  String get addItem => 'Artikel hinzufügen';

  @override
  String categoriesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Kategorien',
      one: '1 Kategorie',
    );
    return '$_temp0';
  }

  @override
  String msg8(String itemsLength, String categoriesLength) {
    return '$itemsLength · $categoriesLength';
  }

  @override
  String max(String maxMenuCategories) {
    return 'max. $maxMenuCategories';
  }

  @override
  String max2(String maxMenuItems) {
    return 'max. $maxMenuItems';
  }

  @override
  String get searchItemsOrCode => 'Artikel oder Code suchen';

  @override
  String get category => 'Kategorie';

  @override
  String get itemAdded => 'Artikel hinzugefügt';

  @override
  String get itemUpdated => 'Artikel aktualisiert';

  @override
  String delete5(Object itemName) {
    return '$itemName löschen?';
  }

  @override
  String get existingBillsKeepTheItemName =>
      'Bestehende Rechnungen behalten Artikelname und Preis.';

  @override
  String get newMenuItem => 'Neuer Artikel';

  @override
  String get editMenuItem => 'Artikel bearbeiten';

  @override
  String get chooseACategory => 'Wähle eine Kategorie';

  @override
  String get price => 'Preis';

  @override
  String get enterAPrice => 'Gib einen Preis ein';

  @override
  String get shortCodeOptional => 'Kurzcode (optional)';

  @override
  String get description => 'Beschreibung';

  @override
  String get spicy => 'Scharf';

  @override
  String get partySizeMustBeAtLeast =>
      'Die Gruppengröße muss mindestens 1 betragen.';

  @override
  String get durationIsTooShort => 'Die Dauer ist zu kurz.';

  @override
  String get selectACustomer2 => 'Wähle einen Kunden aus.';

  @override
  String get pending => 'Ausstehend';

  @override
  String get confirmed => 'Bestätigt';

  @override
  String get seated => 'Platziert';

  @override
  String get completed => 'Abgeschlossen';

  @override
  String get cancelled => 'Storniert';

  @override
  String get noShow => 'Nicht erschienen';

  @override
  String get online => 'Online';

  @override
  String get socialMedia => 'Social Media';

  @override
  String get none => 'Keine';

  @override
  String get anniversary => 'Jahrestag';

  @override
  String get business => 'Geschäftlich';

  @override
  String get dateNight => 'Date-Abend';

  @override
  String get celebration => 'Feier';

  @override
  String get noTable => 'Kein Tisch';

  @override
  String get cancelReservation => 'Reservierung stornieren?';

  @override
  String get markAsNoShow => 'Als „nicht erschienen“ markieren?';

  @override
  String theTablesWillBeReleased(Object customerName, String partySize) {
    return '$customerName · $partySize. Die Tische werden freigegeben.';
  }

  @override
  String get cancelBooking => 'Buchung stornieren';

  @override
  String get markNoShow => 'Als nicht erschienen markieren';

  @override
  String get keep => 'Behalten';

  @override
  String get guestSeated => 'Gast platziert';

  @override
  String seatedBillOpened(Object customerName) {
    return '$customerName platziert · Rechnung eröffnet';
  }

  @override
  String markedAs(Object value) {
    return 'Markiert als $value';
  }

  @override
  String get doubleBooking => 'Doppelbuchung';

  @override
  String tableIsAlreadyBookedInThis(Object labels) {
    return 'Tisch $labels ist in diesem Zeitfenster bereits gebucht. Trotzdem speichern?';
  }

  @override
  String get saveAnyway => 'Trotzdem speichern';

  @override
  String get noTableAssigned => 'Kein Tisch zugewiesen';

  @override
  String get saveThisReservationWithoutATable =>
      'Diese Reservierung ohne Tisch speichern? Du kannst später einen zuweisen.';

  @override
  String get reservationUpdated => 'Reservierung aktualisiert';

  @override
  String reservationBookedFor(Object customerName) {
    return 'Reservierung für $customerName gebucht';
  }

  @override
  String get guest => 'Gast';

  @override
  String get searchByPhoneOrNameDetails =>
      'Nach Telefon oder Name suchen – Details werden automatisch ausgefüllt';

  @override
  String get guestName => 'Name des Gastes *';

  @override
  String get emailOptional => 'E-Mail (optional)';

  @override
  String get aNewCustomerProfileWillBe =>
      'Beim Speichern wird ein neues Kundenprofil angelegt (oder per Telefonnummer zugeordnet).';

  @override
  String get booking => 'Buchung';

  @override
  String get partySize => 'Gruppengröße';

  @override
  String get duration => 'Dauer';

  @override
  String get availabilityCheckedForTheSelectedTime =>
      'Verfügbarkeit für die gewählte Zeit geprüft';

  @override
  String noFreeTableFitsAtThis(String partySize) {
    return 'Zu dieser Zeit passt kein freier Tisch für $partySize.';
  }

  @override
  String get auto => 'Automatisch';

  @override
  String get noTableSelected => 'Kein Tisch ausgewählt';

  @override
  String forLabel(String seats, String partySize) {
    return '$seats für $partySize';
  }

  @override
  String get chooseOnFloorPlan => 'Im Raumplan auswählen';

  @override
  String get details => 'Details';

  @override
  String get status => 'Status';

  @override
  String get source => 'Quelle';

  @override
  String get occasion => 'Anlass';

  @override
  String get notesSpecialRequests => 'Notizen / Sonderwünsche';

  @override
  String get selectAReturningGuestToSee =>
      'Wähle einen Stammgast, um dessen Besuche und frühere Reservierungen zu sehen.';

  @override
  String get editReservation => 'Reservierung bearbeiten';

  @override
  String get changeStatus => 'Status ändern';

  @override
  String mark(Object value) {
    return 'Als $value markieren';
  }

  @override
  String get book => 'Buchen';

  @override
  String bookingsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Buchungen',
      one: '1 Buchung',
    );
    return '$_temp0';
  }

  @override
  String msg9(String activeLength, String covers) {
    return '$activeLength · $covers';
  }

  @override
  String get list => 'Liste';

  @override
  String get timeline => 'Zeitleiste';

  @override
  String get noReservations => 'Keine Reservierungen';

  @override
  String nothingBookedForInThisView(Object value) {
    return 'In dieser Ansicht ist für $value nichts gebucht.';
  }

  @override
  String get returningGuest => 'Stammgast';

  @override
  String get bookings => 'Buchungen';

  @override
  String get spent => 'Ausgegeben';

  @override
  String get previousReservations => 'Frühere Reservierungen';

  @override
  String get couldNotLoadHistory => 'Verlauf konnte nicht geladen werden';

  @override
  String get firstReservationForThisGuest =>
      'Erste Reservierung dieses Gastes.';

  @override
  String pax(
    Object value,
    Object value2,
    Object partySize,
    Object tablesLabel,
  ) {
    return '$value · $value2 · $partySize Pers. · $tablesLabel';
  }

  @override
  String get previousDay => 'Vorheriger Tag';

  @override
  String get today => 'Heute';

  @override
  String get nextDay => 'Nächster Tag';

  @override
  String get callGuest => 'Gast anrufen';

  @override
  String get seat => 'Platzieren';

  @override
  String get complete2 => 'Abschließen';

  @override
  String noFreeTableCombinationSeats(Object partySize) {
    return 'Keine freie Tischkombination für $partySize Personen.';
  }

  @override
  String booked(Object value) {
    return 'Gebucht $value';
  }

  @override
  String get selected => 'Ausgewählt';

  @override
  String get selectTables => 'Tische auswählen';

  @override
  String msg10(String partySize, Object windowLabel) {
    return '$partySize · $windowLabel';
  }

  @override
  String get listView => 'Listenansicht';

  @override
  String get mapView => 'Kartenansicht';

  @override
  String get noTablesConfigured => 'Keine Tische eingerichtet';

  @override
  String get createTablesInTheFloorPlan =>
      'Lege zuerst im Raumplan-Editor Tische an.';

  @override
  String ofLabel(Object seats, String partySize) {
    return '$seats von $partySize';
  }

  @override
  String get autoAssign => 'Automatisch zuweisen';

  @override
  String get done => 'Fertig';

  @override
  String get diagnostics => 'Diagnose';

  @override
  String get onlyThePlatformSuperAdminCan =>
      'Nur der Plattform-Super-Admin kann die Diagnose einsehen.';

  @override
  String get changePin => 'PIN ändern';

  @override
  String get appearance => 'Darstellung';

  @override
  String get system => 'System';

  @override
  String get light => 'Hell';

  @override
  String get dark => 'Dunkel';

  @override
  String get security => 'Sicherheit';

  @override
  String get autoLock => 'Automatische Sperre';

  @override
  String get lockTheAppAfterInactivityOn =>
      'App nach Inaktivität auf diesem Gerät sperren';

  @override
  String get never => 'Nie';

  @override
  String get lockNow => 'Jetzt sperren';

  @override
  String get handTheDeviceToAnotherStaff =>
      'Gerät an ein anderes Teammitglied übergeben';

  @override
  String get nameAddressVatServiceChargeHours =>
      'Name, Adresse, MwSt., Servicegebühr, Öffnungszeiten';

  @override
  String get addStaffRolesAndLockScreen =>
      'Personal, Rollen und Sperrbildschirm-PINs hinzufügen';

  @override
  String get tablesChairsKitchenBarRegister =>
      'Tische, Stühle, Küche, Theke, Kasse …';

  @override
  String get categoriesItemsAndPrices => 'Kategorien, Artikel und Preise';

  @override
  String get device => 'Gerät';

  @override
  String get businessId => 'Geschäfts-ID';

  @override
  String get copy => 'Kopieren';

  @override
  String get businessIdCopied => 'Geschäfts-ID kopiert';

  @override
  String get rebuildCustomerSearchIndex => 'Kunden-Suchindex neu aufbauen';

  @override
  String get runOnceAfterImportingCustomersFrom =>
      'Einmal ausführen, nachdem Kunden aus einem anderen System importiert wurden';

  @override
  String get diagnosticsLogs => 'Diagnose & Protokolle';

  @override
  String get deactivateThisDevice => 'Dieses Gerät deaktivieren';

  @override
  String get deactivateDevice => 'Gerät deaktivieren?';

  @override
  String get thisDeviceWillBeUnlinkedA =>
      'Dieses Gerät wird getrennt. Zum erneuten Aktivieren sind Benutzername und PIN eines Mitarbeiters nötig.';

  @override
  String get deactivate => 'Deaktivieren';

  @override
  String get rebuildSearchIndex => 'Suchindex neu aufbauen?';

  @override
  String get everyCustomerDocumentIsReadOnce =>
      'Jedes Kundendokument wird einmal gelesen und bei Bedarf angepasst. Bei ca. 17.000 Kunden verbraucht das etwa 17.000 Lesevorgänge (und bis zu 17.000 Schreibvorgänge) deines täglichen Firestore-Kontingents. Nur nach einem Import ausführen.';

  @override
  String get runNow => 'Jetzt ausführen';

  @override
  String get starting => 'Wird gestartet …';

  @override
  String scannedUpdated(Object scanned, Object patched) {
    return 'Geprüft $scanned · aktualisiert $patched';
  }

  @override
  String doneScannedUpdated(Object scanned, Object patched) {
    return 'Fertig: $scanned geprüft, $patched aktualisiert';
  }

  @override
  String get relTomorrow => 'Morgen';

  @override
  String get relYesterday => 'Gestern';

  @override
  String get relJustNow => 'gerade eben';

  @override
  String relMinutesAgo(num count) {
    return 'vor $count Min.';
  }

  @override
  String relHoursAgo(num count) {
    return 'vor $count Std.';
  }

  @override
  String relDaysAgo(num count) {
    return 'vor $count T.';
  }

  @override
  String durationMinutes(num count) {
    return '$count Min.';
  }

  @override
  String durationHours(num count) {
    return '$count Std.';
  }

  @override
  String durationHoursMinutes(num hours, num minutes) {
    return '$hours Std. $minutes Min.';
  }

  @override
  String minutesShort(num count) {
    return '$count Min.';
  }

  @override
  String get stateOn => 'an';

  @override
  String get stateOff => 'aus';

  @override
  String get unlimitedFloors => 'Unbegrenzte Etagen';

  @override
  String get unlimitedCustomers => 'Unbegrenzte Kunden';

  @override
  String tablesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tische',
      one: '1 Tisch',
    );
    return '$_temp0';
  }

  @override
  String get unsavedChanges => 'Ungespeicherte Änderungen';

  @override
  String get thisBusiness => 'dieses Geschäft';

  @override
  String restaurantEnabled(String name) {
    return '$name aktiviert';
  }

  @override
  String restaurantSuspended(String name) {
    return '$name gesperrt';
  }

  @override
  String adminRestaurantsSummary(String restaurants, num active) {
    return '$restaurants · $active aktiv';
  }

  @override
  String adminRestaurantsShownSummary(
    String restaurants,
    num active,
    num shown,
  ) {
    return '$restaurants · $active aktiv · $shown angezeigt';
  }

  @override
  String adminAccessSummary(
    String layout,
    String floors,
    String menu,
    String customers,
  ) {
    return 'Layout $layout · $floors · Speisekarte $menu · $customers';
  }

  @override
  String billsPendingSummary(num open, String amount) {
    return '$open offen · $amount ausstehend';
  }

  @override
  String billTableLabel(String tables) {
    return 'Tisch $tables';
  }

  @override
  String seatGuestName(String name) {
    return '$name platzieren';
  }

  @override
  String tableAlreadyBooked(String tables, String time, String customer) {
    return '$tables ist um $time bereits gebucht ($customer).';
  }

  @override
  String unlinkFromBusiness(String business) {
    return 'Von $business trennen';
  }

  @override
  String restaurantsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Restaurants',
      one: '1 Restaurant',
    );
    return '$_temp0';
  }

  @override
  String get languageSection => 'Sprache';

  @override
  String get languageFollowDevice => 'Gerätesprache verwenden';

  @override
  String get languageSectionHint => 'Wähle die Sprache für die gesamte App.';

  @override
  String get splashTagline => 'Reservierungen · Etage · Abrechnung';

  @override
  String get country => 'Land';

  @override
  String get selectCountry => 'Land auswählen';

  @override
  String get searchCountries => 'Nach Name oder Code suchen';

  @override
  String get noCountriesFound => 'Keine Länder gefunden';

  @override
  String changeCountryCode(String country, String dialCode) {
    return 'Ländervorwahl ändern, aktuell $country $dialCode';
  }

  @override
  String get enterAPhoneNumber => 'Telefonnummer eingeben';

  @override
  String invalidPhoneForCountry(String country) {
    return 'Geben Sie eine gültige Nummer für $country ein oder beginnen Sie mit + und der Ländervorwahl';
  }

  @override
  String get countryHelper =>
      'Legt die Standard-Ländervorwahl für Telefonnummern und die Währung fest';

  @override
  String get filterUpcoming => 'Anstehend';

  @override
  String get filterFinished => 'Beendet';

  @override
  String get slotThisBooking => 'Diese Reservierung';

  @override
  String get slotFree => 'Zu dieser Zeit frei';

  @override
  String get slotTaken => 'Zu dieser Zeit belegt';

  @override
  String get slotSuggested => 'Vorschlag';

  @override
  String get slotBooked => 'Gebucht';

  @override
  String get slotClash => 'Überschneidet sich mit einer anderen Reservierung';

  @override
  String get selectBookingHint =>
      'Wähle eine Reservierung, um ihre Tische im Raum zu sehen';

  @override
  String get backToList => 'Zurück zur Liste';

  @override
  String get clearSelection => 'Auswahl aufheben';

  @override
  String get accountMenu => 'Konto';

  @override
  String get filterDeleted => 'Gelöscht';

  @override
  String get deleteReservationTitle => 'Reservierung löschen?';

  @override
  String deleteReservationMessage(String customerName, String partySize) {
    return '$customerName · $partySize. Die Reservierung wird als gelöscht markiert und ihre Tische werden für diese Zeit freigegeben. Sie kann später wiederhergestellt werden.';
  }

  @override
  String get reservationDeleted => 'Reservierung gelöscht';

  @override
  String get restoreReservationTitle => 'Reservierung wiederherstellen?';

  @override
  String restoreReservationMessage(String customerName, String partySize) {
    return '$customerName · $partySize. Die Reservierung wird wieder aktiv und erhält ihre Tische zurück, sofern diese noch frei sind.';
  }

  @override
  String get restore => 'Wiederherstellen';

  @override
  String get reservationRestored => 'Reservierung wiederhergestellt';

  @override
  String restoredTablesTaken(String tables) {
    return 'Ohne $tables wiederhergestellt: bereits anderweitig gebucht. Bitte neue Tische zuweisen.';
  }

  @override
  String get cannotDeleteSeatedReservation =>
      'Platzierte oder abgeschlossene Reservierungen gehören zur Abrechnung und können nicht gelöscht werden.';

  @override
  String get reservationIsDeletedRestoreFirst =>
      'Diese Reservierung ist gelöscht. Stelle sie vor dem Bearbeiten wieder her.';

  @override
  String get activityTitle => 'Aktivität';

  @override
  String get activitySubtitle =>
      'Wer diese Reservierung erstellt, geändert oder gelöscht hat';

  @override
  String get activityEmpty => 'Noch keine Aktivität erfasst';

  @override
  String logCreatedBy(String name) {
    return 'Erstellt von $name';
  }

  @override
  String logUpdatedBy(String name) {
    return 'Geändert von $name';
  }

  @override
  String logStatusChangedBy(String name) {
    return 'Status geändert von $name';
  }

  @override
  String logDeletedBy(String name) {
    return 'Gelöscht von $name';
  }

  @override
  String logRestoredBy(String name) {
    return 'Wiederhergestellt von $name';
  }

  @override
  String get logUnknownUser => 'Unbekannter Benutzer';

  @override
  String logChange(String field, String from, String to) {
    return '$field: $from → $to';
  }

  @override
  String get logEmptyValue => 'keine';

  @override
  String get logFieldGuest => 'Gast';

  @override
  String get logFieldPhone => 'Telefon';

  @override
  String get logFieldPartySize => 'Gruppengröße';

  @override
  String get logFieldTime => 'Zeit';

  @override
  String get logFieldDuration => 'Dauer';

  @override
  String get logFieldTables => 'Tische';

  @override
  String get logFieldStatus => 'Status';

  @override
  String get logFieldSource => 'Quelle';

  @override
  String get logFieldOccasion => 'Anlass';

  @override
  String get logFieldNotes => 'Notizen';

  @override
  String deletedByOn(String name, String when) {
    return 'Gelöscht von $name · $when';
  }

  @override
  String get deletedBanner =>
      'Diese Reservierung ist gelöscht. Sie belegt keine Tische mehr.';

  @override
  String get adminDataTitle => 'Daten & Backup';

  @override
  String get dataIntro =>
      'Backup herunterladen, wiederherstellen oder Datensätze löschen. Mitarbeiterkonten und das Restaurantprofil bleiben immer unverändert.';

  @override
  String get dataOverviewTitle => 'Datensätze';

  @override
  String get dataOverviewSubtitle =>
      'Was dieses Restaurant aktuell gespeichert hat.';

  @override
  String dataRecordsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Datensätze',
      one: '1 Datensatz',
      zero: 'Keine Datensätze',
    );
    return '$_temp0';
  }

  @override
  String dataTotalRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Insgesamt $count Datensätze',
      one: 'Insgesamt 1 Datensatz',
      zero: 'Insgesamt keine Datensätze',
    );
    return '$_temp0';
  }

  @override
  String get dataEmptyTitle => 'Noch keine Datensätze';

  @override
  String get dataEmptyMessage =>
      'Dieses Restaurant hat keine Daten. Unten können Sie ein Backup wiederherstellen.';

  @override
  String get dataScopeReservations => 'Reservierungen';

  @override
  String get dataScopeReservationsHint => 'Buchungen und ihr Verlauf';

  @override
  String get dataScopeCustomers => 'Kunden';

  @override
  String get dataScopeCustomersHint => 'Gästedaten';

  @override
  String get dataScopeFloorPlan => 'Raumplan';

  @override
  String get dataScopeFloorPlanHint => 'Etagen, Tische und Wände';

  @override
  String get dataScopeMenu => 'Speisekarte';

  @override
  String get dataScopeMenuHint => 'Kategorien und Artikel';

  @override
  String get dataScopeBills => 'Rechnungen';

  @override
  String get dataScopeBillsHint => 'Rechnungen und der Rechnungsnummern-Zähler';

  @override
  String get dataScopeStatistics => 'Statistiken';

  @override
  String get dataScopeStatisticsHint => 'Tägliche Dashboard-Zahlen';

  @override
  String dataClearScopeAction(String scope) {
    return '$scope löschen';
  }

  @override
  String dataClearScopeTitle(String scope) {
    return '$scope löschen?';
  }

  @override
  String dataClearScopeMessage(String count, String restaurant) {
    return 'Dadurch werden $count von $restaurant endgültig gelöscht. Das kann nicht rückgängig gemacht werden. Laden Sie zuerst ein Backup herunter, falls Sie die Daten noch brauchen.';
  }

  @override
  String get dataDeletePermanently => 'Endgültig löschen';

  @override
  String dataCleared(String scope) {
    return '$scope gelöscht.';
  }

  @override
  String get dataClearedAll => 'Alle Daten gelöscht.';

  @override
  String get dataClearAllTitle => 'Alle Daten löschen?';

  @override
  String dataClearAllMessage(String restaurant) {
    return 'Dadurch werden alle Reservierungen, Kunden, Etagen, Speisekarten-Artikel, Rechnungen und Statistiken von $restaurant endgültig gelöscht. Mitarbeiterkonten und das Restaurantprofil bleiben erhalten. Das kann nicht rückgängig gemacht werden.';
  }

  @override
  String get dataClearAllButton => 'Alles löschen';

  @override
  String get dataDangerTitle => 'Gefahrenbereich';

  @override
  String get dataDangerSubtitle =>
      'Entfernt alle Datensätze dieses Restaurants endgültig.';

  @override
  String dataTypeNameToConfirm(String name) {
    return 'Zur Bestätigung $name eingeben';
  }

  @override
  String get dataAdminPin => 'Admin-PIN';

  @override
  String get dataAdminPinHelp =>
      'Geben Sie zur Bestätigung Ihre Super-Admin-PIN ein.';

  @override
  String get dataBackupTitle => 'Backup';

  @override
  String get dataBackupSubtitle =>
      'Eine Kopie der Daten dieses Restaurants in einer Datei speichern.';

  @override
  String get dataBackupIncludes =>
      'Enthält Reservierungen mit Verlauf, Kunden, Raumplan, Speisekarte, Rechnungen und Statistiken. Mitarbeiterkonten und PINs sind nicht enthalten.';

  @override
  String get dataBackupDownload => 'Backup herunterladen';

  @override
  String get dataBackupSaved => 'Backup gespeichert.';

  @override
  String get dataRestoreTitle => 'Wiederherstellen';

  @override
  String get dataRestoreSubtitle => 'Datensätze aus einer Backup-Datei laden.';

  @override
  String get dataRestoreExplain =>
      'Wählen Sie eine von TableNext erstellte Backup-Datei. Sie sehen den Inhalt, bevor etwas geändert wird.';

  @override
  String get dataRestoreChoose => 'Backup-Datei wählen';

  @override
  String get dataRestorePreviewTitle => 'Dieses Backup wiederherstellen?';

  @override
  String dataRestorePreviewMessage(String restaurant) {
    return 'Prüfen Sie das Backup unten. Es wird in $restaurant geschrieben.';
  }

  @override
  String dataRestoreFrom(String name, String date) {
    return 'Von $name, gespeichert am $date';
  }

  @override
  String dataRestoreDifferentRestaurant(String source, String target) {
    return 'Dieses Backup stammt von $source, nicht von $target. Die Datensätze werden in $target geschrieben.';
  }

  @override
  String get dataRestoreModeReplace => 'Ersetzen';

  @override
  String get dataRestoreModeMerge => 'Hinzufügen';

  @override
  String get dataRestoreModeReplaceHint =>
      'Das Restaurant entspricht danach genau dem Backup. Datensätze, die nicht im Backup sind, werden gelöscht.';

  @override
  String get dataRestoreModeMergeHint =>
      'Datensätze mit derselben ID werden überschrieben. Alles andere bleibt erhalten.';

  @override
  String get dataRestoreButton => 'Wiederherstellen';

  @override
  String dataRestored(int written) {
    String _temp0 = intl.Intl.pluralLogic(
      written,
      locale: localeName,
      other: '$written Datensätze wiederhergestellt.',
      one: '1 Datensatz wiederhergestellt.',
    );
    return '$_temp0';
  }

  @override
  String dataRestoredAndRemoved(int written, int removed) {
    String _temp0 = intl.Intl.pluralLogic(
      written,
      locale: localeName,
      other: '$written Datensätze wiederhergestellt',
      one: '1 Datensatz wiederhergestellt',
    );
    return '$_temp0, $removed entfernt.';
  }

  @override
  String get dataTaskChecking => 'Verbindung wird geprüft…';

  @override
  String get dataTaskReading => 'Datensätze werden gelesen…';

  @override
  String get dataTaskWriting => 'Datensätze werden geschrieben…';

  @override
  String get dataTaskDeleting => 'Datensätze werden gelöscht…';

  @override
  String get dataProgressKeepOpen =>
      'Lassen Sie diesen Bildschirm geöffnet, bis der Vorgang abgeschlossen ist.';

  @override
  String get dataBackupNotABackup => 'Diese Datei ist kein TableNext-Backup.';

  @override
  String get dataBackupNewerVersion =>
      'Dieses Backup wurde mit einer neueren App-Version erstellt. Aktualisieren Sie die App und versuchen Sie es erneut.';

  @override
  String get dataBackupCorrupted =>
      'Diese Backup-Datei ist beschädigt oder wurde bearbeitet und kann nicht wiederhergestellt werden.';

  @override
  String get dataBackupInvalid =>
      'Dieses Backup enthält Daten, die nicht wiederhergestellt werden können.';

  @override
  String get dataBackupTooLarge => 'Diese Backup-Datei ist zu groß.';

  @override
  String get restaurantSettingsTitle => 'Restaurant-Einstellungen';

  @override
  String get settingsRestaurantActive => 'Restaurant aktiv';

  @override
  String get settingsActiveHint =>
      'Mitarbeiter können ihre Geräte entsperren und die App nutzen.';

  @override
  String get settingsSuspendedHint =>
      'Gesperrt. Mitarbeiter können ihre Geräte nicht entsperren. Es werden keine Daten gelöscht.';

  @override
  String get settingsResetPinHint =>
      'Einem ausgesperrten Inhaber eine neue PIN geben.';

  @override
  String get settingsDataHint =>
      'Datensätze dieses Restaurants sichern, wiederherstellen oder löschen.';

  @override
  String get settingsOn => 'An';

  @override
  String get settingsOff => 'Aus';
}
