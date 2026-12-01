/// Every user-visible string in one place (NFR-14).
///
/// Widgets never hard-code display text; they read from this class so a future
/// localisation pass only has to touch this file.
abstract final class S {
  static const appName = 'CampusPilot';

  // Navigation
  static const navToday = 'Today';
  static const navCourses = 'Courses';
  static const navTimetable = 'Timetable';
  static const navMore = 'More';

  // Generic actions
  static const save = 'Save';
  static const cancel = 'Cancel';
  static const delete = 'Delete';
  static const edit = 'Edit';
  static const done = 'Done';
  static const add = 'Add';
  static const retry = 'Retry';
  static const close = 'Close';
  static const next = 'Next';
  static const skip = 'Skip';
  static const getStarted = 'Get started';
  static const ok = 'OK';
  static const undo = 'Undo';
  static const restore = 'Restore';
  static const archive = 'Archive';
  static const unarchive = 'Unarchive';

  // Onboarding
  static const onboardingTitle1 = 'Add your first course';
  static const onboardingBody1 =
      'Give it a name, a code and credit hours. You can add grading weights '
      'and an attendance threshold later.';
  static const onboardingTitle2 = 'Capture a task in seconds';
  static const onboardingBody2 =
      'Only a title, a course and a due date are required. Everything else '
      'has a sensible default.';
  static const onboardingTitle3 = 'Turn on reminders';
  static const onboardingBody3 =
      'Get a reminder the day before a deadline. CampusPilot is fully offline; '
      'nothing leaves your device.';
  static const onboardingSkip = 'Skip for now';

  // Today
  static const todayTitle = 'Today';
  static const todaySubtitle = 'Everything you need to focus on';
  static const groupOverdue = 'Overdue';
  static const groupDueToday = 'Due Today';
  static const groupNext7Days = 'Next 7 Days';
  static const noTasksYet = 'No tasks yet. Tap + to add your first.';
  static const nothingOverdue = 'Nothing overdue. Nice work.';
  static const nothingDueToday = 'Nothing due today.';
  static const nothingNext7 = 'Nothing due in the next 7 days.';
  static const quickAdd = 'Add task';
  static const todayClasses = "Today's classes";
  static const noClassesToday = 'No classes scheduled today.';
  static const attendanceOverview = 'Attendance';
  static const workloadTitle = 'Heavy week ahead';
  static const workloadBody =
      'Several graded items fall within a few days of each other:';
  static const notificationsOffTitle = 'Notifications are off';
  static const notificationsOffBody =
      'Reminders will not fire. You can still see them below.';
  static const dismiss = 'Dismiss';
  static const upcomingReminders = 'Upcoming reminders';
  static const noUpcomingReminders = 'No upcoming reminders.';

  // Task fields and actions
  static const taskTitle = 'Title';
  static const taskCourse = 'Course';
  static const taskDueDate = 'Due date';
  static const taskDueTime = 'Due time';
  static const taskType = 'Type';
  static const taskPriority = 'Priority';
  static const taskStatus = 'Status';
  static const taskNotes = 'Notes';
  static const taskEffort = 'Estimated effort (hours)';
  static const taskCategory = 'Grading category';
  static const taskReminder = 'Remind me';
  static const moreOptions = 'More options';
  static const taskScore = 'Score';
  static const taskMaxScore = 'Out of';
  static const taskDetail = 'Task';
  static const addTask = 'Add task';
  static const editTask = 'Edit task';
  static const allTasks = 'All tasks';
  static const completedTasks = 'Completed';
  static const noCompletedTasks = 'No completed tasks yet.';
  static const searchHint = 'Search tasks';
  static const filterCourse = 'Course';
  static const filterType = 'Type';
  static const filterPriority = 'Priority';
  static const filterStatus = 'Status';
  static const clearFilters = 'Clear filters';
  static const noMatchingTasks = 'No tasks match these filters.';
  static const taskDeleted = 'Task deleted.';
  static const markComplete = 'Mark completed';
  static const markInProgress = 'Mark in progress';
  static const reopen = 'Reopen';
  static const enterScorePrompt = 'Enter a score for this task?';
  static const addedToToday = 'Task added.';

