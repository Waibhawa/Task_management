import 'package:flutter/material.dart';

/// Enum for snackbar action types
enum TaskActionType { created, edited, deleted }

/// Configuration for TaskActionSnackbar variants
class TaskActionSnackbarConfig {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color badgeBackground;
  final Color iconColor;

  const TaskActionSnackbarConfig({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.badgeBackground,
    required this.iconColor,
  });

  /// Get config based on action type
  static TaskActionSnackbarConfig fromActionType(TaskActionType type) {
    return switch (type) {
      TaskActionType.created => const TaskActionSnackbarConfig(
            title: 'Task created successfully',
            subtitle: 'Added to your task list',
            icon: Icons.check_circle,
            badgeBackground: Color(0xFFCCFBF1), // Soft teal
            iconColor: Color(0xFF134E4A), // Dark teal
          ),
      TaskActionType.edited => const TaskActionSnackbarConfig(
            title: 'Task edited successfully',
            subtitle: 'Your changes have been saved',
            icon: Icons.edit_note,
            badgeBackground: Color(0xFFE2DFFF), // Soft indigo
            iconColor: Color(0xFF0F0069), // Dark indigo
          ),
      TaskActionType.deleted => const TaskActionSnackbarConfig(
            title: 'Task deleted successfully',
            subtitle: 'Removed from your task list',
            icon: Icons.delete,
            badgeBackground: Color(0xFFFFDAD6), // Soft error red
            iconColor: Color(0xFF93000A), // Dark error red
          ),
    };
  }
}

/// Reusable custom snackbar content widget
class TaskActionSnackbarContent extends StatelessWidget {
  final TaskActionSnackbarConfig config;

  const TaskActionSnackbarContent({
    Key? key,
    required this.config,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B), // Dark Slate background
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          // Icon Badge: 32px circle with 18px icon
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: config.badgeBackground,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Icon(
                config.icon,
                size: 18,
                color: config.iconColor,
              ),
            ),
          ),
          // Gap: 12px between icon and text
          const SizedBox(width: 12),
          // Text Stack: Title and Subtitle
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title: Instrument Sans, 14px, weight 600
                Text(
                  config.title,
                  style: const TextStyle(
                    fontFamily: 'Instrument Sans',
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    height: 20 / 14,
                    letterSpacing: 0.1,
                    color: Color(0xFFF1F5F9), // Light text
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                // Subtitle: Instrument Sans, 12px, weight 400
                Text(
                  config.subtitle,
                  style: const TextStyle(
                    fontFamily: 'Instrument Sans',
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    height: 16 / 12,
                    letterSpacing: 0.1,
                    color: Color(0xFFC3C0FF), // Soft lavender-indigo
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Helper function to show task action snackbar
void showTaskActionSnackbar(
  BuildContext context, {
  required TaskActionType actionType,
  Duration duration = const Duration(seconds: 2),
}) {
  final config = TaskActionSnackbarConfig.fromActionType(actionType);

  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: TaskActionSnackbarContent(config: config),
      behavior: SnackBarBehavior.floating,
      duration: duration,
      backgroundColor: Colors.transparent,
      elevation: 0,
      margin: const EdgeInsets.all(16),
      padding: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
    ),
  );
}
