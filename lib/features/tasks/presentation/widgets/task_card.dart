import 'package:flutter/material.dart';
import 'package:taskmanagement/core/constants/color_constants.dart';
import 'package:taskmanagement/core/constants/text_constants.dart';
import 'package:taskmanagement/core/constants/app_constants.dart';
import 'package:taskmanagement/features/tasks/presentation/widgets/task_priority_filter.dart';

class TaskCard extends StatefulWidget {
  final String taskId;
  final String title;
  final String description;
  final TaskPriority priority;
  final bool isCompleted;
  final bool isOverdue;
  final DateTime dueDate;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final Function(bool) onToggleComplete;

  const TaskCard({
    Key? key,
    required this.taskId,
    required this.title,
    required this.description,
    required this.priority,
    required this.isCompleted,
    required this.isOverdue,
    required this.dueDate,
    required this.onEdit,
    required this.onDelete,
    required this.onToggleComplete,
  }) : super(key: key);

  @override
  State<TaskCard> createState() => _TaskCardState();
}

class _TaskCardState extends State<TaskCard> {
  bool _isEditHovered = false;
  bool _isDeleteHovered = false;

  String _formatDueDate(DateTime date) {
    final months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    return '${months[date.month - 1]} ${date.day}';
  }

  @override
  Widget build(BuildContext context) {
    return Draggable<String>(
      data: widget.taskId,
      feedback: _buildCardPreview(),
      childWhenDragging: _buildCardPreview(isDragging: true),
      onDraggableCanceled: (velocity, offset) {},
      child: GestureDetector(
        onLongPress: !widget.isCompleted
            ? () {
                // Allow dragging on long press for pending tasks
              }
            : null,
        child: _buildCard(),
      ),
    );
  }