  // Types
  static const typeAssignment = 'Assignment';
  static const typeQuiz = 'Quiz';
  static const typeLab = 'Lab';
  static const typePresentation = 'Presentation';
  static const typeProject = 'Project';
  static const typeExam = 'Exam';
  static const typeReading = 'Reading';
  static const typeOther = 'Other';

  // Statuses
  static const statusNotStarted = 'Not started';
  static const statusInProgress = 'In progress';
  static const statusCompleted = 'Completed';
  static const priorityLow = 'Low';
  static const priorityMedium = 'Medium';
  static const priorityHigh = 'High';
  static const overdueLabel = 'Overdue';

  // Courses
  static const coursesTitle = 'Courses';
  static const searchCoursesHint = 'Search courses';
  static const noMatchingCourses = 'No courses match your search.';
  static const addCourse = 'Add course';
  static const editCourse = 'Edit course';
  static const courseName = 'Course name';
  static const courseCode = 'Course code';
  static const creditHours = 'Credit hours';
  static const attendanceThreshold = 'Attendance threshold (%)';
  static const targetGrade = 'Target grade (%)';
  static const noCoursesYet =
      'No courses yet. Tap + to add your first course.';
  static const archivedCourses = 'Archived';
  static const deleteCourseTitle = 'Delete this course?';
  static const gradesTab = 'Grades';
  static const attendanceTab = 'Attendance';
  static const tasksTab = 'Tasks';
  static const settingsTab = 'Settings';
  static const filesTab = 'Files';
  static const newFolder = 'New folder';
  static const addFile = 'Add file';
  static const chooseFileType = 'What do you want to add?';
  static const addDocument = 'Document';
  static const browseFolder = 'Browse a folder';
  static const storageBrowser = 'Browse files';
  static const grantFolder = 'Choose folder';
  static const grantFolderBody =
      'Pick a folder such as Download, Documents or Pictures. CampusPilot '
      'will only access files inside the folder you choose.';
  static const changeFolder = 'Change folder';
  static const importSelected = 'Import selected';
  static const permissionDenied = 'Access to this folder was revoked.';
  static const browseError = 'Could not open this folder.';
  static const noItemsHere = 'Nothing here.';
  static const up = 'Up';
  static const deviceFileBrowser = 'Device files';
  static const allFilesHelp =
      'Grant All files access to browse shared storage inside CampusPilot. '
      'This is optional and only needed if the system picker does not work.';
  static const grantAllFiles = 'Grant access';
  static const permissionStillDenied =
      'Access is still denied. Enable it in Settings, then return to the app.';
  static const pickerHelp =
      'Android may ignore the suggested Downloads folder. If the picker opens '
      'on "Recent", tap the menu and choose Downloads or Internal storage.';
  static const noFileSelected = 'No file selected. Browse Downloads or '
      'Internal storage in the picker.';
  static const folderName = 'Folder name';
  static const rootFolder = 'All files';
  static const filesWord = 'files';
  static const foldersWord = 'folders';
  static const noFilesHere = 'This folder is empty.';
  static const filesHelp =
      'Keep lecture notes, labs and assignments here, organised in folders.';
  static const deleteFolderTitle = 'Delete this folder?';
  static const deleteFolderBody =
      'Every file inside it will also be deleted from this device.';
  static const deleteFileTitle = 'Delete this file?';
  static const folderCreated = 'Folder created.';
  static const fileAdded = 'File added.';
  static const fileDeleted = 'File deleted.';
  static const openFile = 'Open';
  static const shareFile = 'Share';
  static const openFailed = 'No app could open this file.';
  static const uploadFailed = 'Could not add that file.';
  static const gradingScheme = 'Grading scheme';
  static const gradingSchemeTotal = 'Total';
  static const weightsInvalid =
      'Weights must total 100%. Grade calculation is blocked until they do.';
  static const categoryName = 'Category name';
  static const weightPercent = 'Weight (%)';
  static const addCategory = 'Add category';
  static const noCategories = 'No grading categories yet.';
  static const copyCourses = 'Copy courses from a previous semester';
  static const copyCoursesTitle = 'Copy courses';
  static const copyCoursesBody =
      'Courses and grading schemes are copied. Tasks, grades and attendance '
      'are not.';
  static const copyCoursesDone = 'Courses copied.';
  static const noSemestersToCopy = 'There is no other semester to copy from.';
  static const semesterDates = 'Semester dates';
  static const startDate = 'Start date';
  static const endDate = 'End date';
  static const semesterName = 'Semester name';
  static const semestersTitle = 'Semesters';
  static const newSemester = 'New semester';
  static const editSemester = 'Edit semester';
  static const activeSemester = 'Active';
  static const setActive = 'Set active';
  static const copyFromPrevious = 'Copy courses from the active semester';

