import 'package:flutter/material.dart';
import 'package:taskmanagement/core/constants/app_constants.dart';
import 'package:taskmanagement/core/constants/color_constants.dart';
import 'package:taskmanagement/core/constants/text_constants.dart';
import 'package:taskmanagement/core/constants/icon_constants.dart';
import 'package:taskmanagement/features/tasks/domain/entities/task.dart';

class DeleteConfirmationDialog extends StatefulWidget {
  final Task task;
  final VoidCallback onConfirm;
  final VoidCallback onCancel;

  const DeleteConfirmationDialog({
    Key? key,
    required this.task,
    required this.onConfirm,
    required this.onCancel,
  }) : super(key: key);

  @override
  State<DeleteConfirmationDialog> createState() => _DeleteConfirmationDialogState();
}

class _DeleteConfirmationDialogState extends State<DeleteConfirmationDialog> {
  bool _isDeleteHovered = false;
  bool _isCancelHovered = false;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        constraints: const BoxConstraints(maxWidth: DialogStyles.maxWidth),
        decoration: BoxDecoration(
          color: DialogStyles.backgroundColor,
          borderRadius: BorderRadius.circular(DialogStyles.borderRadius),
          border: Border.all(
            color: DialogStyles.borderColor,
            width: DialogStyles.borderWidth,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 24,
              offset: const Offset(0, 12),
            ),
          ],
        ),
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(DialogStyles.padding),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Warning Icon & Heading
                _buildHeader(),

                SizedBox(height: DialogStyles.verticalGap),

                // Task Preview Row
                _buildTaskPreview(),

                SizedBox(height: DialogStyles.verticalGap),

                // Action Buttons Row
                _buildActionButtons(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Build Warning Icon & Heading Section
  Widget _buildHeader() {
    return Column(
      children: [
        // Icon Badge
        Container(
          width: DeleteDialogStyles.iconBadgeSize,
          height: DeleteDialogStyles.iconBadgeSize,
          decoration: BoxDecoration(
            color: DeleteDialogStyles.iconBadgeBgColor,
            borderRadius: BorderRadius.circular(DeleteDialogStyles.iconBadgeBorderRadius),
          ),
          child: Icon(
            AppIcons.deleteForever,
            size: DeleteDialogStyles.iconSize,
            color: DeleteDialogStyles.iconColor,
          ),
        ),

        SizedBox(height: DeleteDialogStyles.headerIconGap),

        // Text Stack
        Column(
          children: [
            Text(
              TextStrings.deleteTaskTitle,
              style: const TextStyle(
                fontFamily: 'Space Grotesk',
                fontSize: DeleteDialogStyles.titleFontSize,
                fontWeight: FontWeight.w600,
                height: 28 / 22,
                letterSpacing: -0.2,
                color: DeleteDialogStyles.titleColor,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: DeleteDialogStyles.textStackGap),
            Text(
              TextStrings.deleteTaskSubtitle,
              style: const TextStyle(
                fontFamily: 'Instrument Sans',
                fontSize: DeleteDialogStyles.subtitleFontSize,
                fontWeight: FontWeight.w400,
                height: 20 / 14,
                color: DeleteDialogStyles.subtitleColor,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ],
    );
  }

  /// Build Task Preview Row
  Widget _buildTaskPreview() {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: DeleteDialogStyles.previewPaddingH,
        vertical: DeleteDialogStyles.previewPaddingV,
      ),
      decoration: BoxDecoration(
        color: DeleteDialogStyles.previewBgColor,
        borderRadius: BorderRadius.circular(DeleteDialogStyles.previewBorderRadius),
        border: Border.all(
          color: DeleteDialogStyles.previewBorderColor,
          width: 1,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Left Group - Icon & Task Title
          Expanded(
            child: Row(
              children: [
                Icon(
                  AppIcons.taskAlt,
                  size: DeleteDialogStyles.previewIconSize,
                  color: DeleteDialogStyles.previewIconColor,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    widget.task.title,
                    style: const TextStyle(
                      fontFamily: 'Instrument Sans',
                      fontSize: DeleteDialogStyles.previewTaskTitleFontSize,
                      fontWeight: FontWeight.w600,
                      color: DeleteDialogStyles.titleColor,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          // Right Group - Priority Pill
          _buildPriorityPill(),
        ],
      ),
    );
  }

  /// Build Priority Pill for Task Preview
  Widget _buildPriorityPill() {
    final (backgroundColor, textColor, label) = _getPriorityColors();

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(AppRadius.full),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontFamily: 'Instrument Sans',
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: textColor,
        ),
      ),
    );
  }

  /// Get Priority Colors based on task priority
  (Color, Color, String) _getPriorityColors() {
    switch (widget.task.priority) {
      case TaskPriorityEntity.high:
        return (const Color(0xFFEADDFF), const Color(0xFF25005A), 'High');
      case TaskPriorityEntity.medium:
        return (const Color(0xFFFEF3C7), const Color(0xFF78350F), 'Medium');
      case TaskPriorityEntity.low:
        return (const Color(0xFFCCFBF1), const Color(0xFF134E4A), 'Low');
    }
  }

  /// Build Action Buttons Row
  Widget _buildActionButtons() {
    return Row(
      children: [
        // Cancel Button
        Expanded(
          child: MouseRegion(
            onEnter: (_) => setState(() => _isCancelHovered = true),
            onExit: (_) => setState(() => _isCancelHovered = false),
            child: GestureDetector(
              onTap: widget.onCancel,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: DeleteDialogStyles.buttonPaddingH,
                  vertical: DeleteDialogStyles.buttonPaddingV,
                ),
                decoration: BoxDecoration(
                  color: _isCancelHovered
                      ? DeleteDialogStyles.cancelHoverColor
                      : DeleteDialogStyles.cancelBgColor,
                  borderRadius: BorderRadius.circular(DeleteDialogStyles.buttonBorderRadius),
                  border: Border.all(
                    color: DeleteDialogStyles.cancelBorderColor,
                    width: 1,
                  ),
                ),
                child: Center(
                  child: Text(
                    TextStrings.cancel,
                    style: const TextStyle(
                      fontFamily: 'Instrument Sans',
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: DeleteDialogStyles.cancelTextColor,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),

        const SizedBox(width: DeleteDialogStyles.buttonRowGap),

        // Delete Button
        Expanded(
          child: MouseRegion(
            onEnter: (_) => setState(() => _isDeleteHovered = true),
            onExit: (_) => setState(() => _isDeleteHovered = false),
            child: GestureDetector(
              onTap: widget.onConfirm,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: DeleteDialogStyles.buttonPaddingH,
                  vertical: DeleteDialogStyles.buttonPaddingV,
                ),
                decoration: BoxDecoration(
                  color: DeleteDialogStyles.deleteBgColor.withOpacity(
                    _isDeleteHovered ? DeleteDialogStyles.deleteHoverOpacity : 1.0,
                  ),
                  borderRadius: BorderRadius.circular(DeleteDialogStyles.buttonBorderRadius),
                ),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.delete,
                        size: DeleteDialogStyles.deleteIconSize,
                        color: DeleteDialogStyles.deleteTextColor,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        TextStrings.deleteTask,
                        style: const TextStyle(
                          fontFamily: 'Instrument Sans',
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: DeleteDialogStyles.deleteTextColor,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// Helper function to show delete confirmation dialog
Future<bool?> showDeleteConfirmationDialog(
  BuildContext context, {
  required Task task,
  required VoidCallback onConfirm,
}) {
  return showDialog<bool>(
    context: context,
    barrierDismissible: true,
    barrierColor: LightColors.onBackground.withOpacity(0.4),
    builder: (context) => DeleteConfirmationDialog(
      task: task,
      onConfirm: () {
        onConfirm();
        Navigator.pop(context, true);
      },
      onCancel: () => Navigator.pop(context, false),
    ),
  );
}
