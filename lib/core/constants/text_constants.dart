import 'package:flutter/material.dart';

/// Text Style Constants using Google Fonts
/// Font Families:
/// - Display & Headlines: Space Grotesk
/// - Body, Titles & Labels: Instrument Sans
/// - Dates, Counts & Monospace: Space Mono

class AppTextStyles {
  // Display Styles
  static const TextStyle displayLarge = TextStyle(
    fontFamily: 'Space Grotesk',
    fontSize: 40,
    fontWeight: FontWeight.w700,
    height: 46 / 40,
    letterSpacing: -0.5,
  );

  static const TextStyle displayLargeMobile = TextStyle(
    fontFamily: 'Space Grotesk',
    fontSize: 30,
    fontWeight: FontWeight.w700,
    height: 36 / 30,
    letterSpacing: -0.4,
  );

  // Headline Styles
  static const TextStyle headlineLarge = TextStyle(
    fontFamily: 'Space Grotesk',
    fontSize: 28,
    fontWeight: FontWeight.w700,
    height: 34 / 28,
    letterSpacing: -0.3,
  );

  static const TextStyle headlineMedium = TextStyle(
    fontFamily: 'Space Grotesk',
    fontSize: 22,
    fontWeight: FontWeight.w600,
    height: 28 / 22,
    letterSpacing: -0.2,
  );

  // Title Styles
  static const TextStyle titleLarge = TextStyle(
    fontFamily: 'Space Grotesk',
    fontSize: 18,
    fontWeight: FontWeight.w600,
    height: 24 / 18,
    letterSpacing: -0.1,
  );

  static const TextStyle titleMedium = TextStyle(
    fontFamily: 'Instrument Sans',
    fontSize: 16,
    fontWeight: FontWeight.w600,
    height: 22 / 16,
    letterSpacing: 0,
  );

  // Body Styles
  static const TextStyle bodyLarge = TextStyle(
    fontFamily: 'Instrument Sans',
    fontSize: 16,
    fontWeight: FontWeight.w400,
    height: 24 / 16,
    letterSpacing: 0,
  );

  static const TextStyle bodyMedium = TextStyle(
    fontFamily: 'Instrument Sans',
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 20 / 14,
    letterSpacing: 0,
  );

  static const TextStyle bodySmall = TextStyle(
    fontFamily: 'Instrument Sans',
    fontSize: 12,
    fontWeight: FontWeight.w400,
    height: 16 / 12,
    letterSpacing: 0.1,
  );

  // Label Styles
  static const TextStyle labelLarge = TextStyle(
    fontFamily: 'Instrument Sans',
    fontSize: 14,
    fontWeight: FontWeight.w600,
    height: 20 / 14,
    letterSpacing: 0.1,
  );

  static const TextStyle labelMedium = TextStyle(
    fontFamily: 'Instrument Sans',
    fontSize: 12,
    fontWeight: FontWeight.w600,
    height: 16 / 12,
    letterSpacing: 0.2,
  );

  static const TextStyle labelSmall = TextStyle(
    fontFamily: 'Space Mono',
    fontSize: 12,
    fontWeight: FontWeight.w700,
    height: 14 / 12,
    letterSpacing: 0.3,
  );
}

/// Text String Constants
class TextStrings {
  // App
  static const String appName = 'Task Management';
  static const String appTitle = 'TaskFlow';
  static const String appTagline = 'Plan your day, drag to complete, and stay ahead of every deadline.';
  
  // Splash Screen
  static const String splashFeaturePrioritize = 'Prioritize';
  static const String splashFeatureDragDone = 'Drag Done';
  static const String splashFeatureOffline = 'Offline';
  static const String splashVersionInfo = 'SYNCING TASKS • v1.0';

  // Task List Screen
  static const String myTasks = 'My Tasks';
  static const String sortByDueDate = 'Due date';
  static const String sortByPriority = 'Priority';
  static const String total = 'Total';
  static const String pending = 'Pending';
  static const String completed = 'Completed';
  static const String searchTasksPlaceholder = 'Search tasks by title...';
  static const String filterAll = 'All';
  static const String filterPending = 'Pending';
  static const String filterCompleted = 'Completed';
  static const String filterPriorityLabel = 'Priority:';
  static const String filterHigh = 'High';
  static const String filterMedium = 'Medium';
  static const String filterLow = 'Low';
  static const String dragTaskToComplete = 'Drag a pending task here to complete';
  static const String releaseToMarkCompleted = 'Release to mark task completed';
  static const String taskMarkedCompleted = 'Task marked completed!';
  
  // Task Card
  static const String overdue = 'Overdue';
  static const String pendingStatus = 'Pending';
  static const String completedStatus = 'Completed';

  // Navigation & General
  static const String tasks = 'Tasks';
  static const String addTask = 'Add Task';
  static const String editTask = 'Edit Task';
  static const String taskDetails = 'Task Details';
  static const String home = 'Home';

  // Buttons & Actions
  static const String add = 'Add';
  static const String save = 'Save';
  static const String update = 'Update';
  static const String delete = 'Delete';
  static const String cancel = 'Cancel';
  static const String confirm = 'Confirm';
  static const String close = 'Close';
  static const String edit = 'Edit';
  static const String search = 'Search';
  static const String filter = 'Filter';
  static const String clear = 'Clear';
  static const String done = 'Done';
  static const String undo = 'Undo';

