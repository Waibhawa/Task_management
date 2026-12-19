import 'package:flutter/material.dart';
import 'package:taskmanagement/core/constants/color_constants.dart';
import 'package:taskmanagement/core/constants/text_constants.dart';
import 'package:taskmanagement/core/constants/app_constants.dart';

enum TaskPriority { all, high, medium, low }

class TaskPriorityFilter extends StatefulWidget {
  final Function(TaskPriority) onPrioritySelected;
  final TaskPriority selectedPriority;

  const TaskPriorityFilter({
    Key? key,
    required this.onPrioritySelected,
    this.selectedPriority = TaskPriority.all,
  }) : super(key: key);

  @override
  State<TaskPriorityFilter> createState() => _TaskPriorityFilterState();
}

class _TaskPriorityFilterState extends State<TaskPriorityFilter> {
  late TaskPriority _selectedPriority;

  @override
  void initState() {
    super.initState();
    _selectedPriority = widget.selectedPriority;
  }

  void _onPriorityTapped(TaskPriority priority) {
    setState(() {
      _selectedPriority = priority;
    });
    widget.onPrioritySelected(priority);
  }

  @override
  Widget build(BuildContext context) {
    final filters = [
      {'label': TextStrings.filterAll, 'value': TaskPriority.all},
      {'label': TextStrings.filterHigh, 'value': TaskPriority.high},
      {'label': TextStrings.filterMedium, 'value': TaskPriority.medium},
      {'label': TextStrings.filterLow, 'value': TaskPriority.low},
    ];

    return Row(
      children: [
        Padding(
          padding: EdgeInsets.only(right: AppSpacing.md),
          child: Text(
            TextStrings.filterPriorityLabel,
            style: AppTextStyles.labelMedium.copyWith(
              color: LightColors.onSurfaceVariant,
            ),
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: List.generate(
                filters.length,
                (index) {
                  final filter = filters[index];
                  final isSelected = _selectedPriority == filter['value'];

                  return Padding(
                    padding: EdgeInsets.only(right: AppSpacing.sm),
                    child: GestureDetector(
                      onTap: () => _onPriorityTapped(filter['value'] as TaskPriority),
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: AppSpacing.md,
                          vertical: AppSpacing.xs,
                        ),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? LightColors.primaryContainer
                              : LightColors.surfaceContainerLowest,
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
                            color: isSelected
                                ? LightColors.onPrimaryContainer
                                : LightColors.onSurfaceVariant,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ),
      ],
    );
  }
}
