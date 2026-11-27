# CampusPilot: Specification (Release 1)

Priorities: **M** = Must, **S** = Should, **C** = Could. Build all M and S items. Build C items only after everything else is done and tested.

## 1. Problems This App Solves

| ID | Problem | Solution |
| --- | --- | --- |
| P1 | Deadlines scattered; small quizzes missed | Unified task inbox, Today view, reminders |
| P2 | Attendance shortage discovered too late | Live attendance % and "absences left" per course |
| P3 | Students do not know the grade they need | Grading weights, running grade, what-if calculator |
| P4 | Class cancellations / room changes missed | Timetable with per-date campus updates |
| P5 | Exam weeks overload | Exam planner, topic checklist, workload warning |
| P7 | Semester setup is tedious | Copy courses from the previous semester |
| P8 | Apps get abandoned | 10-second capture, offline, minimal required fields |

Group projects (P6) are **out of scope** for Release 1.

## 2. Domain Terms

- **Course**: a subject in one semester, with credit hours, grading scheme and attendance threshold.
- **Task**: any work item with a due date (assignment, quiz, lab, presentation, project, exam, reading, other).
- **Graded item**: a task whose type is assignment, quiz, lab, presentation, project or exam.
- **Overdue**: due date-time has passed **and** status is not Completed.
- **Held session**: a class session recorded as Attended or Absent (see Attendance rules).
- **Threshold**: minimum attendance fraction, default 0.75 (75%).

## 3. Functional Requirements

### 3.1 Courses and Grading Scheme

- **FR-CRS-01 (M)** Create a course: name, code, credit hours, semester.
- **FR-CRS-02 (M)** Define a grading scheme as weighted categories (for example Quizzes 10, Assignments 15, Midterm 25, Final 50). If weights do not total 100, show a warning and block grade calculation for that course with a clear message.
- **FR-CRS-03 (M)** Per-course attendance threshold, default 75%.
- **FR-CRS-04 (M)** Edit, archive or delete a course. Deleting asks for confirmation and states how many tasks, records and grades will be deleted with it.
- **FR-CRS-05 (S)** Start a new semester by copying courses and grading schemes from a previous semester (no tasks, no grades, no attendance).
- **FR-CRS-06 (S)** Semester start and end dates.

### 3.2 Task Inbox and Today View

- **FR-TSK-01 (M)** Save a task with only title, course and due date. Defaults: type Assignment, priority Medium, status Not Started, reminder on.
- **FR-TSK-02 (M)** Task types: assignment, quiz, lab, presentation, project, exam, reading, other.
- **FR-TSK-03 (S)** Optional notes, priority (Low, Medium, High), estimated effort in hours.
- **FR-TSK-04 (M)** Edit a task. Delete after confirmation, with an Undo snackbar for 10 seconds.
- **FR-TSK-05 (M)** Statuses: Not Started, In Progress, Completed.
- **FR-TSK-06 (M)** Today view groups: **Overdue**, **Due Today**, **Next 7 Days**, each sorted nearest due first. A task due earlier today that is not completed is in Overdue, not Due Today.
- **FR-TSK-07 (M)** Overdue tasks look distinct (colour **and** an "Overdue" label).
- **FR-TSK-08 (M)** Filter by course, type, priority, status. Search by title.
- **FR-TSK-09 (M)** Completed tasks appear in a separate view. A task can be restored to pending.
- **FR-TSK-10 (S)** Link a task to a grading category. When it is completed, offer to enter score and max score.
- **FR-TSK-11 (C)** Repeating tasks with an end date.

### 3.3 Reminders

- **FR-REM-01 (M)** Day-before reminder at the configured time (default 18:00 local). Skip reminders whose time is already in the past.
- **FR-REM-02 (S)** Quizzes and exams also get a two-days-before reminder.
- **FR-REM-03 (S)** Per-task switch to turn reminders off.
- **FR-REM-04 (S)** Optional daily summary ("3 tasks due today") at a configurable time, default 08:00, off by default.
- **FR-REM-05 (M)** On edit: cancel and reschedule. On complete or delete: cancel.
- **FR-REM-06 (M)** If notification permission is denied: no crash, show a dismissible in-app banner on the Today view, and list upcoming reminders in-app.

### 3.4 Attendance

- **FR-ATT-01 (M)** Mark a session Attended, Absent or Cancelled in at most two taps from the Today view or timetable. Corrections allowed any time (FR-ATT-06).
- **FR-ATT-02 (M)** Percentage = attended / held. Cancelled sessions are ignored. See rules below.
- **FR-ATT-03 (M)** Show "absences you can still take" per course.
- **FR-ATT-04 (M)** Status label per course, always text plus colour: **Safe**, **Warning**, **Shortage**, or **No data** when held = 0.
- **FR-ATT-05 (S)** Local notification when a course becomes Warning.
- **FR-ATT-06 (M)** Edit any past attendance record.
- **FR-ATT-07 (C)** Excused absence status. Setting `excusedCountsAsHeld` (default false): if true an excused absence counts as held and not attended; if false it is ignored like a cancelled session.

