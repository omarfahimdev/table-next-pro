/// A currency a restaurant can bill in.
final class CurrencyInfo {
  const CurrencyInfo(this.code, this.symbol);

  /// ISO 4217 code (`BDT`).
  final String code;

  /// The symbol printed before amounts (`৳`).
  final String symbol;
}

/// Default billing currency per country, used to pre-fill the restaurant's
/// currency when its country is chosen. Staff can still edit the code and
/// symbol, so a country missing here is only a missing default.
abstract final class CurrencyCatalog {
  /// Used when a country has no entry.
  static const CurrencyInfo fallback = CurrencyInfo('USD', r'$');

  static const CurrencyInfo _eur = CurrencyInfo('EUR', '€');
  static const CurrencyInfo _usd = CurrencyInfo('USD', r'$');
  static const CurrencyInfo _gbp = CurrencyInfo('GBP', '£');
  static const CurrencyInfo _aed = CurrencyInfo('AED', 'AED');
  static const CurrencyInfo _sek = CurrencyInfo('SEK', 'kr');
  static const CurrencyInfo _nok = CurrencyInfo('NOK', 'kr');
  static const CurrencyInfo _dkk = CurrencyInfo('DKK', 'kr');
  static const CurrencyInfo _chf = CurrencyInfo('CHF', 'CHF');
  static const CurrencyInfo _inr = CurrencyInfo('INR', '₹');
  static const CurrencyInfo _sar = CurrencyInfo('SAR', 'SAR');
  static const CurrencyInfo _cny = CurrencyInfo('CNY', '¥');
  static const CurrencyInfo _jpy = CurrencyInfo('JPY', '¥');

  static const Map<String, CurrencyInfo> _byRegion = {
    // South Asia
    'BD': CurrencyInfo('BDT', '৳'),
    'IN': _inr,
    'PK': CurrencyInfo('PKR', 'Rs'),
    'LK': CurrencyInfo('LKR', 'Rs'),
    'NP': CurrencyInfo('NPR', 'Rs'),
    'BT': CurrencyInfo('BTN', 'Nu.'),
    'MV': CurrencyInfo('MVR', 'Rf'),
    'AF': CurrencyInfo('AFN', '؋'),
    // Gulf and Middle East
    'SA': _sar,
    'AE': _aed,
    'QA': CurrencyInfo('QAR', 'QAR'),
    'KW': CurrencyInfo('KWD', 'KWD'),
    'BH': CurrencyInfo('BHD', 'BHD'),
    'OM': CurrencyInfo('OMR', 'OMR'),
    'JO': CurrencyInfo('JOD', 'JOD'),
    'IQ': CurrencyInfo('IQD', 'IQD'),
    'IR': CurrencyInfo('IRR', 'IRR'),
    'IL': CurrencyInfo('ILS', '₪'),
    'TR': CurrencyInfo('TRY', '₺'),
    'LB': CurrencyInfo('LBP', 'LBP'),
    // Africa
    'EG': CurrencyInfo('EGP', 'E£'),
    'MA': CurrencyInfo('MAD', 'MAD'),
    'DZ': CurrencyInfo('DZD', 'DZD'),
    'TN': CurrencyInfo('TND', 'TND'),
    'NG': CurrencyInfo('NGN', '₦'),
    'GH': CurrencyInfo('GHS', 'GH₵'),
    'KE': CurrencyInfo('KES', 'KSh'),
    'ET': CurrencyInfo('ETB', 'Br'),
    'TZ': CurrencyInfo('TZS', 'TSh'),
    'UG': CurrencyInfo('UGX', 'USh'),
    'ZA': CurrencyInfo('ZAR', 'R'),
    // East and South-East Asia
    'CN': _cny,
    'JP': _jpy,
    'KR': CurrencyInfo('KRW', '₩'),
    'HK': CurrencyInfo('HKD', r'HK$'),
    'TW': CurrencyInfo('TWD', r'NT$'),
    'SG': CurrencyInfo('SGD', r'S$'),
    'MY': CurrencyInfo('MYR', 'RM'),
    'ID': CurrencyInfo('IDR', 'Rp'),
    'TH': CurrencyInfo('THB', '฿'),
    'VN': CurrencyInfo('VND', '₫'),
    'PH': CurrencyInfo('PHP', '₱'),
    'MM': CurrencyInfo('MMK', 'K'),
    'KH': CurrencyInfo('KHR', '៛'),
    'LA': CurrencyInfo('LAK', '₭'),
    'BN': CurrencyInfo('BND', r'B$'),
    'KZ': CurrencyInfo('KZT', '₸'),
    'UZ': CurrencyInfo('UZS', 'soʻm'),
    // Europe (non-euro)
    'GB': _gbp,
    'CH': _chf,
    'LI': _chf,
    'SE': _sek,
    'NO': _nok,
    'DK': _dkk,
    'IS': CurrencyInfo('ISK', 'kr'),
    'PL': CurrencyInfo('PLN', 'zł'),
    'CZ': CurrencyInfo('CZK', 'Kč'),
    'HU': CurrencyInfo('HUF', 'Ft'),
    'RO': CurrencyInfo('RON', 'lei'),
    'BG': CurrencyInfo('BGN', 'лв'),
    'RS': CurrencyInfo('RSD', 'RSD'),
    'UA': CurrencyInfo('UAH', '₴'),
    'RU': CurrencyInfo('RUB', '₽'),
    // Euro area
    'AT': _eur, 'BE': _eur, 'CY': _eur, 'DE': _eur, 'EE': _eur, 'ES': _eur,
    'FI': _eur, 'FR': _eur, 'GR': _eur, 'HR': _eur, 'IE': _eur, 'IT': _eur,
    'LT': _eur, 'LU': _eur, 'LV': _eur, 'MT': _eur, 'NL': _eur, 'PT': _eur,
    'SI': _eur, 'SK': _eur, 'AD': _eur, 'MC': _eur, 'SM': _eur, 'VA': _eur,
    'ME': _eur, 'XK': _eur,
    // Americas and Oceania
    'US': _usd,
    'CA': CurrencyInfo('CAD', r'CA$'),
    'MX': CurrencyInfo('MXN', r'MX$'),
    'BR': CurrencyInfo('BRL', r'R$'),
    'AR': CurrencyInfo('ARS', r'AR$'),
    'CL': CurrencyInfo('CLP', r'CLP$'),
    'CO': CurrencyInfo('COP', r'COL$'),
    'PE': CurrencyInfo('PEN', r'S/'),
    'UY': CurrencyInfo('UYU', r'$U'),
    'AU': CurrencyInfo('AUD', r'A$'),
    'NZ': CurrencyInfo('NZD', r'NZ$'),
  };

  /// The default currency for a country ([fallback] when none is listed).
  static CurrencyInfo forRegion(String regionCode) =>
      _byRegion[regionCode.toUpperCase()] ?? fallback;
}
