import 'dart:ui' show Locale;

import 'package:flutter_test/flutter_test.dart';
import 'package:table_next_pro/core/phone/phone_editing_controller.dart';
import 'package:table_next_pro/core/phone/phone_region.dart';
import 'package:table_next_pro/core/utils/currency_catalog.dart';
import 'package:table_next_pro/core/utils/phone_utils.dart';

void main() {
  group('PhoneUtils parsing', () {
    test('reads a local number as the selected country', () {
      expect(
        PhoneUtils.toE164('01712 345678', region: 'BD'),
        '+8801712345678',
      );
      expect(PhoneUtils.toE164('+1 650-253-0000', region: 'BD'), '+16502530000');
      expect(PhoneUtils.toE164('+44 20 7183 8750'), '+442071838750');
    });

    test('rejects numbers that are not valid for the country', () {
      expect(PhoneUtils.isValid('123', region: 'BD'), isFalse);
      expect(PhoneUtils.isValid('', region: 'BD'), isFalse);
      expect(PhoneUtils.isValid('not a number', region: 'BD'), isFalse);
    });

    test('accepts Bengali and Arabic-Indic digits', () {
      expect(PhoneUtils.toE164('০১৭১২৩৪৫৬৭৮', region: 'BD'), '+8801712345678');
      expect(PhoneUtils.toE164('٠١٧١٢٣٤٥٦٧٨', region: 'BD'), '+8801712345678');
    });

    test('a leading + overrides the selected country', () {
      expect(
        PhoneUtils.toE164('+8801712345678', region: 'US'),
        '+8801712345678',
      );
      expect(PhoneUtils.regionOf('+16502530000', fallback: 'BD'), 'US');
      expect(PhoneUtils.regionOf('01712345678', fallback: 'BD'), 'BD');
    });

    test('detects phone-like queries', () {
      expect(PhoneUtils.looksLikePhone('0171'), isTrue);
      expect(PhoneUtils.looksLikePhone('+49 151 234'), isTrue);
      expect(PhoneUtils.looksLikePhone('Rahim'), isFalse);
      expect(PhoneUtils.looksLikePhone(''), isFalse);
    });
  });

  group('PhoneUtils keys', () {
    test('normalize gives the E.164 digits of a valid number', () {
      expect(PhoneUtils.normalize('+880 1712-345678'), '8801712345678');
      expect(
        PhoneUtils.normalize('01712345678', region: 'BD'),
        '8801712345678',
      );
    });

    test('lookup keys also cover the legacy Bangladeshi local key', () {
      expect(PhoneUtils.lookupKeys('01712345678', region: 'BD'), [
        '8801712345678',
        '01712345678',
      ]);
      expect(PhoneUtils.lookupKeys('+16502530000'), ['16502530000']);
    });

    test('search keys prefix the dial code and drop the trunk zero', () {
      expect(PhoneUtils.searchKeys('0171', region: 'BD'), ['880171', '0171']);
      expect(PhoneUtils.searchKeys('+49 151', region: 'BD'), ['49151']);
      expect(PhoneUtils.searchKeys('650', region: 'US'), ['1650']);
      expect(PhoneUtils.searchKeys('abc', region: 'US'), isEmpty);
    });
  });

  group('PhoneUtils display and editing', () {
    test('display formats valid numbers and keeps legacy local numbers', () {
      expect(PhoneUtils.display('+8801712345678'), startsWith('+880 '));
      expect(PhoneUtils.display('01712345678'), '01712-345678');
      expect(PhoneUtils.display('not a number'), 'not a number');
    });

    test('splitForEditing round-trips to the same E.164 number', () {
      final parts = PhoneUtils.splitForEditing(
        '+8801712345678',
        fallbackRegion: 'US',
      );
      expect(parts.region, 'BD');
      expect(PhoneUtils.toE164(parts.text, region: parts.region), '+8801712345678');
    });

    test('splitForEditing reads a legacy local number as the fallback region', () {
      final parts = PhoneUtils.splitForEditing(
        '01712345678',
        fallbackRegion: 'BD',
      );
      expect(parts.region, 'BD');
      expect(PhoneUtils.toE164(parts.text, region: 'BD'), '+8801712345678');
    });
  });

  group('PhoneEditingController', () {
    test('exposes E.164 for the typed text and region', () {
      final c = PhoneEditingController(region: 'BD')..text = '01712345678';
      addTearDown(c.dispose);
      expect(c.e164, '+8801712345678');
      expect(c.isValid, isTrue);
      c.region = 'US';
      expect(c.isValid, isFalse);
    });

    test('setStored switches to the stored number\'s country', () {
      final c = PhoneEditingController(region: 'US', stored: '+8801712345678');
      addTearDown(c.dispose);
      expect(c.region, 'BD');
      expect(c.e164, '+8801712345678');
    });

    test('selectRegion rewrites an international number as a national one', () {
      final c = PhoneEditingController(region: 'BD')..text = '+16502530000';
      addTearDown(c.dispose);
      expect(c.effectiveRegion, 'US');
      c.selectRegion('CA');
      expect(c.region, 'CA');
      expect(c.text, '6502530000');
    });

    test('a blank field is neither valid nor an error by itself', () {
      final c = PhoneEditingController(region: 'BD');
      addTearDown(c.dispose);
      expect(c.isBlank, isTrue);
      expect(c.e164, isNull);
    });
  });

  group('PhoneRegions', () {
    test('has common countries with their dial codes', () {
      expect(PhoneRegions.byCode('bd')?.dialCode, '880');
      expect(PhoneRegions.byCode('DE')?.dialCode, '49');
      expect(PhoneRegions.byCode('SA')?.dialCode, '966');
      expect(PhoneRegions.byCode('ZZ'), isNull);
    });

    test('localizes names, with Bengali and English fallbacks', () {
      final de = PhoneRegions.of('DE');
      expect(de.nameFor(const Locale('en')), isNotEmpty);
      expect(de.nameFor(const Locale('ar')), isNot(de.englishName));
      expect(PhoneRegions.of('BD').nameFor(const Locale('bn')), 'বাংলাদেশ');
    });

    test('search matches name, ISO code and dial code', () {
      const en = Locale('en');
      final de = PhoneRegions.of('DE');
      expect(de.matches('germ', en), isTrue);
      expect(de.matches('de', en), isTrue);
      expect(de.matches('+49', en), isTrue);
      expect(de.matches('france', en), isFalse);
    });

    test('business country falls back to taka then the device', () {
      expect(PhoneRegions.forBusiness(countryCode: 'de'), 'DE');
      expect(PhoneRegions.forBusiness(currencyCode: 'BDT'), 'BD');
      expect(
        PhoneRegions.byCode(PhoneRegions.forBusiness()),
        isNotNull,
      );
    });
  });

  group('CurrencyCatalog', () {
    test('suggests a currency per country with a USD fallback', () {
      expect(CurrencyCatalog.forRegion('BD').code, 'BDT');
      expect(CurrencyCatalog.forRegion('de').code, 'EUR');
      expect(CurrencyCatalog.forRegion('SA').code, 'SAR');
      expect(CurrencyCatalog.forRegion('ZZ').code, 'USD');
    });
  });
}
