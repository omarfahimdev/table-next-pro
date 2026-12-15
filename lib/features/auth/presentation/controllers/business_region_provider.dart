import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/phone/phone_region.dart';
import 'session_controller.dart';

/// The ISO country code phone numbers are read as when typed without a `+`:
/// the restaurant's own country, otherwise the device's.
final defaultPhoneRegionProvider = Provider<String>((ref) {
  final business = ref.watch(currentBusinessProvider);
  return PhoneRegions.forBusiness(
    countryCode: business?.countryCode ?? '',
    currencyCode: business?.currencyCode ?? '',
  );
});
