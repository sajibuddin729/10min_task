// Storage keys, app-wide constants and spacing tokens.

final class AppRegExpText {
  AppRegExpText._();
  static String kRegExpEmail =
      r"^[a-zA-Z0-9.!#$%&'*+\-/=?^_`{|}~]+@[a-zA-Z0-9-]+(\.[a-zA-Z0-9-]+)+$";
}

// App info
const String kAppVersion = '1.0.0';

// Storage keys
const String kKeyThemeMode = 'theme_mode';
const String kKeyLanguageCode = 'language_code';
const String kKeyNoticeReadFlags = 'notice_read_flags';

// Language codes
const String kKeyEnglish = 'en';
const String kKeyBangla = 'bn';

// Mock API
const String kMockBaseUrl = 'https://mock.notice101.local';
const String kNoticesJsonPath = 'assets/json/notices.json';
const Duration kMockLoadDelay = Duration(seconds: 5);
const Duration kMockSaveDelay = Duration(milliseconds: 600);

// Splash
const Duration kSplashMinDuration = Duration(milliseconds: 2200);

// Spacing scale (multiply with ScreenUtil: e.g. AppSpacing.md.w)
final class AppSpacing {
  AppSpacing._();
  static const double xxs = 2;
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 20;
  static const double xxl = 24;
  static const double xxxl = 32;
}

// Corner radius scale
final class AppRadius {
  AppRadius._();
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double pill = 100;
}
