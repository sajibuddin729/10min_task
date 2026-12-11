import 'package:easy_localization/easy_localization.dart';
import 'package:get_storage/get_storage.dart';

import '../gen/locale_keys.g.dart';

/// Single local storage box for the app (same idea as the reference `appData`).
final GetStorage appData = GetStorage();

/// Formats a number with the digits of [languageCode] (Bangla digits for `bn`).
String localizedNumber(int value, String languageCode) =>
    NumberFormat.decimalPattern(languageCode).format(value);

/// Human friendly time like "2 h ago", "Yesterday", "Mon", "12 Dec".
String relativeTime(DateTime time, DateTime now, String languageCode) {
  final diff = now.difference(time);
  if (diff.isNegative) {
    final clock = DateFormat.jm(languageCode).format(time);
    return LocaleKeys.time_today_at.tr(args: [clock]);
  }
  if (diff.inMinutes < 1) return LocaleKeys.time_just_now.tr();
  if (diff.inMinutes < 60) {
    return LocaleKeys.time_minutes_ago.tr(
      args: [localizedNumber(diff.inMinutes, languageCode)],
    );
  }
  final today = DateTime(now.year, now.month, now.day);
  final day = DateTime(time.year, time.month, time.day);
  final days = today.difference(day).inDays;
  if (days == 0) {
    return LocaleKeys.time_hours_ago.tr(
      args: [localizedNumber(diff.inHours, languageCode)],
    );
  }
  if (days == 1) return LocaleKeys.time_yesterday.tr();
  if (days < 7) return DateFormat.E(languageCode).format(time);
  return DateFormat.MMMd(languageCode).format(time);
}
