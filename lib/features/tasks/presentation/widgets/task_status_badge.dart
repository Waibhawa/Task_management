import 'package:flutter/material.dart';
import 'package:taskmanagement/core/constants/color_constants.dart';
import 'package:taskmanagement/core/constants/text_constants.dart';
import 'package:taskmanagement/core/constants/app_constants.dart';
import 'package:taskmanagement/features/tasks/presentation/widgets/task_status_filter.dart';

class TaskStatusBadge extends StatelessWidget {
  final TaskStatus status;
  final bool compact;

  const TaskStatusBadge({
    Key? key,
    required this.status,
    this.compact = false,
  }) : super(key: key);

  String _getStatusLabel() {
    switch (status) {
      case TaskStatus.pending:
        return TextStrings.filterPending;
      case TaskStatus.completed:
        return TextStrings.filterCompleted;
      case TaskStatus.all:
        return 'All';
    }
  }

  Color _getStatusColor() {
    switch (status) {
      case TaskStatus.pending:
        return TaskStatusColors.pending;
      case TaskStatus.completed:
        return TaskStatusColors.completed;
      case TaskStatus.all:
        return LightColors.onSurfaceVariant;
    }
  }

  @override
  Widget build(BuildContext context) {
    final label = _getStatusLabel();
    final color = _getStatusColor();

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
