import 'package:flutter/material.dart';
import 'package:taskmanagement/core/constants/color_constants.dart';
import 'package:taskmanagement/core/constants/text_constants.dart';
import 'package:taskmanagement/core/constants/app_constants.dart';

enum TaskStatus { all, pending, completed }

class TaskStatusFilter extends StatefulWidget {
  final Function(TaskStatus) onStatusSelected;
  final TaskStatus selectedStatus;

  const TaskStatusFilter({
    Key? key,
    required this.onStatusSelected,
    this.selectedStatus = TaskStatus.all,
  }) : super(key: key);

  @override
  State<TaskStatusFilter> createState() => _TaskStatusFilterState();
}

class _TaskStatusFilterState extends State<TaskStatusFilter> {
  late TaskStatus _selectedStatus;

  @override
  void initState() {
    super.initState();
    _selectedStatus = widget.selectedStatus;
  }

  void _onStatusTapped(TaskStatus status) {
    setState(() {
      _selectedStatus = status;
    });
    widget.onStatusSelected(status);
  }

  @override
  Widget build(BuildContext context) {
    final filters = [
      {'label': TextStrings.filterAll, 'value': TaskStatus.all},
      {'label': TextStrings.filterPending, 'value': TaskStatus.pending},
      {'label': TextStrings.filterCompleted, 'value': TaskStatus.completed},
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: List.generate(
          filters.length,
          (index) {
            final filter = filters[index];
            final isSelected = _selectedStatus == filter['value'];

            return Padding(
              padding: EdgeInsets.only(
                right: AppSpacing.sm,
              ),
              child: GestureDetector(
                onTap: () => _onStatusTapped(filter['value'] as TaskStatus),
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppSpacing.lg,
                    vertical: AppSpacing.xs,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected ? LightColors.primary : LightColors.surfaceContainerLowest,
                    borderRadius: BorderRadius.circular(AppRadius.full),
                    border: isSelected
                        ? null
                        : Border.all(
                            color: LightColors.outlineVariant,
                            width: 1,
                          ),
                  ),
                  child: Text(
                    filter['label'] as String,
                    style: AppTextStyles.labelMedium.copyWith(
                      color: isSelected ? LightColors.onPrimary : LightColors.onSurfaceVariant,
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