  // Attendance
  static const attended = 'Attended';
  static const absent = 'Absent';
  static const cancelled = 'Cancelled';
  static const excused = 'Excused';
  static const safe = 'Safe';
  static const warning = 'Warning';
  static const shortage = 'Shortage';
  static const noData = 'No data';
  static const attendancePercent = 'Attendance';
  static const sessionsHeld = 'Sessions held';
  static const sessionsAttended = 'Attended';
  static const absencesLeft = 'Absences left';
  static const noSessionsYet = 'No sessions recorded yet.';
  static const markAttendance = 'Mark attendance';
  static const sessionHistory = 'Session history';
  static const cancelSession = 'Cancel session';
  static const attendanceWarning =
      'Your attendance in a course is close to the threshold.';
  static const manualAttendance = 'Manual attendance';
  static const manualEntries = 'Manual entries';
  static const noManualEntries = 'No manual entries yet.';
  static const manualAttendanceHelp =
      'Enter the numbers shown by your university LMS for a date.';
  static const attendanceSaved = 'Attendance saved.';

  // Grades
  static const runningGrade = 'Running grade';
  static const letterGrade = 'Letter';
  static const gradePoints = 'Points';
  static const whatIf = 'What if?';
  static const targetGradePercent = 'Target grade (%)';
  static const requiredScore = 'Needed on remaining work';
  static const alreadyAchieved = 'Already achieved';
  static const notReachable = 'Not reachable';
  static const noRemainingWork = 'All categories are graded.';
  static const weightsInvalidShort = 'Fix the weights to see grades.';
  static const noGradesYet =
      'No scores yet. Add a score from a task or below.';
  static const categoryBreakdown = 'Category breakdown';
  static const ungraded = 'Ungraded';
  static const enterScore = 'Add score';
  static const fromLms = 'From LMS';
  static const manualGrade = 'Manual grade';
  static const manualGradeTitle = 'Grade name';
  static const manualGradeHelp =
      'Enter a score you saw on your university LMS.';
  static const gradingCategory = 'Category';
  static const gradeSaved = 'Grade saved.';
  static const semesterGpa = 'Semester GPA';
  static const gpaNoData = 'Add grades to see your GPA.';
  static const gradingScale = 'Grading scale';
  static const gradingScaleHelp =
      'Minimum percentage, letter and grade points.';
  static const addScaleEntry = 'Add row';
  static const deleteGradedItem = 'Delete this score?';

  // Timetable
  static const timetableTitle = 'Timetable';
  static const timetablePicture = 'My timetable';
  static const timetableHelp =
      'Add a photo or screenshot of your timetable to see it here.';
  static const addPicture = 'Add picture';
  static const replacePicture = 'Replace picture';
  static const noTimetableYet = 'No timetable picture yet.';
  static const pictureSaved = 'Timetable saved.';
  static const pictureDeleted = 'Timetable removed.';
  static const deletePictureTitle = 'Remove this picture?';
  static const day = 'Day';
  static const week = 'Week';
  static const addClass = 'Add class';
  static const editClass = 'Edit class';
  static const weekday = 'Weekday';
  static const startTime = 'Start time';
  static const endTime = 'End time';
  static const room = 'Room';
  static const classType = 'Class type';
  static const lecture = 'Lecture';
  static const lab = 'Lab';
  static const tutorial = 'Tutorial';
  static const noClasses = 'No classes in the timetable yet.';
  static const noClassesForDay = 'No classes on this day.';
  static const nextClass = 'Next class';
  static const monday = 'Monday';
  static const tuesday = 'Tuesday';
  static const wednesday = 'Wednesday';
  static const thursday = 'Thursday';
  static const friday = 'Friday';
  static const saturday = 'Saturday';
  static const sunday = 'Sunday';

