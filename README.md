# CampusPilot

CampusPilot is an offline-first Flutter app for university students. It keeps
deadlines, timetable and study documents on one device. There are no
accounts, no network calls and no analytics — everything works in airplane
mode and survives an app restart. Attendance and grade tracking are not part
of this simplified release.

## Features

- **Today** — overdue, due-today and next-7-days task groups, a header with
  the local date and a heavy-workload warning.
- **Courses** — name, code, credit hours and semester; archive, delete and
  copy courses into a new semester. Each course has a Files tab.
- **Tasks** — quick add with only three required fields, full editor, filters
  and search, completed view with restore, delete with 10-second undo. Due
  times are shown in 12-hour format (for example `6:30 PM`).
- **Reminders** — day-before reminder at a configurable time, an extra
  two-days-before reminder for quizzes and exams, an in-app reminder list and
  a banner when notification permission is denied.
- **Timetable** — one uploaded picture of your weekly schedule, shown with
  pinch-to-zoom. Stored only on the device.
- **Exams** — exam task, topic checklist with revision progress and countdown.
- **Course files** — nested folders per course for lecture notes, labs and
  assignments. Files are picked from the device and stored locally; metadata
  lives in the database. Tap a file to open it in the system's app chooser
  (viewer selected from the file type), or use share/delete.
- **Backup** — share one JSON file plus a tasks CSV file; import replaces
  all data after confirmation.

## Requirements

- Flutter stable (Dart 3) with Android SDK installed.
- An Android device or emulator for manual testing. iOS builds should work but
  are not the primary target.

## Install and run

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter run
```

The first launch creates an active semester ("My Semester") automatically and
shows three skippable onboarding screens.

## Run in Chrome (web)

Web support is available for UI testing. It uses a sql.js-backed drift database
stored in browser local storage; native notifications are disabled (the in-app
reminder list still works).

```bash
flutter run -d chrome
```

If debug mode stalls at `Waiting for connection from debug service on Chrome`,
use release mode instead (hot reload is unavailable, but the UI is identical):

```bash
flutter run -d chrome --release
```

`web/sql-wasm.js` and `web/sql-wasm.wasm` are bundled locally, so no internet
connection is needed after the app is served. Data persists across page reloads
but is per-browser (not shared with the Android app).

## Test

```bash
flutter analyze
flutter test
flutter test --coverage
```

Logic tests live in `test/domain/` (pure Dart, injected clock), repository
tests in `test/data/` (in-memory drift) and widget tests in `test/`. The
domain layer must stay above 80% line coverage.

## Build an Android release APK

```bash
flutter clean
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter build apk --release
```

The APK is written to `build/app/outputs/flutter-apk/app-release.apk`.
The release manifest declares no `INTERNET` permission.

Backups use schema version 3. Folder and file metadata is included so a restore
keeps the document library; the file bytes stay on the device and are not part
of the JSON. Older backups (version 1 or 2, including ones from builds that
contained grades or attendance) cannot be imported.

### Timetable

For now the Timetable tab is intentionally simple: tap **Add picture** to pick
an image (photo or screenshot) of your schedule. It is stored in the same
device-local storage as course documents. You can zoom the image, replace it,
or remove it with confirmation. The earlier class-slot editor and campus-update
screens have been removed from the UI.

### Course documents

Open a course, switch to the **Files** tab, and use **New folder** or **Add
file**. Folders can be nested; tap one to go inside. Files stay in the app's
documents directory on Android/iOS (browser localStorage on web) and are never
uploaded. Deleting a folder removes every file inside it. Folder and file
metadata is included in backups; the bytes themselves are device-local and are
not part of the JSON backup.

For broader browsing, choose **Browse a folder** under **Add file**. Android
opens a Storage Access Framework folder picker (Download, Documents, Pictures,
etc.). The app remembers that folder, lets you navigate it, select multiple
files and import them. Access is limited to the folder you grant; the app does
not request `MANAGE_EXTERNAL_STORAGE` and cannot read other apps' private data.

If the system picker is broken on a device, **Add file → Device files** opens an
optional in-app browser. It requests Android "All files access" (`permission_handler`),
shows Download/Documents/Pictures/DCIM/Music/Movies roots from `Environment`,
and lets you multi-select files. This permission is for sideloaded/student use;
a Google Play release would need a policy justification. The app still cannot
read other apps' private data or `Android/data`.

## Project layout

- `lib/domain/` — pure Dart models, rules, calculators and repository
  interfaces. Never imports Flutter, drift or plugins.
- `lib/data/` — drift tables, mappers and repository implementations.
- `lib/presentation/` — Riverpod providers, routing, screens and widgets.
  All user-visible strings live in `lib/presentation/strings.dart`.
- `lib/notifications/` — platform notification adapters.

See `SPEC.md`, `ARCHITECTURE.md`, `TESTING.md` and `TASKS.md` for the full
product specification and verification status.
