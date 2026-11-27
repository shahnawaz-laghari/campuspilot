# CampusPilot: Testing Guide

Write tests first for everything in `lib/domain/`. Test file paths mirror source paths. Use fixed UTC datetimes and an injected `toLocal` function (for example UTC+5) so tests never depend on the machine's time zone.

## 1. Required Unit Tests (lib/domain)

### overdue_checker

| Case | Expected |
| --- | --- |
| Due 18:00, now 17:59, not completed | not overdue |
| Due 18:00, now 18:01, not completed | overdue |
| Due yesterday, status Completed | not overdue |
| Due exactly at now | not overdue (strictly before) |

### today_grouper

- A task due earlier today and not completed goes to **overdue**, not dueToday.
- A task due later today goes to **dueToday**.
- A task due tomorrow and one due in 7 days go to **next7Days**; one due in 8 days appears in none.
- Completed tasks appear in none.
- Each group is sorted by `dueAt` ascending.
- Local date boundaries: with UTC+5, a task due 2025-03-10 20:00 UTC is 2025-03-11 01:00 local and counts as that local day.

### task_filter

- Each filter alone (course, type, priority, status), all combined, and the text query (case-insensitive, matches title).
- No filters returns all; no matches returns an empty list.

### attendance_calculator

| attended | held | threshold | expected percentage | allowed absences | label |
| --- | --- | --- | --- | --- | --- |
| 18 | 22 | 0.75 | 81.8 | 2 | Safe |
| 15 | 20 | 0.75 | 75.0 | 0 | Warning |
| 14 | 20 | 0.75 | 70.0 | 0 | Shortage |
| 0 | 0 | 0.75 | null | 0 | No data |
| 20 | 20 | 0.75 | 100.0 | 6 | Safe |
| 7 | 10 | 0.70 | 70.0 | 0 | Warning (float safety: must not report -1 or 1) |

Also test: Cancelled records are ignored; with `excusedCountsAsHeld = false` Excused is ignored; with `true` it counts as held and not attended; duplicate (slot, date) records cannot exist (enforced in the repository test).

### grade_calculator

- Weights 10 + 15 + 25 + 50 = 100: valid. Weights 10 + 15 + 25 + 40 = 90: `WeightsInvalid`.
- Worked example: Quizzes 10%, Assignments 15%, Midterm 25% graded with category scores 0.90, 0.80, 0.80 gives `E = 0.09 + 0.12 + 0.20 = 0.41`, `W_g = 0.50`, running grade 82.0%. Required on the 50% final for target 0.80 is `(0.80 - 0.41) / 0.50 = 0.78` so 78.0% needed.
- SPEC example: `E = 0.45`, final weight 0.50, target 0.80 gives 70.0%.
- Target already achieved: `E = 0.60`, target 0.50, remaining 0.50 gives `AlreadyAchieved`.
- Not reachable: `E = 0.20`, remaining 0.30, target 0.90 gives `NotReachable` (required about 2.33).
- No remaining assessments (all categories graded): returns `NoRemaining(met: E >= T)`.
- No scores at all: running grade `NoData`.
- Category with several items averages their percentages (for example 8/10 and 15/20 gives 0.775).
- Max score of 0 is rejected by validation, never divided.
- Rounding of required score is up to one decimal place (69.01 shows 69.1).

### gpa_calculator and grading scale

- Boundaries: 85.0 gives A 4.00; 84.99 gives A- 3.67; 50.0 gives D 1.00; 49.99 gives F 0.00; 100 gives A.
- GPA for two courses (3.67 at 3 credits and 3.00 at 4 credits) equals `(11.01 + 12.00) / 7 = 3.2871...`.
- Courses without a running grade are excluded; no courses gives null.

### workload_checker

- 3 graded items within 3 days (local dates 10th, 11th, 12th) gives a warning listing those items.
- Dates 10th, 11th, 13th with window 3: span is 3 days, so **no** warning (needs span less than window); with window 4 it warns.
- Completed items and reading/other tasks are excluded.
- Count and window come from settings.

### reminder_planner

- Task due 2025-03-10 15:00 local, reminderTime 18:00: day-before fires 2025-03-09 18:00 local (converted to UTC).
- Quiz or exam also has a two-days-before plan at 2025-03-08 18:00.
- Plans in the past (relative to `now`) are dropped.
- `reminderEnabled = false` or status Completed returns an empty list.
- Notification ids: `taskId * 10 + 0` and `taskId * 10 + 1`.

### session_generator

- A Monday slot from a semester start on a Wednesday yields its first session on the following Monday.
- Sessions are generated only up to the given `until` date.

### validators and backup codec

- Task: empty or whitespace title rejected; missing course rejected; missing due date rejected; each error names its field.
- Course: credits <= 0 rejected; threshold outside (0, 1] rejected.
- Backup: encode then decode returns equal data; wrong version or malformed JSON throws a clear `BackupFormatException`.

## 2. Repository Tests (lib/data, in-memory drift)

- CRUD for every entity; reads return domain models.
- Deleting a course cascades to its categories, tasks, slots, attendance and updates.
- Unique (classSlotId, date) attendance: a second mark for the same session **updates** the first.
- Tasks stream emits when a task is added or changed.
- Backup export then import into an empty database restores identical data (AC-13).

## 3. Widget Tests (lib/presentation)

- Quick add: Save is disabled until title, course and due date exist; saving shows the task in Today.
- Today view with injected data shows the three groups and the notification banner when permission is denied.
- Attendance buttons update the course's percentage label.
- Delete task shows an Undo snackbar; Undo restores it.
- Text scale 1.5x: no overflow errors on Today, Course detail and Grades.

## 4. Acceptance Criteria Mapping

| AC | Verified by |
| --- | --- |
| AC-01 | widget test (quick add) + manual timing |
| AC-02 | overdue_checker tests |
| AC-03 | task_filter tests |
| AC-04 | reminder_planner tests + widget test for the banner |
| AC-05, AC-06 | attendance_calculator tests |
| AC-07, AC-08 | grade_calculator tests |
| AC-09 | repository test + session/attendance test with a Cancelled update |
| AC-10 | workload_checker tests + exam topic progress test |
| AC-11 | course copy test |
| AC-12 | manual checklist below |
| AC-13 | backup repository test |
| AC-14 | CI plus coverage report |
| AC-15 | manual usability test below |

## 5. Manual Checklist (run on a real Android device before finishing)

1. Fresh install: onboarding appears, can be skipped, can be completed in 3 screens.
2. Add a course with weights summing to 100, then one with weights summing to 90 and confirm the warning and blocked grade calculation.
3. Add a task in 10 seconds or less using only title, course and due date.
4. Add a task due in 2 minutes with reminders on; the notification arrives (use a debug setting that allows a short lead if needed).
5. Deny notification permission in system settings: the banner appears and nothing crashes.
6. Turn on airplane mode: every feature still works.
7. Force-stop and reopen the app: all data is still there. Reboot the phone: reminders still fire.
8. Export a backup, clear app data, import it: everything is restored.
9. Set system font size to the largest: no cut-off text or overflow.
10. Usability test: ask 5 people to add one course and one task without help; at least 4 must succeed (AC-15). Record results in `TASKS.md` Decisions Log.

## 6. Coverage

Run `flutter test --coverage`. Check `lib/domain/` coverage is at least 80% (for example with `lcov` filtering on `lib/domain`). Fix gaps by adding edge-case tests, not by excluding files.
