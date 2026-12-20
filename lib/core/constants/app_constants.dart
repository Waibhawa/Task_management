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

/// Button Styling Constants
class ButtonStyles {
  // Primary Button (Edit Task)
  static const Color primaryBgColor = Color(0xFF4F46E5);
  static const Color primaryTextColor = Color(0xFFFFFFFF);
  static const Color primaryIconColor = Color(0xFFFFFFFF);
  static const double primaryPaddingHorizontal = 24.0;
  static const double primaryPaddingVertical = 12.0;
  static const double primaryBorderRadius = 16.0;
  static const double primaryIconSize = 20.0;

  // Destructive Button (Delete Task)
  static const Color destructiveBgColor = Color(0xFFFFDAD6);
  static const Color destructiveTextColor = Color(0xFF93000A);
  static const Color destructiveIconColor = Color(0xFF93000A);
  static const double destructivePaddingHorizontal = 24.0;
  static const double destructivePaddingVertical = 12.0;
  static const double destructiveBorderRadius = 16.0;
  static const double destructiveIconSize = 20.0;

  // Modal Action Buttons (Cancel & Delete Confirmation)
  static const Color cancelBgColor = Color(0xFFFFFFFF);
  static const Color cancelBorderColor = Color(0xFFCBD5E1);
  static const Color cancelTextColor = Color(0xFF1E293B);
  static const double cancelPaddingHorizontal = 16.0;
  static const double cancelPaddingVertical = 8.0;
  static const double cancelBorderRadius = 16.0;

  static const Color confirmDeleteBgColor = Color(0xFFBA1A1A);
  static const Color confirmDeleteTextColor = Color(0xFFFFFFFF);
  static const double confirmDeletePaddingHorizontal = 16.0;
  static const double confirmDeletePaddingVertical = 8.0;
  static const double confirmDeleteBorderRadius = 16.0;
}

/// Dialog/Modal Constants
class DialogStyles {
  static const double borderRadius = 24.0;
  static const double maxWidth = 340.0;
  static const double padding = 24.0;
  static const double verticalGap = 16.0;
  static const Color backgroundColor = Color(0xFFFFFFFF);
  static const Color borderColor = Color(0xFFCBD5E1);
  static const double borderWidth = 1.0;
  static const Color backdropColor = Color(0xFF1E293B);
  static const double backdropOpacity = 0.4;
}

/// Delete Confirmation Dialog Constants
class DeleteDialogStyles {
  // Icon Badge
  static const double iconBadgeSize = 48.0;
  static const double iconBadgeBorderRadius = 9999.0;
  static const Color iconBadgeBgColor = Color(0xFFFFDAD6);
  static const double iconSize = 24.0;
  static const Color iconColor = Color(0xFF93000A);

  // Text
  static const double titleFontSize = 22.0;
  static const double subtitleFontSize = 14.0;
  static const Color titleColor = Color(0xFF1E293B);
  static const Color subtitleColor = Color(0xFF475569);

  // Task Preview
  static const double previewBorderRadius = 16.0;
  static const Color previewBgColor = Color(0xFFF5F7FF);
  static const Color previewBorderColor = Color(0xFFCBD5E1);
  static const double previewPaddingH = 12.0;
  static const double previewPaddingV = 8.0;
  static const double previewIconSize = 18.0;
  static const Color previewIconColor = Color(0xFF4F46E5);
  static const double previewTaskTitleFontSize = 16.0;

  // Buttons
  static const double buttonBorderRadius = 16.0;
  static const double buttonPaddingH = 16.0;
  static const double buttonPaddingV = 12.0;
  static const double buttonGap = 8.0;

  // Cancel Button
  static const Color cancelBgColor = Color(0xFFFFFFFF);
  static const Color cancelBorderColor = Color(0xFFCBD5E1);
  static const Color cancelTextColor = Color(0xFF1E293B);
  static const Color cancelHoverColor = Color(0xFFF5F7FF);

  // Delete Button
  static const Color deleteBgColor = Color(0xFFBA1A1A);
  static const Color deleteTextColor = Color(0xFFFFFFFF);
  static const double deleteHoverOpacity = 0.9;
  static const double deleteIconSize = 18.0;