  // Task Related
  static const String taskTitle = 'Task Title';
  static const String taskDescription = 'Description';
  static const String taskPriority = 'Priority';
  static const String taskStatus = 'Status';
  static const String taskDueDate = 'Due Date';
  static const String taskCreatedDate = 'Created';
  static const String noTasks = 'No tasks yet';
  static const String noTasksDescription = 'Create a new task to get started';
  static const String taskDetailsPage = 'Task Details';
  static const String markAsCompleted = 'Mark as completed';
  static const String markAsPending = 'Mark as pending';
  static const String deleteTask = 'Delete task';
  static const String deleteTaskTitle = 'Are you sure you want to delete?';
  static const String deleteTaskSubtitle = 'This task will be permanently removed and cannot be undone.';
  static const String deleteTaskMessage = 'Remove "{taskTitle}" permanently? This action cannot be undone.';
  static const String taskNumber = 'TASK';
  static const String dueDate = 'Due date';
  static const String highPriority = 'High Priority';
  static const String editTaskPage = 'Edit Task';
  static const String saveChanges = 'Save changes';
  static const String cancelChanges = 'Cancel';
  static const String changesSaved = 'Changes saved!';
  static const String taskTitleLabel = 'Task title';
  static const String descriptionLabel = 'Description';
  static const String priorityLabel = 'Priority';
  static const String statusLabel = 'Status';
  static const String taskTitleError = 'Task title cannot be empty.';
  static const String dueDateError = 'Due date is required.';

  // Priority Levels
  static const String priorityLow = 'Low';
  static const String priorityMedium = 'Medium';
  static const String priorityHigh = 'High';

  // Task Status
  static const String statusPending = 'Pending';
  static const String statusCompleted = 'Completed';
  static const String statusOverdue = 'Overdue';

  // Additional Filters
  static const String filterOverdue = 'Overdue';
  static const String filterByPriority = 'Filter by Priority';
  static const String filterByStatus = 'Filter by Status';

  // Search
  static const String searchTasks = 'Search tasks...';
  static const String noSearchResults = 'No tasks found';

  // Dialogs & Messages
  static const String deleteConfirmation = 'Delete Task?';
  static const String deleteConfirmationMessage =
      'Are you sure you want to delete this task? This action cannot be undone.';
  static const String taskDeletedSuccess = 'Task deleted successfully';
  static const String taskCreatedSuccess = 'Task created successfully';
  static const String taskUpdatedSuccess = 'Task updated successfully';
  static const String taskMarkedComplete = 'Task marked as complete';
  static const String taskMarkedPending = 'Task marked as pending';

  // Validation & Errors
  static const String errorTitle = 'Title is required';
  static const String errorTitleEmpty = 'Please enter a task title';
  static const String errorTitleTooLong = 'Title must be less than 200 characters';
  static const String errorDescription = 'Description is required';
  static const String errorDescriptionEmpty = 'Please enter a description';
  static const String errorDueDate = 'Due date cannot be in the past';
  static const String errorSelectDate = 'Please select a due date';
  static const String errorSelectPriority = 'Please select a priority';
  static const String errorSelectStatus = 'Please select a status';
  static const String errorGeneric = 'Something went wrong';
  static const String errorNetworkError = 'Network error occurred';

  // Date & Time
  static const String selectDate = 'Select Date';
  static const String today = 'Today';
  static const String tomorrow = 'Tomorrow';
  static const String selectTime = 'Select Time';
  static const String dueIn = 'Due in';
  static const String overdueBy = 'Overdue by';
  static const String dueSoon = 'Due soon';

  // Form Labels
  static const String enterTaskTitle = 'Enter task title';
  static const String enterDescription = 'Enter description';
  static const String selectDueDate = 'Select due date';
  static const String choosePriority = 'Choose priority level';

  // Empty States
  static const String noCompletedTasks = 'No completed tasks';
  static const String noPendingTasks = 'No pending tasks';
  static const String noOverdueTasks = 'No overdue tasks';

  // Statistics / Dashboard
  static const String totalTasks = 'Total Tasks';
  static const String completedTasks = 'Completed';
  static const String pendingTasks = 'Pending';
  static const String overdueTasks = 'Overdue';

  // Settings (Future)
  static const String settings = 'Settings';
  static const String theme = 'Theme';
  static const String darkMode = 'Dark Mode';
  static const String lightMode = 'Light Mode';
  static const String systemMode = 'System';

  // Miscellaneous
  static const String loading = 'Loading...';
  static const String retryButton = 'Retry';
  static const String noInternet = 'No internet connection';
}

/// Text Style Shortcuts with Colors
class AppTextThemes {
  /// Light mode text styles with colors
  static const TextStyle displayLarge = AppTextStyles.displayLarge;
  static const TextStyle headlineLarge = AppTextStyles.headlineLarge;
  static const TextStyle headlineMedium = AppTextStyles.headlineMedium;
  static const TextStyle titleLarge = AppTextStyles.titleLarge;
  static const TextStyle titleMedium = AppTextStyles.titleMedium;
  static const TextStyle bodyLarge = AppTextStyles.bodyLarge;
  static const TextStyle bodyMedium = AppTextStyles.bodyMedium;
  static const TextStyle bodySmall = AppTextStyles.bodySmall;
  static const TextStyle labelLarge = AppTextStyles.labelLarge;
  static const TextStyle labelMedium = AppTextStyles.labelMedium;
  static const TextStyle labelSmall = AppTextStyles.labelSmall;
}
