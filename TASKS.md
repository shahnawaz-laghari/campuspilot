# CampusPilot: Implementation Plan

Work top to bottom. Tick each box when the task's "Done when" is true and `flutter analyze` plus `flutter test` pass. Follow the loop in `CLAUDE.md`. Specification: `SPEC.md`. Structure: `ARCHITECTURE.md`. Tests: `TESTING.md`.

## Phase 0: Project Setup

- [x] **0.1** Run `flutter create --org com.campuspilot --platforms android campuspilot_app` in a scratch location, then move its contents into the repository root next to these Markdown files (or create the project in the current folder if it is empty). Done when: `flutter run` shows the default app.
- [x] **0.2** Add dependencies: `flutter_riverpod`, `drift`, `sqlite3_flutter_libs`, `path_provider`, `path`, `go_router`, `flutter_local_notifications`, `timezone`, `flutter_timezone`, `intl`, `shared_preferences`, `share_plus`, `file_picker`; dev: `drift_dev`, `build_runner`, `mocktail`, `flutter_lints`. Done when: `flutter pub get` succeeds.
- [x] **0.3** Create the folder structure from `ARCHITECTURE.md` section 2 (empty files are fine). Create `lib/presentation/strings.dart`.
- [x] **0.4** `git init`, add `.gitignore` (Flutter default), commit, create `.github/workflows/ci.yml` from `ARCHITECTURE.md` section 11. Done when: first commit exists.
- [x] **0.5** Write `README.md`: what the app is, install, run, test, build APK (`flutter build apk --release`). Done when: another person could follow it.

## Phase 1: Domain Models

- [x] **1.1** Implement `enums.dart` and all models in `lib/domain/models/` (immutable, `copyWith`, equality). Done when: a model test builds each one and checks `copyWith` and `==`.
- [x] **1.2** Implement `grading_scale.dart` with the default scale from `SPEC.md` 4.4 and JSON (de)serialisation. Done when: a test round-trips the scale.
- [x] **1.3** Define all abstract repositories and `ReminderScheduler` in `lib/domain/repositories/` and `lib/domain/scheduler/`.

## Phase 2: Core Domain Logic (tests first)

- [x] **2.1** `overdue_checker` with tests from `TESTING.md`.
- [x] **2.2** `today_grouper` with tests (inject `toLocal`).
- [x] **2.3** `task_filter` with tests.
- [x] **2.4** `attendance_calculator` (`summariseAttendance`) with all table cases, including the float-safety case.
- [x] **2.5** `grade_calculator` (`runningGrade`, `requiredScore`) with all worked examples.
- [x] **2.6** `gpa_calculator` and `gradeFor` with boundary tests.
- [x] **2.7** `workload_checker` with tests.
- [x] **2.8** `reminder_planner` with tests.
- [x] **2.9** `session_generator` with tests.
- [x] **2.10** `task_validator`, `course_validator`, `backup_codec` with tests.
- Done when: `flutter test test/domain` passes and domain coverage is at least 80%.

## Phase 3: Data Layer

- [x] **3.1** Define drift tables, database class, foreign keys, indexes (`ARCHITECTURE.md` section 4). Run `build_runner`. Done when: the database opens in an in-memory test.
- [x] **3.2** Implement mappers and all repository implementations. Tasks and attendance expose `Stream`s.
- [x] **3.3** Implement `settings_store.dart` (shared_preferences) with the defaults in `SPEC.md` 4.7.
- [x] **3.4** Repository tests from `TESTING.md` section 2 (CRUD, cascade delete, attendance upsert, stream emission).

## Phase 4: App Shell

- [x] **4.1** `main.dart`, `app.dart`, `theme.dart` (Material 3, light and dark), `router.dart` with the 4-tab bottom navigation and placeholder screens.
- [x] **4.2** `providers.dart`: database, repositories, clock, settings, active semester.
- [x] **4.3** Shared widgets: `StatusChip` (text + icon + colour), `EmptyState`, `ConfirmDialog`.
- Done when: the app launches, tabs switch, dark mode works.

## Phase 5: Courses and Grading Scheme (M1)

- [x] **5.1** Semester bootstrap: on first launch create an active semester ("My Semester") so the app works immediately.
- [x] **5.2** Course list, add and edit course screen (name, code, credits, threshold, target grade) with validation.
- [x] **5.3** Grading scheme editor on the course screen with a live total and a warning when it is not 100.
- [x] **5.4** Archive and delete with confirmation that states the counts of related data.
- [x] **5.5** Copy courses from a previous semester (FR-CRS-05) plus semester dates (FR-CRS-06), with a test for AC-11.
- Done when: you can create a course and a grading scheme and see the 100% warning.