### 3.5 Grades and What-If

- **FR-GRD-01 (M)** Record score and max score for an assessment, assigned to a grading category.
- **FR-GRD-02 (M)** Running grade (percentage).
- **FR-GRD-03 (M)** Target grade (percentage) and required score on remaining categories. Report "already achieved" and "not reachable" explicitly.
- **FR-GRD-04 (M)** Configurable grading scale (percentage range to letter and grade points).
- **FR-GRD-05 (S)** Semester GPA weighted by credit hours.
- **FR-GRD-06 (C)** Drop the lowest score in a category.

### 3.6 Timetable and Campus Updates

- **FR-TTB-01 (S)** Weekly class slots: course, weekday, start, end, room, type (lecture, lab, tutorial).
- **FR-TTB-02 (S)** Day and week views; highlight the next class.
- **FR-TTB-03 (S)** Campus update for a specific date: Cancelled, Room Changed, Rescheduled, Quiz Announced, Deadline Extended. Affects that occurrence only. Cancelled sets the session's attendance to Cancelled. Quiz Announced can create a quiz task. Deadline Extended edits a chosen task's due date.
- **FR-TTB-04 (S)** Cancelled sessions are excluded from attendance.
- **FR-TTB-05 (C)** Warn when a new slot overlaps an existing one.

### 3.7 Exam Planner

- **FR-EXM-01 (S)** Exam: course, date-time, room, topic list. Saving an exam also creates a task of type exam so it appears in Today.
- **FR-EXM-02 (S)** Tick topics; show revision percentage.
- **FR-EXM-03 (S)** Countdown in days.
- **FR-EXM-04 (S)** Workload warning when at least `workloadCount` (default 3) graded items that are not Completed fall within any window of `workloadWindowDays` (default 3) consecutive days. Show on the Today view.

### 3.8 Data

- **FR-DAT-01 (M)** Validate required fields and dates before saving; specific message per field.
- **FR-DAT-02 (M)** All data persists across restarts.
- **FR-DAT-03 (S)** Export everything as JSON (plus CSV for tasks and for grades) and share via the system share sheet.
- **FR-DAT-04 (S)** Import a JSON backup; ask before replacing existing data.
- **FR-DAT-05 (S)** First-run onboarding: at most 3 screens (add course, add task, enable reminders), skippable.
- **FR-DAT-06 (M)** Confirm before any destructive action.

## 4. Business Rules and Formulas (authoritative)

### 4.1 Overdue

`overdue(task, now) = task.status != Completed && task.dueAt < now`. A task due at 18:00 is not overdue at 17:59 and is overdue at 18:01.

### 4.2 Attendance

- `attended` = sessions marked Attended.
- `held` = sessions marked Attended + sessions marked Absent (+ Excused if `excusedCountsAsHeld`). Unmarked and Cancelled sessions are not held.
- `percentage = attended / held * 100`, or `null` when `held == 0`.
- Allowed further absences `x = floor(attended / t - held + 1e-9)`, clamped to a minimum of 0, where `t` is the threshold as a fraction. The `1e-9` guards against floating-point error.
- Status:
  - `held == 0` → **No data**
  - `attended / held < threshold - 1e-9` → **Shortage** (compare fractions with a small tolerance, not rounded percentages)
  - otherwise if `x == 0` → **Warning** (one more absence causes a shortage)
  - otherwise → **Safe**
- Example: attended 18, held 22, t = 0.75 → x = floor(24 - 22) = 2 → Safe, percentage 81.8.
- Example: attended 15, held 20, t = 0.75 → x = floor(20 - 20) = 0 → Warning.

### 4.3 Grades

Weights are fractions of 1 (a weight of 25 is 0.25).

- Category score `s_i` = mean of (score / max) over the category's recorded items. A category with no recorded items is **ungraded**.
- Earned `E = sum(w_i * s_i)` over graded categories.
- Graded weight `W_g = sum(w_i)` over graded categories.
- **Running grade** `G = E / W_g` as a percentage; `null` when `W_g == 0`.
- Remaining weight `w_rem = 1 - W_g` (sum of ungraded categories).
- **Required score** on the remaining categories for target `T` (fraction): `s_req = (T - E) / w_rem`.
  - `w_rem == 0` → no remaining assessments; report whether the final result (`E`) meets `T`.
  - `s_req <= 0` → **already achieved**.
  - `s_req > 1` → **not reachable**.
  - otherwise show `s_req * 100` percent, rounded **up** to one decimal place.
- Example: `E = 0.45`, `T = 0.80`, final weight 0.50 ungraded → `s_req = 0.35 / 0.50 = 0.70` → 70.0% needed.
- Weights must total 100 (tolerance 0.001). Otherwise return a "weights invalid" result and do not compute.
- **GPA** = `sum(gradePoints_i * credits_i) / sum(credits_i)` over courses that have a running grade. Grade points come from the grading scale applied to the running grade.

