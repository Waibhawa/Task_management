import 'package:flutter/material.dart';

/// Spacing Constants
class AppSpacing {
  // Extra Small
  static const double xs = 4.0;

  // Small
  static const double sm = 8.0;

  // Medium
  static const double md = 12.0;

  // Large (also used as page margin)
  static const double lg = 16.0;

  // Extra Large
  static const double xl = 24.0;

  // Section spacing
  static const double section = 32.0;
}

/// Border Radius Constants
class AppRadius {
  // Small
  static const double sm = 8.0;

  // Default
  static const double def = 12.0;

  // Medium (buttons/inputs)
  static const double md = 16.0;

  // Large (cards)
  static const double lg = 24.0;

  // Extra Large
  static const double xl = 28.0;

  // Full (pills/chips)
  static const double full = 9999.0;
}

/// Duration Constants
class AppDurations {
  static const Duration short = Duration(milliseconds: 150);
  static const Duration normal = Duration(milliseconds: 300);
  static const Duration medium = Duration(milliseconds: 500);
  static const Duration long = Duration(milliseconds: 800);
}

/// Animation Curves
class AppCurves {
  static const Curve easeInOut = Curves.easeInOut;
  static const Curve easeIn = Curves.easeIn;
  static const Curve easeOut = Curves.easeOut;
  static const Curve linear = Curves.linear;
  static const Curve fastOutSlowIn = Curves.fastOutSlowIn;
}

/// App Limits & Constraints
class AppConstraints {
  // Text constraints
  static const int taskTitleMaxLength = 200;
  static const int taskDescriptionMaxLength = 2000;

  // Grid/List constraints
  static const int gridCrossAxisCount = 2;
  static const int minTasksToShowGrid = 4;

  // Pagination
  static const int pageSize = 20;

  // Input constraints
  static const int minTaskTitleLength = 1;
  static const int maxTaskTitleLength = 200;
  static const int maxTaskDescriptionLength = 2000;
}

/// Date Format Patterns
class DateFormatPatterns {
  static const String dateOnly = 'dd MMM yyyy';
  static const String dateFullMonth = 'dd MMMM yyyy';
  static const String dateTime = 'dd MMM yyyy - hh:mm a';
  static const String timeOnly = 'hh:mm a';
  static const String dateForServer = 'yyyy-MM-dd';
  static const String dateTimeForServer = 'yyyy-MM-ddThh:mm:ss';
  static const String monthYear = 'MMMM yyyy';
  static const String dayMonthYear = 'EEE, dd MMM yyyy';
}

/// API & Database Constants
class AppConstants {
  // Hive Box names
  static const String taskBoxName = 'tasks_box';
  static const String preferencesBoxName = 'preferences_box';

  // Error messages timeout
  static const Duration snackBarDuration = Duration(milliseconds: 3000);

  // Max retries for operations
  static const int maxRetries = 3;
}