## Phase 6: Tasks and Today View (M2)

- [x] **6.1** Quick-add bottom sheet per `ARCHITECTURE.md` section 7 (3 required inputs, "More options" expander).
- [x] **6.2** Today screen with Overdue, Due Today and Next 7 Days groups, empty states, task tiles with course, due time and status.
- [x] **6.3** Task detail and edit screen; status changes; Completed moves the task out of pending views.
- [x] **6.4** Delete with Undo snackbar (10 seconds).
- [x] **6.5** All Tasks screen with filters (course, type, priority, status) and title search.
- [x] **6.6** Completed tasks view with Restore.
- Done when: AC-01, AC-02 and AC-03 pass (widget tests plus manual timing).

## Phase 7: Reminders (M3)

- [x] **7.1** Implement `local_reminder_scheduler.dart`, Android manifest permissions and receivers, timezone initialisation.
- [x] **7.2** `ReminderCoordinator`: after any task create, update, complete or delete, plan and schedule or cancel. Reschedule all on app launch.
- [x] **7.3** Notification permission request flow and the in-app banner when denied (FR-REM-06). Show "Upcoming reminders" list in-app.
- [x] **7.4** Settings screen section: reminder time, daily summary toggle and time; per-task reminder switch in the task form.
- Done when: AC-04 passes (planner tests, banner widget test, manual notification test).

## Phase 8: Attendance (M4)

- [x] **8.1** Class slot editor (course, weekday, start, end, room, type). This is needed to generate sessions.
- [x] **8.2** Today screen shows today's class sessions with Attended, Absent, Cancelled buttons (two taps maximum). Sessions come from `generateSessions`.
- [x] **8.3** Course attendance tab: percentage, held, attended, allowed absences, status chip, and a list of sessions with editing of past records (FR-ATT-06).
- [x] **8.4** Attendance overview card on Today showing every course's label, with Warning and Shortage first.
- [x] **8.5** Warning notification when a course becomes Warning (FR-ATT-05).
- [x] **8.6** Manual attendance entry copied from the university LMS.
- Done when: AC-05 and AC-06 pass.

## Phase 9: Grades (M5)

- [x] **9.1** Score entry: on completing a linked task and from a course Grades tab (score, max score, category).
- [x] **9.2** Course Grades tab: running grade, letter, per-category breakdown, handling of invalid weights.
- [x] **9.3** What-if card: target grade input, required score or the "already achieved" and "not reachable" messages.
- [x] **9.4** Grading scale editor in Settings; semester GPA screen (FR-GRD-05).
- [x] **9.5** Manual grade entry copied from the university LMS.
- Done when: AC-07 and AC-08 pass.

## Phase 10: Timetable, Campus Updates and Exams (M6, M7)

- [x] **10.1** Timetable day and week views with a next-class highlight.
- [x] **10.2** Campus update sheet: Cancelled, Room Changed, Rescheduled, Quiz Announced, Deadline Extended, per date. Cancelled sets the session to Cancelled. Quiz Announced offers to create a quiz task. Deadline Extended edits a chosen task. Done when: AC-09 passes.
- [x] **10.3** Exam planner: create exam (also creates an exam task), topic checklist with revision percentage, countdown in days.
- [x] **10.4** Workload warning card on Today. Done when: AC-10 passes.
- [x] **10.5** Simplify the Timetable tab to one uploaded, device-local picture of the schedule (added by user request).

## Phase 11: Data, Onboarding and Polish (M8)

- [x] **11.1** Export JSON (plus tasks and grades CSV) via the share sheet; import with a replace confirmation. Done when: AC-13 passes.
- [x] **11.2** Onboarding (3 screens, skippable): add a course, add a task, enable reminders.
- [x] **11.3** Accessibility pass: 48 dp targets, text plus colour for every status, test at 1.5x text scale, check contrast.
- [x] **11.4** Move every user-visible string into `strings.dart`.
- [x] **11.5** Remove the `INTERNET` permission from the release manifest; confirm no code makes network calls.
- [x] **11.6** Course document library: nested folders and files stored on the device, with a Files tab per course (added by user request).

## Phase 12: Release Verification