### 4.4 Default Grading Scale (editable)

| Min % | Letter | Points |
| --- | --- | --- |
| 85 | A | 4.00 |
| 80 | A- | 3.67 |
| 75 | B+ | 3.33 |
| 71 | B | 3.00 |
| 68 | B- | 2.67 |
| 64 | C+ | 2.33 |
| 61 | C | 2.00 |
| 58 | C- | 1.67 |
| 54 | D+ | 1.33 |
| 50 | D | 1.00 |
| 0 | F | 0.00 |

### 4.5 Reminders

- Day-before: local date of `dueAt` minus one day, at `reminderTime`. Quiz or exam also two days before. Skip any time not in the future.
- Notification ID scheme: `taskId * 10 + slot` where slot 0 = day-before, 1 = two-days-before. Daily summary uses fixed ID `1`. Attendance warnings use `900000 + courseId`.
- Reschedule on edit, cancel on complete or delete.

### 4.6 Workload Warning

Take due dates of not-completed graded items, sorted ascending. A warning exists if any `workloadCount` consecutive items fall within a window shorter than `workloadWindowDays` days (last due date minus first due date, in local calendar days, is strictly less than `workloadWindowDays`). Example: items on the 10th, 11th and 12th span 2 days, which is less than 3, so a warning is shown. Return the offending items so the UI can list them.

### 4.7 Settings and Defaults

| Setting | Default |
| --- | --- |
| attendance threshold (per course) | 0.75 |
| reminderTime | 18:00 |
| dailySummaryEnabled / dailySummaryTime | false / 08:00 |
| workloadCount / workloadWindowDays | 3 / 3 |
| excusedCountsAsHeld | false |
| grading scale | table 4.4 |

## 5. Non-Functional Requirements

| ID | Requirement | Target |
| --- | --- | --- |
| NFR-01 | First-time user completes setup unaided | 4 of 5 test users |
| NFR-02 | Quick add with required fields only | 10 seconds or less |
| NFR-03 | Today view, save, filter with 500 tasks | 2 seconds or less |
| NFR-04 | Works fully offline | 100% of features |
| NFR-05 | Data survives restart and app update | no loss |
| NFR-06 | Reminders delivered when permitted | 95% within 5 minutes |
| NFR-07 | Data stays on device | no network use |
| NFR-09 | Accessibility | 48 dp targets, contrast 4.5:1, text plus colour for status |
| NFR-10 | Responsive layout | no horizontal scroll on 3 screen sizes |
| NFR-11 | Maintainability | no rules in widgets |
| NFR-12 | Testability | at least 80% coverage of `lib/domain/` |
| NFR-13 | Error tolerance | zero crashes on invalid input or denied permission |
| NFR-14 | Localisation ready | all UI strings in one place (`lib/presentation/strings.dart`) |

## 6. Acceptance Criteria

- **AC-01** Create a task with only title, course and due date in 10 seconds or less; it appears in Today in the right group. (FR-TSK-01, FR-TSK-06, NFR-02)
- **AC-02** A task past its due time shows Overdue until Completed; a Completed task is never overdue. (FR-TSK-07, FR-TSK-09)
- **AC-03** Filters by course, type, priority and status return only matching tasks. (FR-TSK-08)
- **AC-04** Reminder is scheduled for the day before; with permission denied the app shows in-app reminders and works normally. (FR-REM-01, FR-REM-05, FR-REM-06)
- **AC-05** Marking sessions updates percentage and remaining absences: 18 attended of 22 held at 75% shows 2. (FR-ATT-01 to 03)
- **AC-06** One absence from threshold is labelled Warning and notifies; below threshold is Shortage. (FR-ATT-04, 05)
- **AC-07** Running grade updates with scores; E = 0.45, final 50%, target 80% shows 70% needed. (FR-GRD-01 to 03)
- **AC-08** Impossible target reports not reachable; weights not totalling 100 block calculation with a message. (FR-CRS-02, FR-GRD-03)
- **AC-09** A Cancelled campus update changes only that date's session and removes it from attendance. (FR-TTB-03, 04)
- **AC-10** Three graded items within 3 days trigger the workload warning; ticking exam topics updates revision progress. (FR-EXM-02, 04)
- **AC-11** Copying a previous semester creates courses and grading schemes without tasks, grades or attendance. (FR-CRS-05)
- **AC-12** Data persists after closing, restarting and updating; all features work in airplane mode. (FR-DAT-02, NFR-04, 05)
- **AC-13** Export then import restores courses, tasks, attendance, grades, timetable and exams. (FR-DAT-03, 04)
- **AC-14** Logic-layer unit tests pass with at least 80% coverage and run in CI on every merge. (NFR-12)
- **AC-15** At least 4 of 5 test users complete setup of one course and one task without help. (NFR-01, FR-DAT-05)

## 7. Out of Scope (do not build)

Group projects and shared lists, accounts and login, cloud sync and multi-device, university portal or LMS import, calendar sync, AI study plans or auto-scheduling, official attendance or grade records.
