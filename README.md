# Notice 101 — 10 Minute School Student Notice Board

A calm, scannable single-screen notice board built with Flutter & Dart 3 for **10 Minute School** students. Unread notices stand out without relying on colour alone, tapping expands a notice in place and marks it read optimistically, and failed saves roll back kindly with a `RETRY` snackbar.

## How to Run

```bash
flutter pub get
dart run build_runner build
flutter run
```

Format, analyze, and run tests:

```bash
dart format lib test
flutter analyze
flutter test
```

## Key Decisions

- **Feature-first Clean Architecture (`features/<name>/{data,domain,presentation}`):** Presentation screens (`notification_screen.dart`, `setting_screen.dart`) never import the `data` layer. `main.dart` acts as the composition root and injects `NoticeRepository` and `ThemeRepository` via Riverpod provider overrides.
- **Colors, Assets & Typography (`flutter_gen` + `AppColors`):** Every colour token lives in `assets/colors/colors.xml` (palette `#0891B2`, `#E6F6FA`, `#0F2530`, `#E5484D`, plus 10 Minute School brand `#E11D48` and dark-mode neutrals), generated into `AppColors` (`lib/gen/colors.gen.dart`) and mapped to light/dark semantic palettes via `AppPalette` (`ThemeExtension`) and `TextFontStyle`.
- **Mock API via Dio `HttpClientAdapter` (`NoticeMockAdapter`):** Serves `assets/json/notices.json` (12 bilingual English/Bangla notices) over `GET /notices`, `GET /notices?filter=unread`, `POST /notices/{id}/read`, `POST /notices/{id}/unread`, and `POST /notices/read-all`. Uses a **5-second load delay** (`kMockLoadDelay`) so shimmer skeletons are clearly visible, keeps read flags in memory, and persists them in `GetStorage` across app restarts.
- **Non-colour Unread Cues:** Unread cards combine a structural left accent bar, bold (`w700`) typography, crisp border, and an explicit `"New"` / `"নতুন"` pill badge; read items fade back with lighter weight and muted contrast.
- **Full Localization (`easy_localization`):** Zero hard-coded user strings; instant runtime toggle between English and বাংলা (`Hind Siliguri` font bundled offline) including localized Bangla digits.

## Verifying States & Rollback

1. **Loading State (5s Shimmer):** Launch the app or pull to refresh — shimmer skeletons remain visible for 5 seconds.
2. **Empty State:** Open **Settings → Empty API response** and pull to refresh on Notices (or comment out `notices` in `NoticeMockAdapter`), or switch to the **Unread** chip after marking all read to see *"You're all caught up"*.
3. **Error State:** Turn off Wi-Fi/mobile data (checked via `connectivity_plus`) or toggle **Settings → Fail next load**, then refresh to see the error view and recover with **Retry**.
4. **Optimistic Save & Rollback:** Toggle **Settings → Fail next save**, then tap an unread notice or **Mark all read** — the badge updates immediately, then rolls back kindly after ~600ms with a floating `RETRY` snackbar (no raw error).

## What Would Come Next With More Time

- Deep-link opening & inline PDF/video preview for notice attachments (`url_launcher` / in-app viewer).
- Push notification integration (FCM) syncing incoming notices directly into `NoticesController`.
- Comprehensive golden widget tests across light/dark themes and English/Bangla locales.