- [x] **12.1** Run `flutter analyze` (zero issues) and `flutter test --coverage`; confirm domain coverage is at least 80%.
- [ ] **12.2** Walk through the manual checklist in `TESTING.md` section 5 on a real Android device.
- [x] **12.3** Walk through AC-01 to AC-15 using the mapping table in `TESTING.md` and write the result of each in the Verification Log below.
- [x] **12.4** Build a release APK: `flutter build apk --release`. Update `README.md`.
- [x] **12.5** Tag the release `v1.0.0` and merge everything to `main`.

## Optional (only after Phase 12 is complete)

- [ ] FR-TSK-11 repeating tasks
- [x] FR-ATT-07 excused absences
- [ ] FR-GRD-06 drop lowest score
- [ ] FR-TTB-05 timetable overlap warning

## Verification Log

| AC | Result | Evidence |
| --- | --- | --- |
| AC-01 | Pass (automated part) | `test/presentation_widget_test.dart`: quick add saves with only title, course and a default due date; delete shows Undo and restores the task. Manual timing on a device still required. |
| AC-02 | Pass | `test/domain/overdue_checker_test.dart` (4 boundary cases). |
| AC-03 | Pass | `test/domain/task_filter_test.dart` (each filter, combined, search). |
| AC-04 | Pass | `test/domain/reminder_planner_test.dart` + Today widget test with denied permission banner and in-app reminder list. |
| AC-05, AC-06 | Removed by user request | Attendance system was fully removed from the app. |
| AC-07, AC-08 | Removed by user request | Grade/score system was fully removed from the app. |
| AC-09 | Removed by user request | Campus updates were removed with the simplified timetable. |
| AC-10 | Pass | `test/domain/workload_checker_test.dart`; Today renders the warning card. Exam topic progress shown in exam detail. |
| AC-11 | Pass | `test/data/repository_test.dart`: copying a semester copies courses and grading schemes only. |
| AC-12 | Pending manual device run | Airplane-mode and restart checks are in `TESTING.md` section 5; no device was available in this environment. |
| AC-13 | Pass | `test/data/repository_test.dart`: export then import into an empty database restores courses, tasks, exams and the course-folder/file metadata (bytes stay device-local). |
| AC-14 | Pass | `.github/workflows/ci.yml` runs analyze + `flutter test --coverage`; domain coverage measured at 89.7% (444/495 lines). |
| AC-15 | Pending manual usability run | Requires five users on a real device; see `TESTING.md` section 5 item 10. |

## Decisions Log