  // Spacing
  static const double headerIconGap = 12.0;
  static const double textStackGap = 4.0;
  static const double buttonRowGap = 8.0;
}

/// Form Field Constants
class FormFieldStyles {
  // Label
  static const double labelFontSize = 14.0;
  static const Color labelTextColor = Color(0xFF1E293B);
  static const Color requiredAsteriskColor = Color(0xFFBA1A1A);

  // Input Field
  static const double inputBorderRadius = 16.0;
  static const Color inputBgColor = Color(0xFFF5F7FF);
  static const Color inputBorderColor = Color(0xFFCBD5E1);
  static const Color inputFocusBorderColor = Color(0xFF4F46E5);
  static const Color inputTextColor = Color(0xFF1E293B);
  static const double inputFontSize = 14.0;
  static const double inputPadding = 12.0;

  // Error Message
  static const Color errorTextColor = Color(0xFFBA1A1A);
  static const double errorFontSize = 12.0;

  // Textarea
  static const int textareaMinLines = 3;
  static const double textareaFontSize = 14.0;

  // Spacing
  static const double fieldGap = 16.0;
  static const double labelBottomGap = 8.0;
}

/// Priority/Status Selector Constants
class SelectorStyles {
  // Button
  static const double buttonBorderRadius = 16.0;
  static const double buttonPaddingH = 12.0;
  static const double buttonPaddingV = 8.0;
  static const double buttonFontSize = 12.0;
  static const double buttonGap = 8.0;

  // Selected State
  static const Color selectedBgColor = Color(0xFFE2DFFF);
  static const Color selectedBorderColor = Color(0xFF4F46E5);
  static const Color selectedTextColor = Color(0xFF0F0069);

  // Unselected State
  static const Color unselectedBgColor = Color(0xFFF5F7FF);
  static const Color unselectedBorderColor = Color(0xFFCBD5E1);
  static const Color unselectedTextColor = Color(0xFF475569);

  // Priority High Selected
  static const Color priorityHighBgColor = Color(0xFFEADDFF);
  static const Color priorityHighBorderColor = Color(0xFF7C3AED);
  static const Color priorityHighTextColor = Color(0xFF25005A);
}

/// Form Success Banner Constants
class SuccessBannerStyles {
  static const double borderRadius = 16.0;
  static const Color backgroundColor = Color(0xFFCCFBF1);
  static const Color iconColor = Color(0xFF134E4A);
  static const Color textColor = Color(0xFF134E4A);
  static const double iconSize = 20.0;
  static const double fontSize = 12.0;
  static const double paddingH = 16.0;
  static const double paddingV = 12.0;
  static const double gap = 8.0;
}

/// Header Styles (Edit/Detail Page)
class HeaderStyles {
  // Container
  static const double paddingTop = 24.0;
  static const double paddingBottom = 12.0;
  static const double paddingH = 16.0;

  // Back Button
  static const double backButtonSize = 40.0;
  static const double backButtonBorderRadius = 9999.0;
  static const Color backButtonBgColor = Color(0xFFFFFFFF);
  static const Color backButtonBorderColor = Color(0xFFCBD5E1);
  static const double backButtonBorderWidth = 1.0;
  static const double backButtonIconSize = 20.0;
  static const Color backButtonIconColor = Color(0xFF1E293B);

  // Title Stack
  static const double titleStackGap = 12.0;
  static const double eyebrowFontSize = 12.0;
  static const double eyebrowFontWeight = 700.0;
  static const double eyebrowLineHeight = 14 / 12;
  static const double eyebrowLetterSpacing = 0.3;
  static const Color eyebrowColor = Color(0xFF475569);

  static const double pageTitleFontSize = 22.0;
  static const double pageTitleFontWeight = 600.0;
  static const double pageTitleLineHeight = 28 / 22;
  static const double pageTitleLetterSpacing = -0.2;
  static const Color pageTitleColor = Color(0xFF1E293B);

  // Delete Button
  static const double deleteButtonSize = 40.0;
  static const Color deleteButtonBgColor = Color(0xFFFFDAD6);
  static const double deleteButtonIconSize = 20.0;
  static const Color deleteButtonIconColor = Color(0xFF93000A);

  // Eyebrow Text
  static const double eyebrowTopGap = 4.0;
}



