# Notice 101 - 10 Minute School Notice Board

Notice 101 is a simple and clean student notice board app built with Flutter and Dart 3 for **10 Minute School**.

Students can quickly scan their class, exam, and general updates on one screen. Unread notices are easy to spot even without color. Tapping a card opens the full message right in place and marks it as read right away. If saving fails, the app smoothly puts the unread state back and shows a friendly `RETRY` message.

---

## How to Run

Make sure you have the latest stable Flutter SDK installed, then run:

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter run
```

To format the code, check for lint issues, and run tests:

```bash
dart format lib test
flutter analyze
flutter test
```

---

## Key Decisions

- **Clean feature folders (`features/<name>/{data,domain,presentation}`):** Each feature is split into `data`, `domain`, and `presentation`. UI screens never import anything from the `data` folder. Instead, `main.dart` connects the repositories using Riverpod provider overrides.
- **Mock API inside Dio (`NoticeMockAdapter`):** Rather than fake delays inside UI widgets, all requests go through Dio using a custom `HttpClientAdapter`. It reads the 12 English and Bangla notices from `assets/json/notices.json` and handles `GET /notices`, `POST /notices/{id}/read`, `POST /notices/{id}/unread`, and `POST /notices/read-all`. Read status stays in memory during the session and is also saved locally with `GetStorage` so it survives app restarts.
- **5-second shimmer loading:** The mock `GET /notices` call waits 5 seconds before returning data so the shimmer skeleton cards are easy to see and review.
- **Clear unread design (not just color):** Unread cards use a left accent bar, bold title text, a clear border, and a `"New"` / `"নতুন"` badge. Once read, the card softens into normal text weight and lighter contrast.
- **Theme, colors, and assets (`flutter_gen`):** All colors live in `assets/colors/colors.xml` (using `#0891B2`, `#E6F6FA`, `#0F2530`, `#E5484D`, plus 10 Minute School brand colors) and are generated into `AppColors`. Both Light and Dark modes work out of the box. English uses `Poppins` and Bangla uses `Hind Siliguri`.
- **English and Bangla support (`easy_localization`):** There is no hard-coded user text in the UI. Switching between English and বাংলা updates the whole app right away, including Bangla numbers.
- **Deterministic debug switches:** There are no random errors. In the **Settings** tab, simple one-time switches let you trigger a load failure, a save failure, or an empty list on the very next request, plus a button to reset all notices back to their default unread state.

---

## How to Test the App States

1. **Loading (Shimmer):** Open the app or pull down on the notice list to see the 5-second shimmer loading cards.
2. **Error State:** Go to **Settings -> Fail next load**, turn it on, and switch back to the **Notices** tab. After loading, you will see *"Couldn't load notices"* with a **Retry** button. Turning off Wi-Fi/data also shows this screen.
3. **Empty State:** Go to **Settings -> Empty API response**, turn it on, and go back to **Notices** to see *"No notices yet"*. You can also tap **Mark all read** and select the **Unread** filter chip to see *"You're all caught up"*.
4. **Save Failed & Rollback:** Go to **Settings -> Fail next save**, turn it on, then go back and tap any unread notice (or **Mark all read**). It marks as read right away, then rolls back after a short moment and shows a `RETRY` snackbar without any raw error text.
5. **Swipe Read / Unread:** Swipe any notice card to toggle read or unread, with an `UNDO` option in the snackbar.

---

## What I Cut

To keep the app focused, fast, and clean within the scope of a single-screen notice board, I left out a few extras:

- **In-app attachment viewer / browser launch:** Notices with a file or link show an attachment chip, and tapping it shows a clean preview message instead of downloading files or opening an external browser/PDF viewer.
- **Keyword search bar:** With 12 notices and quick category chips (`All`, `Unread`, `Exams`, `Classes`, `General`), a full text search bar added extra visual noise without much benefit.
- **Separate notice detail page:** Following the brief, notices open and close smoothly in place on the same list instead of pushing a new route.
- **Full offline queue sync:** Read state is saved locally, and failed saves roll back cleanly with `RETRY`, rather than running a background retry queue.

---

## What I Would Do With More Time

- **Open attachments directly:** Open PDF routines in an in-app PDF viewer and open class links safely with `url_launcher`.
- **Push notifications:** Connect Firebase Cloud Messaging (FCM) so new class or exam alerts arrive in real time and open the matching notice card.
- **Pagination and caching:** Support cursor-based pagination and full local caching (Drift or SQLite) for hundreds of older student notices.
- **More widget and golden tests:** Add widget tests for light/dark themes, English/Bangla layouts, swipe undo, and screen-reader accessibility labels.

---

## Screenshots & Screen Recording

### Screen Recording

- [Watch App Screen Recording (.mov)](screenshot_and_video/Screen%20Recording%202026-12-12%20at%2010.45.42%E2%80%AFAM.mov)

### App Screenshots

| Shimmer Loading | Notices List (Unread & Read) | Expanded Notice in Place |
| :---: | :---: | :---: |
| <img src="screenshot_and_video/Simulator%20Screenshot%20-%20iPhone%2016e%20-%202026-12-12%20at%2010.43.09.png" width="250" alt="Shimmer Loading" /> | <img src="screenshot_and_video/Simulator%20Screenshot%20-%20iPhone%2016e%20-%202026-12-12%20at%2010.43.14.png" width="250" alt="Notices List" /> | <img src="screenshot_and_video/Simulator%20Screenshot%20-%20iPhone%2016e%20-%202026-12-12%20at%2010.44.08.png" width="250" alt="Expanded Notice" /> |

| Expanded PDF Attachment | Settings (Language & Theme) | Settings (Debug Switches) |
| :---: | :---: | :---: |
| <img src="screenshot_and_video/Simulator%20Screenshot%20-%20iPhone%2016e%20-%202026-12-12%20at%2010.44.14.png" width="250" alt="Expanded PDF Attachment" /> | <img src="screenshot_and_video/Simulator%20Screenshot%20-%20iPhone%2016e%20-%202026-12-12%20at%2010.43.57.png" width="250" alt="Settings Preferences" /> | <img src="screenshot_and_video/Simulator%20Screenshot%20-%20iPhone%2016e%20-%202026-12-12%20at%2010.44.01.png" width="250" alt="Settings Debug Switches" /> |

---

## AI Usage Log

All prompts used during development are also saved in [PROMPTS.md](PROMPTS.md):

1. **Prompt 1:** *"Keep the existing folder structure exactly as it is without making any structural changes. Design the loading screen using the logo image from the `assets/images` folder, and implement the app navigation in `welcome_screen.dart` and `navigation_screen.dart` with a two-tab bottom navigation bar for Notifications and Settings."*
2. **Prompt 2:** *"Design and implement a functional Settings screen with Light, Dark, and System theme switching. Add Flutter Switch controls to simulate empty API responses, failed loads, and failed save states so all error, empty, and rollback screens can be tested easily."*
3. **Prompt 3:** *"Design the Notification screen and connect it with the mock notice data. Add working filter chips for All, Unread, Exams, Classes, and General, and make sure notice expansion, read/unread updates, and filtering work accurately."*
4. **Prompt 4:** *"Implement full runtime language switching between Bangla and English across the entire application."*