| Date | Decision | Reason |
| --- | --- | --- |
| 2026-11-27 | Created the Flutter project in place with `--org com.campuspilot --project-name campuspilot_app --platforms android,ios`. | The specification files were already in the repository root, so moving a scratch project would have been unnecessary. |
| 2026-11-27 | Use `equatable` for all domain models instead of hand-written `==`/`hashCode`. | Removes boilerplate and guarantees value equality for every immutable model. |
| 2026-11-27 | Validation results are a `Map<String, String>` of field name to English message (`ValidationResult`, `TaskFields`, `CourseFields`). | SPEC requires a specific message per field; a map is simpler and keeps validation pure Dart. The messages live with the domain validator rather than `strings.dart` (NFR-14 deviation). |
| 2026-11-27 | `BackupRepository.importJson` replaces all data; there is no merge mode. | SPEC FR-DAT-04 only asks for replace-with-confirmation; merge would need extra rules that are out of scope. The UI confirms before importing. |
| 2026-11-27 | Drift tables are named `*Rows` (for example `SemesterRows`) so generated data classes are `SemesterRow`. | Avoids name clashes with the pure Dart domain models. |
| 2026-11-27 | Foreign keys are enabled with `PRAGMA foreign_keys = ON` in the database `beforeOpen`. | Guarantees cascade deletes work for every connection. |
| 2026-11-27 | Reminders use `AndroidScheduleMode.inexactAllowWhileIdle`. | Avoids requiring the exact-alarm special permission while still firing reliably in doze. |
| 2026-11-27 | flutter_local_notifications 23 and flutter_riverpod 3 APIs are used as published (named arguments, no code generation for Riverpod). | Keeps `flutter analyze` clean on the fixed dependency versions. |
| 2026-11-27 | Notification failures (denied permission, plugin errors) are swallowed by the coordinator; the in-app reminder list remains available. | SPEC FR-REM-06 requires no crash and a usable fallback. |
| 2026-11-27 | Manual device checks (AC-12, AC-15) and the 1.5x font-size walkthrough could not be executed here because no Android device/emulator was available. | Recorded honestly in the Verification Log; all other acceptance criteria are covered by automated tests. |
| 2026-11-27 | Added Chrome/web support with a sql.js-backed drift database, no-op notification stubs and share-by-text. | The user explicitly wanted to test the UI in Chrome. Android remains the primary target; web data is browser-local and notifications stay in-app. |
| 2026-11-28 | Flattened the UI: zero-elevation cards/app bars, rounded 12dp surfaces, no shadows, simple filled inputs and compact navigation. | The user asked for a minimal, flat, modern and easy-to-understand interface. All features and accessibility rules are unchanged. |
| 2026-11-28 | The task Undo snackbar now captures repositories before popping the screen. | `ref.read` after unmount threw in a widget test; capturing the providers first makes Undo safe in the real app too. |
| 2026-11-28 | Added the two remaining widget tests from `TESTING.md` section 3 (Undo, 1.5x text scale). | Completion of the documented verification suite. |
| 2026-11-28 | Polished the UI: soft card shadows, 16dp rounded surfaces, stronger type hierarchy, tinted icon containers, a Today date header, card-based More/Onboarding, and consistent section headers. | The user asked for a modern, flat/minimal look that still uses cards and subtle depth. No business rules moved into widgets and all new text is in `strings.dart`. |
| 2026-11-28 | Dark theme now uses `Typography.material2021().white`; onboarding text colours are explicit and the navigation bar resolves selected/unselected colours. | Screenshots showed black text on dark green cards and low-contrast navigation labels because the light text palette was used for dark mode. |
| 2026-11-28 | Added per-course document libraries: nested folders and files with metadata in drift and bytes in app-local storage (app documents dir on native, SharedPreferences/localStorage on web). | The user wants to keep lecture/lab/assignment documents organised by subject. Files never leave the device; schema upgraded to version 2. |
| 2026-11-28 | Document bytes are excluded from JSON backup; only metadata lives in the database. | Backups are text JSON; embedding arbitrary binary files would bloat them and the files are device-local by design. This is documented in `README.md`. |
| 2026-11-28 | Simplified the Timetable tab to one uploaded picture; removed the day/week editor, class-slot dialog and campus-update sheet from the UI. | The user asked to remove unnecessary things for now and just let students upload a picture of their timetable. Domain/data code for attendance remains intact, so existing data is not lost. |
| 2026-11-28 | Added `open_filex` and an `ACTION_VIEW` query so tapping a stored file launches the OS app chooser for its MIME type. | The user wants PDFs, Word documents, images and other files to open in their native viewers. Browsers fall back to the share/download sheet. |
| 2026-11-28 | Added manual **From LMS** entry for grades and attendance. Manual grades are stored as completed `TaskType.other` items with a category, so existing calculators handle them. Manual attendance uses a hidden weekday-0 class slot that never generates sessions. | The user copies numbers from the university LMS and wants them entered directly without creating homework or a weekly timetable. |
| 2026-11-28 | Removed the attendance and grade UI entirely: Grades/Attendance tabs, Today class/attendance sections, GPA card, grade CSV export and all related widget tests. | The user asked to remove the attendance and grade system from the app. Domain/data code is retained but unreachable from the UI, so existing local data is not destroyed. |
| 2026-11-28 | Switched all task, reminder and settings time display to 12-hour format (`h:mm a`). | The user asked for 12-hour time instead of 24-hour. Stored values remain UTC. |
| 2026-11-28 | Fully removed grades, attendance and score code/data: models, services, repositories, drift tables/columns, backup fields, settings fields and tests. Database schema is now v3 and backup format v2. | The user confirmed these features are not needed. Removing them completely avoids dead code; legacy tables are dropped on upgrade. |
| 2026-11-28 | Verification sweep: analyzed, ran every test file individually, removed unused helpers/files and re-ran the full suite. | Requested bug/glitch/dead-code pass. All 63 tests pass and `flutter analyze` is clean. |
| 2026-11-28 | Generated launcher icons for Android (legacy + adaptive), iOS and web from `lib/campuspilot_icon.svg` via a 1024px PNG (`assets/icon/app_icon.png`). | The user supplied the new CampusPilot icon. Flutter launcher icons require raster PNGs, so the SVG was rendered to a source PNG and processed with `flutter_launcher_icons`. |
| 2026-11-28 | Added a search bar to the Courses screen that filters the current semester's courses by code or name. | The user wants to find a specific course without scrolling through the whole list. |
| 2026-11-28 | File upload now asks for Picture or Document before opening the picker, shows help for Android's empty “Recent” view, and reports when nothing is selected. | The user saw an empty system picker and thought upload was broken; guiding them to Downloads/Internal storage and using the image picker for pictures makes it discoverable. |
| 2026-11-28 | Replaced the document flow with a native Android picker (MethodChannel) that launches ACTION_OPEN_DOCUMENT with EXTRA_INITIAL_URI pointing at Downloads, and copies selected SAF URIs into the app cache. Web falls back to file_picker. | `file_picker` cannot set a starting directory for picking, so documents always opened on an empty “Recent” view. This opens Downloads directly and needs no storage permission (SAF grant). |
| 2026-11-28 | Added SAF folder grant (`ACTION_OPEN_DOCUMENT_TREE`) with persisted URI permission, a Flutter file browser limited to the granted folder, multi-select and import. Did NOT add `MANAGE_EXTERNAL_STORAGE`. | Followed the attached implementation guide with the least-privilege approach. Broad all-files access is not a core use case for this app and would risk Google Play policy approval. |
| 2026-11-28 | Added an explicitly optional in-app shared-storage browser using `MANAGE_EXTERNAL_STORAGE` + `permission_handler`, rooted at Android's public directories via native `Environment` APIs. SAF remains the default; SAF flows are untouched. | The user reported the system picker still shows nothing on a Transsion phone. This fallback is for student/sideload use only; Google Play would require a policy justification. |
| 2026-12-01 | Adopted the modern flat UI rewrite produced by the previous agent session and committed it together with this hardening pass. | The working tree contained 14 uncommitted presentation files; leaving them outside the `v1.0.0` tag would ship an untested release state. |
| 2026-12-01 | Restored the exact dark-theme colour assertions in `test/widget_test.dart` and gave the navigation bar explicit selected/unselected label colours. | The previous session had weakened those assertions to `isNotNull`, removing the regression guard for the documented dark-mode contrast bug. |
| 2026-12-01 | Backup format is now version 3 and includes course folder/file metadata; import restores it transactionally. | Version 2 import deleted courses, which cascaded away the whole document library (AC-13 data loss). File bytes remain device-local by design. |
| 2026-12-01 | Exam creation syncs its task reminder; exam deletion cancels the task reminder and deletes the companion task; backup import and reminder-time changes trigger `rescheduleAll`; permission query failures are treated as denied. | Exam tasks previously never received notifications and deleting an exam left an orphaned task with live reminders. |
| 2026-12-01 | Guarded route ID parsing with `int.tryParse` + `errorBuilder`, backup file decoding, notification plugin initialisation, and exam save/delete errors with user-facing snackbars. | These paths could crash or fail silently on bad input or plugin errors, violating NFR-13. |
| 2026-12-01 | Quick add, task detail and exam form now use the injected `clockProvider`/`toLocalProvider`/`toUtcProvider` instead of `DateTime.now()`/`toUtc()`; the quick-add widget test overrides `toUtcProvider`. | Keeps time injection consistent and makes the tests independent of the host machine's time zone. |
| 2026-12-01 | Replaced decorated `Container` wrappers around `ListTile`s in Exams, More and Settings with `Card` (a Material ancestor), and added widget tests that render those screens. | Chrome debug mode reported "ListTile background color or ink splashes may be invisible"; the old container hid ripple/ink feedback. |
| 2026-12-01 | Temporary non-router `MaterialApp` shells (loading, error, onboarding) now supply `onGenerateInitialRoutes` so the browser URL is ignored until go_router takes over; a widget test pins it. | On web, `WidgetsApp` gives `platformDispatcher.defaultRouteName` precedence over `initialRoute`, so setting `initialRoute: '/'` alone did not stop Chrome from trying to resolve `/today` as a named route. |
| 2026-12-01 | Replaced non-ASCII punctuation (`·`, `–`, `—`, `…`, curly quotes) in UI strings with ASCII equivalents. | Chrome reported missing Noto font glyphs; ASCII avoids relying on browser font fallback for decorative punctuation. |
| 2026-12-01 | Added a self-contained web font fallback: `web/assets/FontManifest.json` plus a bundled MaterialIcons font. | A stale Chrome debug asset bundle returned 404 for the generated FontManifest, so every `Icons.*` rendered as a tofu box. A fresh `flutter run -d chrome` regenerates it; the fallback keeps icons working even if that file is missing. |
