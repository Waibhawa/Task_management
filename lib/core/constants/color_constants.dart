import 'package:flutter/material.dart';

class LightColors {
  // Primary (Indigo)
  static const Color primary = Color(0xFF4F46E5);
  static const Color onPrimary = Color(0xFFFFFFFF);

  // Primary Container
  static const Color primaryContainer = Color(0xFFE2DFFF);
  static const Color onPrimaryContainer = Color(0xFF0F0069);

  // Secondary (Violet)
  static const Color secondary = Color(0xFF7C3AED);
  static const Color onSecondary = Color(0xFFFFFFFF);

  // Secondary Container
  static const Color secondaryContainer = Color(0xFFEADDFF);
  static const Color onSecondaryContainer = Color(0xFF25005A);

  // Tertiary
  static const Color tertiary = Color(0xFF7E3000);
  static const Color onTertiary = Color(0xFFFFFFFF);

  // Tertiary Container
  static const Color tertiaryContainer = Color(0xFFFFDBCC);
  static const Color onTertiaryContainer = Color(0xFF351000);

  // Background & Surface
  static const Color background = Color(0xFFEEF2FF);
  static const Color onBackground = Color(0xFF1E293B);

  static const Color surface = Color(0xFFEEF2FF);
  static const Color onSurface = Color(0xFF1E293B);

  // Surface Container Lowest (Cards)
  static const Color surfaceContainerLowest = Color(0xFFFFFFFF);

  // Surface Container Low (Completed cards / inputs)
  static const Color surfaceContainerLow = Color(0xFFF5F7FF);

  // Surface Container / High / Highest
  static const Color surfaceContainer = Color(0xFFE5EAFF);
  static const Color surfaceContainerHigh = Color(0xFFDCE3FF);
  static const Color surfaceContainerHighest = Color(0xFFD0D9FF);

  // Surface Variant
  static const Color surfaceVariant = Color(0xFFE3E0F4);
  static const Color onSurfaceVariant = Color(0xFF475569);

  // Outline & Outline Variant (Borders)
  static const Color outline = Color(0xFF64748B);
  static const Color outlineVariant = Color(0xFFCBD5E1);

  // Inverse
  static const Color inverseSurface = Color(0xFF1E293B);
  static const Color inverseOnSurface = Color(0xFFF1F5F9);
  static const Color inversePrimary = Color(0xFFC3C0FF);

  // Semantic & Priority Status Colors
  // Success (Low priority / Completed)
  static const Color success = Color(0xFF0D9488);
  static const Color onSuccess = Color(0xFF1D1D1D);

  // Success Container
  static const Color successContainer = Color(0xFFCCFBF1);
  static const Color onSuccessContainer = Color(0xFF134E4A);

  // Warning (Medium priority)
  static const Color warning = Color(0xFFB45309);
  static const Color onWarning = Color(0xFFFFFFFF);

  // Warning Container
  static const Color warningContainer = Color(0xFFFEF3C7);
  static const Color onWarningContainer = Color(0xFF78350F);

  // Error (Overdue / Delete)
  static const Color error = Color(0xFFBA1A1A);
  static const Color onError = Color(0xFFFFFFFF);

  // Error Container
  static const Color errorContainer = Color(0xFFFFDAD6);
  static const Color onErrorContainer = Color(0xFF93000A);
}

/// Dark Mode Colors
class DarkColors {
  // Primary
  static const Color primary = Color(0xFF84D4D3);
  static const Color onPrimary = Color(0xFF003737);

  // Primary Container
  static const Color primaryContainer = Color(0xFF0D6E6E);
  static const Color onPrimaryContainer = Color(0xFF9DEDEC);

  // Secondary
  static const Color secondary = Color(0xFFFFB3AF);
  static const Color onSecondary = Color(0xFF68000E);

  // Secondary Container
  static const Color secondaryContainer = Color(0xFF8D131D);
  static const Color onSecondaryContainer = Color(0xFFFFDAD7);

  // Background & Surface
  static const Color background = Color(0xFF101414);
  static const Color onBackground = Color(0xFFE0E3E2);

  static const Color surface = Color(0xFF101414);
  static const Color onSurface = Color(0xFFE0E3E2);

  // Surface Container Lowest / Low / Default
  static const Color surfaceContainerLowest = Color(0xFF0B0F0F);
  static const Color surfaceContainerLow = Color(0xFF181C1C);
  static const Color surfaceContainer = Color(0xFF1C2020);

  // Surface Container High / Highest
  static const Color surfaceContainerHigh = Color(0xFF272B2B);
  static const Color surfaceContainerHighest = Color(0xFF313635);

  // Surface Variant
  static const Color surfaceVariant = Color(0xFF3E4948);
  static const Color onSurfaceVariant = Color(0xFFBEC9C8);

  // Outline & Outline Variant
  static const Color outline = Color(0xFF889392);
  static const Color outlineVariant = Color(0xFF3E4948);

  // Error
  static const Color error = Color(0xFFFFB4AB);
  static const Color onError = Color(0xFF690005);
  static const Color errorContainer = Color(0xFF93000A);
  static const Color onErrorContainer = Color(0xFFFFDAD6);
}

/// Semantic Colors - Priority Levels
class PriorityColors {
  // Low Priority (Success - Green)
  static const Color low = Color(0xFF0D9488); // LightColors.success
  static const Color lowDark = Color(0xFF0D9488); // DarkColors.success

  // Medium Priority (Warning - Orange)
  static const Color medium = Color(0xFFB45309); // LightColors.warning
  static const Color mediumDark = Color(0xFFB45309); // DarkColors.warning

  // High Priority (Error - Red)
  static const Color high = Color(0xFFBA1A1A); // LightColors.error
  static const Color highDark = Color(0xFFFFB4AB); // DarkColors.error
}

/// Task Status Colors
class TaskStatusColors {
  // Completed tasks use success colors
  static const Color completed = Color(0xFF0D9488); // LightColors.success
  static const Color completedDark = Color(0xFF0D9488); // DarkColors.success

  // Pending tasks use primary colors
  static const Color pending = Color(0xFF4F46E5); // LightColors.primary
  static const Color pendingDark = Color(0xFF84D4D3); // DarkColors.primary

  // Overdue tasks use error colors
  static const Color overdue = Color(0xFFBA1A1A); // LightColors.error
  static const Color overdueDark = Color(0xFFFFB4AB); // DarkColors.error
}

/// Theme-Aware Color Helper - Use this in pages
/// No need to check isDarkMode manually!
class AppColors {
  static Color getBackgroundColor(BuildContext context) {
    return Theme.of(context).colorScheme.surface;
  }

  static Color getOnBackgroundColor(BuildContext context) {
    return Theme.of(context).colorScheme.onSurface;
  }

  static Color getCardColor(BuildContext context) {
    return Theme.of(context).colorScheme.surfaceContainer;
  }

  static Color getBorderColor(BuildContext context) {
    return Theme.of(context).colorScheme.outlineVariant;
  }

  static Color getLabelColor(BuildContext context) {
    return Theme.of(context).colorScheme.onSurfaceVariant;
  }

  static Color getPrimaryColor(BuildContext context) {
    return Theme.of(context).colorScheme.primary;
  }

  static Color getSecondaryColor(BuildContext context) {
    return Theme.of(context).colorScheme.secondary;
  }

  static Color getErrorColor(BuildContext context) {
    return Theme.of(context).colorScheme.error;
  }
}