  Widget _buildCard() {
    return Container(
      margin: EdgeInsets.only(bottom: AppSpacing.md),
      padding: EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: widget.isCompleted ? LightColors.surfaceContainerLow : LightColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(
          color: LightColors.outlineVariant,
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Upper Section (Header Row)
          _buildHeaderRow(),

          SizedBox(height: AppSpacing.md),

          // Lower Section (Footer Row)
          _buildFooterRow(),
        ],
      ),
    );
  }

  Widget _buildHeaderRow() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Drag Handle (only for pending tasks)
        if (!widget.isCompleted) ...[
          Icon(
            Icons.drag_indicator,
            size: 18,
            color: LightColors.onSurfaceVariant,
          ),
          SizedBox(width: AppSpacing.sm),
        ],

        // Completion Checkbox
        GestureDetector(
          onTap: () => widget.onToggleComplete(!widget.isCompleted),
          child: Container(
            width: 24,
            height: 24,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: widget.isCompleted ? LightColors.primary : Colors.transparent,
              border: widget.isCompleted
                  ? null
                  : Border.all(
                      color: LightColors.primary,
                      width: 2,
                    ),
            ),
            child: widget.isCompleted
                ? const Center(
                    child: Icon(
                      Icons.check,
                      size: 16,
                      color: LightColors.onPrimary,
                    ),
                  )
                : null,
          ),
        ),

        SizedBox(width: AppSpacing.sm),

        // Title & Description Column
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.title,
                style: AppTextStyles.titleMedium.copyWith(
                  color: widget.isCompleted ? LightColors.onSurfaceVariant : LightColors.onBackground,
                  decoration: widget.isCompleted ? TextDecoration.lineThrough : null,
                ),
              ),
              SizedBox(height: AppSpacing.xs),
              Text(
                widget.description,
                style: AppTextStyles.bodyMedium.copyWith(
                  color: LightColors.onSurfaceVariant,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildFooterRow() {
    return Column(
      children: [
        Divider(
          height: 1,
          color: LightColors.surfaceContainerHighest,
          thickness: 1,
        ),
        SizedBox(height: AppSpacing.sm),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Left Metadata & Status Group
            Flexible(
              child: Row(
                children: [
                  // Priority Pill
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: AppSpacing.sm,
                      vertical: AppSpacing.xs,
                    ),
                    decoration: BoxDecoration(
                      color: _getPriorityBackgroundColor(),
                      borderRadius: BorderRadius.circular(AppRadius.full),
                    ),
                    child: Text(
                      _getPriorityLabel(),
                      style: AppTextStyles.labelSmall.copyWith(
                        color: _getPriorityTextColor(),
                      ),
                    ),
                  ),

                  SizedBox(width: AppSpacing.sm),

                  // Due Date
                  Text(
                    _formatDueDate(widget.dueDate),
                    style: AppTextStyles.labelSmall.copyWith(
                      color: LightColors.onSurfaceVariant,
                    ),
                  ),

                  // Overdue Indicator
                  if (widget.isOverdue && !widget.isCompleted) ...[
                    SizedBox(width: AppSpacing.sm),
                    Icon(
                      Icons.schedule,
                      size: 14,
                      color: LightColors.error,
                    ),
                    SizedBox(width: AppSpacing.xs),
                    Text(
                      TextStrings.overdue,
                      style: AppTextStyles.labelSmall.copyWith(
                        color: LightColors.error,
                      ),
                    ),
                  ],

                  SizedBox(width: AppSpacing.sm),

                  // Status Label
                  Text(
                    widget.isCompleted ? TextStrings.completedStatus : TextStrings.pendingStatus,
                    style: AppTextStyles.labelSmall.copyWith(
                      color: widget.isCompleted ? LightColors.secondary : LightColors.primary,
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(width: AppSpacing.sm),

            // Right Action Buttons
            Row(
              children: [
                // Edit Button
                MouseRegion(
                  onEnter: (_) => setState(() => _isEditHovered = true),
                  onExit: (_) => setState(() => _isEditHovered = false),
                  child: GestureDetector(
                    onTap: widget.onEdit,
                    child: Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: _isEditHovered ? LightColors.surfaceContainerLow : Colors.transparent,
                      ),
                      child: Center(
                        child: Icon(
                          Icons.edit,
                          size: 18,
                          color: _isEditHovered ? LightColors.onBackground : LightColors.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ),
                ),

                SizedBox(width: AppSpacing.xs),

                // Delete Button
                MouseRegion(
                  onEnter: (_) => setState(() => _isDeleteHovered = true),
                  onExit: (_) => setState(() => _isDeleteHovered = false),
                  child: GestureDetector(
                    onTap: widget.onDelete,
                    child: Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: _isDeleteHovered ? LightColors.errorContainer : Colors.transparent,
                      ),
                      child: Center(
                        child: Icon(
                          Icons.delete,
                          size: 18,
                          color: _isDeleteHovered ? LightColors.onErrorContainer : LightColors.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildCardPreview({bool isDragging = false}) {
    return Opacity(
      opacity: isDragging ? 0.5 : 1.0,
      child: _buildCard(),
    );
  }

  String _getPriorityLabel() {
    switch (widget.priority) {
      case TaskPriority.high:
        return TextStrings.filterHigh;
      case TaskPriority.medium:
        return TextStrings.filterMedium;
      case TaskPriority.low:
        return TextStrings.filterLow;
      case TaskPriority.all:
        return '';
    }
  }

  Color _getPriorityBackgroundColor() {
    switch (widget.priority) {
      case TaskPriority.high:
        return const Color(0xFFEADDFF); // High: Soft Violet
      case TaskPriority.medium:
        return const Color(0xFFFEF3C7); // Medium: Soft Yellow
      case TaskPriority.low:
        return const Color(0xFFCCFBF1); // Low: Soft Teal
      case TaskPriority.all:
        return Colors.transparent;
    }
  }

  Color _getPriorityTextColor() {
    switch (widget.priority) {
      case TaskPriority.high:
        return const Color(0xFF25005A); // High: Deep Violet
      case TaskPriority.medium:
        return const Color(0xFF78350F); // Medium: Deep Orange
      case TaskPriority.low:
        return const Color(0xFF134E4A); // Low: Deep Teal
      case TaskPriority.all:
        return Colors.transparent;
    }
  }
}
