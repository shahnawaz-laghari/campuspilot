# CampusPilot: Agent Instructions

You are building **CampusPilot**, an offline-first Flutter app that helps university students manage deadlines, attendance, grades, timetable and exams. Build it completely, from an empty folder to a tested Release 1, by following these files.

## Read These First, In Order

1. `CLAUDE.md` (this file): rules and workflow.
2. `SPEC.md`: what to build (problems, requirements, business rules, formulas).
3. `ARCHITECTURE.md`: how to structure it (layers, folders, schema, interfaces).
4. `TESTING.md`: the tests that must exist, with worked examples.
5. `TASKS.md`: the ordered implementation plan. **This is your checklist.**

## Product in One Paragraph

One student, one device, no accounts, no internet needed. The student sets up courses with grading weights, adds tasks in about ten seconds, marks attendance in two taps, and sees on one "Today" screen what is overdue, what is due soon, and whether any course is close to an attendance shortage. A grade calculator tells them the score needed on the final to reach a target.

## Tech Stack (fixed, do not substitute)

| Concern | Choice |
| --- | --- |
| Framework | Flutter (latest stable), Dart 3, Material 3 |
| Target platform | Android first. Code must not break iOS, but do not spend time on it. |
| State management | `flutter_riverpod` (plain `Notifier` / `AsyncNotifier` / `StreamProvider`, **no code generation for Riverpod**) |
| Database | `drift` with `sqlite3_flutter_libs` (code generation via `build_runner`) |
| Navigation | `go_router` |
| Notifications | `flutter_local_notifications`, `timezone`, `flutter_timezone` |
| Settings | `shared_preferences` |
| Dates | `intl` |
| Export / import | `share_plus`, `file_picker`, `path_provider` |
| Testing | `flutter_test`, `mocktail` |
| Lint | `flutter_lints` (keep `flutter analyze` at zero issues) |

## Non-Negotiable Rules

1. **Layering.** `lib/domain/` is pure Dart. It must **never** import `package:flutter`, `drift`, or any plugin. All rules and calculations live there. UI widgets contain **no** business rules (no overdue checks, attendance maths, or grade maths in widgets).
2. **Time is injected.** Domain code receives `now` (or a `Clock`) as a parameter. Never call `DateTime.now()` inside domain logic. This makes overdue and reminder logic testable.
3. **Store UTC, show local.** Persist all date-times as UTC. Convert to local only in the presentation layer. Compare "same day" using the **local** date.
4. **Repositories are interfaces.** The domain layer defines abstract repositories. `data/` implements them with drift. The UI talks to providers, providers talk to services and repositories.
5. **No scope creep.** Implement only what `SPEC.md` lists. Items marked Out of Scope (accounts, cloud sync, group projects, portal import, AI features, calendar sync) must not be built.
6. **Configurable, not hard-coded.** Attendance threshold, grading scale, reminder time and workload window are settings or per-course fields, with the defaults given in `SPEC.md`.
7. **Never crash on bad input.** Empty states, zero held sessions, denied notification permission, weights not summing to 100: each has a defined behaviour in `SPEC.md`. Follow it.
8. **Accessibility.** Status is always shown with text as well as colour. Tap targets are at least 48 by 48 dp. Text scales with system font size.
9. **Privacy.** No analytics, no network calls, no third-party SDKs that transmit data. The app declares no `INTERNET` permission in release manifests (debug builds may keep it).

## Working Loop (repeat for every task in `TASKS.md`)

1. Read the task and the relevant parts of `SPEC.md` and `TESTING.md`.
2. For domain logic: **write the unit tests first**, run them, see them fail, then implement.
3. Implement the smallest change that completes the task.
4. Run, in this order, and fix everything before moving on:
   ```bash
   dart run build_runner build --delete-conflicting-outputs   # only if drift/codegen files changed
   flutter analyze
   flutter test
   ```
5. If the task has a UI, run the app (`flutter run`) or write a widget test and confirm the behaviour in the task's "Done when" line.
6. Tick the checkbox in `TASKS.md`, then commit with a clear message, for example `feat(attendance): add allowed-absence calculator with tests`.
7. Do not start the next task while `flutter analyze` or `flutter test` is failing.

## Git Conventions

- Initialise git in Phase 0. Branch `main` stays green.
- One branch per phase: `feature/phase-3-tasks`, merge to `main` when the phase's checklist is complete and tests pass.
- Small, focused commits. Message format: `type(scope): what and why` where type is `feat`, `fix`, `test`, `refactor`, `docs` or `chore`.

## When Something Is Ambiguous

Choose the simplest option that satisfies `SPEC.md`, then record the decision as one line in the "Decisions Log" at the bottom of `TASKS.md` (date, decision, reason). Do not stop to ask unless a task is impossible as written.

## Definition of Done (Release 1)

- Every checkbox in `TASKS.md` is ticked.
- `flutter analyze` reports no issues and `flutter test` passes.
- Logic-layer coverage is at least 80% (`flutter test --coverage`).
- All acceptance criteria AC-01 to AC-15 in `SPEC.md` pass, verified by tests or by the manual checklist in `TESTING.md`.
- The app works in airplane mode, keeps data after a restart, and does not crash when notification permission is denied.
- `README.md` explains how to install, run, test, and build an APK.
