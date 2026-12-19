import 'package:flutter/material.dart';
import 'package:taskmanagement/core/constants/color_constants.dart';
import 'package:taskmanagement/core/constants/text_constants.dart';
import 'package:taskmanagement/core/constants/app_constants.dart';
import 'package:taskmanagement/features/tasks/presentation/widgets/task_priority_filter.dart';

class TaskPriorityBadge extends StatelessWidget {
  final TaskPriority priority;
  final bool compact;

  const TaskPriorityBadge({
    Key? key,
    required this.priority,
    this.compact = false,
  }) : super(key: key);

  String _getPriorityLabel() {
    switch (priority) {
      case TaskPriority.high:
        return TextStrings.filterHigh;
      case TaskPriority.medium:
        return TextStrings.filterMedium;
      case TaskPriority.low:
        return TextStrings.filterLow;
      case TaskPriority.all:
        return 'All';
    }
  }

  Color _getPriorityColor() {
    switch (priority) {
      case TaskPriority.high:
        return PriorityColors.high;
      case TaskPriority.medium:
        return PriorityColors.medium;
      case TaskPriority.low:
        return PriorityColors.low;
      case TaskPriority.all:
        return LightColors.onSurfaceVariant;
    }
  }

  @override
  Widget build(BuildContext context) {
    final label = _getPriorityLabel();
    final color = _getPriorityColor();

    if (compact) {
      return Container(
        width: 24,
        height: 24,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: color.withValues(alpha: 0.1),
        ),
        child: Center(
          child: Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: color,
            ),
          ),
        ),
      );
    }

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(AppRadius.sm),
        border: Border.all(
          color: color.withValues(alpha: 0.3),
          width: 1,
        ),
      ),
      child: Text(
        label,
        style: AppTextStyles.labelSmall.copyWith(
          color: color,
        ),
      ),
    );
  }
}