  // Campus updates
  static const campusUpdate = 'Campus update';
  static const campusUpdateDate = 'Date';
  static const campusUpdateKind = 'What happened?';
  static const campusUpdateNote = 'Note';
  static const updateCancelled = 'Class cancelled';
  static const updateRoomChanged = 'Room changed';
  static const updateRescheduled = 'Rescheduled';
  static const updateQuizAnnounced = 'Quiz announced';
  static const updateDeadlineExtended = 'Deadline extended';
  static const newRoom = 'New room';
  static const newStartTime = 'New start time';
  static const newEndTime = 'New end time';
  static const chooseTask = 'Choose a task';
  static const createQuizTask = 'Create a quiz task for this date?';
  static const updateSaved = 'Campus update saved.';
  static const classCancelled = 'Cancelled';
  static const classMoved = 'Room changed';
  static const classRescheduled = 'Rescheduled';
  static const quizOnThisDate = 'Quiz';

  // Exams
  static const examsTitle = 'Exams';
  static const addExam = 'Add exam';
  static const editExam = 'Edit exam';
  static const examRoom = 'Exam room';
  static const examTopics = 'Topics';
  static const addTopic = 'Add topic';
  static const topicTitle = 'Topic';
  static const revision = 'Revision';
  static const daysToGo = 'days to go';
  static const countdownLabel = 'Countdown';
  static const percentLabel = 'Minimum percentage';
  static const today = 'Today';
  static const tomorrow = 'Tomorrow';
  static const examPast = 'Past';
  static const noExamsYet = 'No exams yet. Tap + to add one.';
  static const examCreatesTask =
      'An exam task is added to your Today view automatically.';

  // More / settings / backup
  static const moreTitle = 'More';
  static const organise = 'Organise';
  static const manage = 'Manage';
  static const settingsTitle = 'Settings';
  static const reminders = 'Reminders';
  static const reminderTime = 'Reminder time';
  static const dailySummary = 'Daily summary';
  static const dailySummaryTime = 'Summary time';
  static const dailySummaryHelp = 'For example: "3 tasks due today".';
  static const workloadSettings = 'Workload warning';
  static const workloadCount = 'Graded items';
  static const workloadWindow = 'Within days';
  static const excusedCountsAsHeld = 'Count excused as held';
  static const excusedHelp =
      'When on, an excused absence lowers your attendance percentage.';
  static const backup = 'Backup';
  static const exportData = 'Export backup';
  static const exportHelp =
      'Share one JSON file with everything, plus CSV exports for tasks and '
      'grades.';
  static const importData = 'Import backup';
  static const importHelp = 'Import a JSON backup from CampusPilot.';
  static const importConfirmTitle = 'Replace all data?';
  static const importConfirmBody =
      'Importing replaces every course, task, attendance record, grade, '
      'class and exam on this device. This cannot be undone.';
  static const importDone = 'Backup imported.';
  static const exportFailed = 'Export failed.';
  static const importFailed = 'Import failed. Check the file and try again.';
  static const exportTasksCsv = 'Export tasks CSV';
  static const exportGradesCsv = 'Export grades CSV';
  static const about = 'About';
  static const aboutBody =
      'CampusPilot works entirely offline. No account, no tracking, no '
      'network access.';

  // Validation messages (fallbacks; the domain supplies specifics)
  static const requiredField = 'This field is required.';
  static const invalidNumber = 'Enter a valid number.';
  static const endBeforeStart = 'The end date must be after the start date.';
  static const endTimeBeforeStart = 'The end time must be after the start.';

  // Dialogs
  static const confirm = 'Confirm';
  static const deleteCourseBody =
      'This also deletes %s tasks, %s attendance records and %s graded items.';
  static const deleteExamTitle = 'Delete this exam?';
  static const deleteExamBody =
      'The exam and its topic checklist are deleted. The exam task stays in '
      'your task list.';
  static const deleteTaskTitle = 'Delete this task?';

  // Empty state / errors
  static const errorTitle = 'Something went wrong';
  static const errorBody = 'Nothing was lost. Try again.';
  static const routeNotFound = 'Page not found.';
  static const saveFailed = 'Could not save. Please try again.';
  static const deleteFailed = 'Could not delete. Please try again.';
  static const loading = 'Loading...';
}
