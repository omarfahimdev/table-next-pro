import 'package:intl/intl.dart';

import '../l10n/app_l10n.dart';

/// Locale-aware formatting helpers used throughout the app.
///
/// Output always uses Western (ASCII) digits regardless of language so that
/// phone numbers, amounts and times look the same everywhere; month and day
/// names, ordering and separators follow the active locale.
abstract final class Formatters {
  static final Map<String, DateFormat> _cache = <String, DateFormat>{};

  static String get _lang => AppLocale.current.languageCode;

  static DateFormat _date(
    String key,
    String enPattern,
    DateFormat Function(String locale) localized,
  ) {
    final lang = _lang;
    return _cache.putIfAbsent(
      '$lang|$key',
      () => lang == 'en' ? DateFormat(enPattern, 'en') : localized(lang),
    );
  }

  static String dayFull(DateTime d) => _ascii(
    _date('dayFull', 'EEEE, d MMMM y', DateFormat.yMMMMEEEEd).format(d),
  );

  static String dayShort(DateTime d) =>
      _ascii(_date('dayShort', 'EEE, d MMM', DateFormat.MMMEd).format(d));

  static String dayNumeric(DateTime d) =>
      _ascii(_date('dayNumeric', 'dd/MM/yyyy', DateFormat.yMd).format(d));

  static String time(DateTime d) =>
      _ascii(_date('time', 'h:mm a', DateFormat.jm).format(d));

  static String dateTime(DateTime d) => _ascii(
    _date('dateTime', 'd MMM y, h:mm a', DateFormat.yMMMd).format(d) +
        (_lang == 'en' ? '' : ', ${time(d)}'),
  );

  static String weekday(DateTime d) =>
      _ascii(_date('weekday', 'EEE', DateFormat.E).format(d));

  /// Locale-independent key for storage and queries. Never localized.
  static String dateKey(DateTime d) => DateFormat('yyyy-MM-dd', 'en').format(d);

  static String timeRange(DateTime start, DateTime end) =>
      '${time(start)} – ${time(end)}';

  static String money(num value, {String symbol = '', int decimals = 2}) {
    return _ascii(
      NumberFormat.currency(
        locale: _lang,
        symbol: symbol,
        decimalDigits: decimals,
      ).format(value),
    );
  }

  static String compactMoney(num value, {String symbol = ''}) {
    return '$symbol${_ascii(NumberFormat.compact(locale: _lang).format(value))}';
  }

  static String number(num value) =>
      _ascii(NumberFormat.decimalPattern(_lang).format(value));

  static String duration(Duration d) {
    final l10n = appL10n;
    final h = d.inHours;
    final m = d.inMinutes.remainder(60);
    if (h == 0) return l10n.durationMinutes(m);
    if (m == 0) return l10n.durationHours(h);
    return l10n.durationHoursMinutes(h, m);
  }

  /// "Today", "Tomorrow", "Yesterday" or a short date.
  static String relativeDay(DateTime d, {DateTime? now}) {
    final l10n = appL10n;
    final today = DateUtilsX.startOfDay(now ?? DateTime.now());
    final target = DateUtilsX.startOfDay(d);
    final diff = target.difference(today).inDays;
    return switch (diff) {
      0 => l10n.today,
      1 => l10n.relTomorrow,
      -1 => l10n.relYesterday,
      _ => dayShort(d),
    };
  }

  /// "5m ago", "2h ago", "3d ago".
  static String timeAgo(DateTime d, {DateTime? now}) {
    final l10n = appL10n;
    final diff = (now ?? DateTime.now()).difference(d);
    if (diff.inMinutes < 1) return l10n.relJustNow;
    if (diff.inMinutes < 60) return l10n.relMinutesAgo(diff.inMinutes);
    if (diff.inHours < 24) return l10n.relHoursAgo(diff.inHours);
    if (diff.inDays < 30) return l10n.relDaysAgo(diff.inDays);
    return dayNumeric(d);
  }

  /// Maps Arabic-Indic, Extended Arabic-Indic and Bengali digits (and the
  /// Arabic decimal and thousands separators) to their ASCII equivalents.
  static String _ascii(String input) {
    final buffer = StringBuffer();
    for (final rune in input.runes) {
      final int? digit = switch (rune) {
        >= 0x0660 && <= 0x0669 => rune - 0x0660,
        >= 0x06F0 && <= 0x06F9 => rune - 0x06F0,
        >= 0x09E6 && <= 0x09EF => rune - 0x09E6,
        _ => null,
      };
      if (digit != null) {
        buffer.writeCharCode(0x30 + digit);
      } else if (rune == 0x066B) {
        buffer.write('.');
      } else if (rune == 0x066C) {
        buffer.write(',');
      } else {
        buffer.writeCharCode(rune);
      }
    }
    return buffer.toString();
  }

  static String initials(String name) {
    final parts = name.trim().split(RegExp(r'\s+')).where((p) => p.isNotEmpty);
    if (parts.isEmpty) return '?';
    if (parts.length == 1) return parts.first.substring(0, 1).toUpperCase();
    return (parts.first.substring(0, 1) + parts.last.substring(0, 1)).toUpperCase();
  }
}

/// Date arithmetic helpers.
abstract final class DateUtilsX {
  static DateTime startOfDay(DateTime d) => DateTime(d.year, d.month, d.day);

  static DateTime endOfDay(DateTime d) =>
      startOfDay(d).add(const Duration(days: 1));

  static bool isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  static DateTime combine(DateTime date, int hour, int minute) =>
      DateTime(date.year, date.month, date.day, hour, minute);

  /// Rounds [d] up to the next [minutes] boundary.
  static DateTime roundUp(DateTime d, {int minutes = 15}) {
    final remainder = d.minute % minutes;
    final base = DateTime(d.year, d.month, d.day, d.hour, d.minute);
    if (remainder == 0 && d.second == 0) return base;
    return base.add(Duration(minutes: minutes - remainder));
  }

  static bool overlaps(
    DateTime aStart,
    DateTime aEnd,
    DateTime bStart,
    DateTime bEnd,
  ) =>
      aStart.isBefore(bEnd) && bStart.isBefore(aEnd);
}
