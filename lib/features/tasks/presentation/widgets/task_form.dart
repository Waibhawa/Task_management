import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:taskmanagement/core/constants/app_constants.dart';
import 'package:taskmanagement/core/constants/color_constants.dart';
import 'package:taskmanagement/core/constants/text_constants.dart';
import 'package:taskmanagement/features/tasks/domain/entities/task.dart';

/// Reusable Task Form Widget
/// Used in both AddTaskPage and EditTaskPage for creating and editing tasks
class TaskForm extends StatefulWidget {
  final String? initialTitle;
  final String? initialDescription;
  final DateTime? initialDueDate;
  final TaskPriorityEntity? initialPriority;
  final Function(String title, String description, TaskPriorityEntity priority, DateTime dueDate) onSubmit;
  final VoidCallback? onCancel;
  final String submitButtonText;
  final bool isSubmitting;

  /// Callback to track form data changes (for state updates only, not submission)
  final Function(String title, String description, TaskPriorityEntity priority, DateTime dueDate)?
      onFormDataChanged;

  const TaskForm({
    Key? key,
    this.initialTitle,
    this.initialDescription,
    this.initialDueDate,
    this.initialPriority,
    required this.onSubmit,
    this.onCancel,
    this.submitButtonText = 'Create task',
    this.isSubmitting = false,
    this.onFormDataChanged,
  }) : super(key: key);

  @override
  State<TaskForm> createState() => _TaskFormState();
}

class _TaskFormState extends State<TaskForm> {
  late TextEditingController titleController;
  late TextEditingController descriptionController;
  late TextEditingController dateController;

  TaskPriorityEntity selectedPriority = TaskPriorityEntity.medium;
  DateTime? selectedDate;
  bool formSubmitted = false;

  @override
  void initState() {
    super.initState();

    titleController = TextEditingController(text: widget.initialTitle ?? '');
    descriptionController = TextEditingController(text: widget.initialDescription ?? '');
    dateController = TextEditingController();

    selectedPriority = widget.initialPriority ?? TaskPriorityEntity.medium;
    selectedDate = widget.initialDueDate;

    if (selectedDate != null) {
      dateController.text = _formatDateForDisplay(selectedDate!);
    }
  }

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    dateController.dispose();
    super.dispose();
  }

  /// Format date for display
  String _formatDateForDisplay(DateTime date) {
    return DateFormat('MM/dd/yyyy').format(date);
  }

  /// Set quick date (Today, Tomorrow, Next week)
  void _setQuickDate(Duration duration) {
    final newDate = DateTime.now().add(duration);
    selectedDate = DateTime(newDate.year, newDate.month, newDate.day);
    dateController.text = _formatDateForDisplay(selectedDate!);
    formSubmitted = false;
  }

  /// Pick date from calendar
  Future<void> _pickDate() async {
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? DateTime.now().add(const Duration(days: 1)),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: LightColors.primary,
              onPrimary: LightColors.onPrimary,
              surface: LightColors.background,
            ),
          ),
          child: child!,
        );
      },
    );

    if (pickedDate != null) {
      setState(() {
        selectedDate = pickedDate;
        dateController.text = _formatDateForDisplay(pickedDate);
      });
    }
  }

  /// Validate and get form data
  bool _validateForm() {
    setState(() {
      formSubmitted = true;
    });

    return titleController.text.trim().isNotEmpty && selectedDate != null;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Task Title Field
        _buildTitleField(),

        SizedBox(height: AppSpacing.lg),

        // Description Field
        _buildDescriptionField(),

        SizedBox(height: AppSpacing.lg),

        // Priority Selector
        _buildPrioritySelector(),

        SizedBox(height: AppSpacing.lg),

        // Due Date Field
        _buildDueDateField(),

        SizedBox(height: AppSpacing.xl + AppSpacing.md),

        // Action Buttons
        _buildActionButtons(),
      ],
    );
  }

  /// Build task title input field
  Widget _buildTitleField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Label with required asterisk
        RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: TextStrings.taskTitle,
                style: AppTextStyles.labelLarge.copyWith(
                  color: LightColors.onBackground,
                ),
              ),
              TextSpan(
                text: ' *',
                style: AppTextStyles.labelLarge.copyWith(
                  color: LightColors.error,
                ),
              ),
            ],
          ),
        ),

        SizedBox(height: AppSpacing.sm),

        // Input field
        TextField(
          controller: titleController,
          maxLength: AppConstraints.maxTaskTitleLength,
          onChanged: (_) {
            // Form data tracking - no submission here
            setState(() {});
          },
          decoration: InputDecoration(
            hintText: 'e.g. Build offline Hive repository',
            hintStyle: AppTextStyles.bodyMedium.copyWith(
              color: LightColors.onSurfaceVariant,
            ),
            filled: true,
            fillColor: LightColors.surfaceContainerLow,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppRadius.md),
              borderSide: const BorderSide(
                color: LightColors.outlineVariant,
                width: 1,
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppRadius.md),
              borderSide: const BorderSide(
                color: LightColors.outlineVariant,
                width: 1,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppRadius.md),
              borderSide: const BorderSide(
                color: LightColors.primary,
                width: 1,
              ),
            ),
            counterText: '',
            contentPadding: EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: AppSpacing.md,
            ),
          ),
          style: AppTextStyles.bodyMedium.copyWith(
            color: LightColors.onBackground,
          ),
        ),

        // Error message
        if (formSubmitted && titleController.text.trim().isEmpty)
          Padding(
            padding: EdgeInsets.only(top: AppSpacing.sm),
            child: Text(
              'Please enter a task title.',
              style: AppTextStyles.bodySmall.copyWith(
                color: LightColors.error,
              ),
            ),
          ),
      ],
    );
  }

  /// Build description input field
  Widget _buildDescriptionField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Label with optional tag
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              TextStrings.taskDescription,
              style: AppTextStyles.labelLarge.copyWith(
                color: LightColors.onBackground,
              ),
            ),
            Text(
              'Optional',
              style: AppTextStyles.bodySmall.copyWith(
                color: LightColors.onSurfaceVariant,
              ),
            ),
          ],
        ),

        SizedBox(height: AppSpacing.sm),

        // Textarea
        TextField(
          controller: descriptionController,
          maxLines: 3,
          maxLength: AppConstraints.maxTaskDescriptionLength,
          onChanged: (_) {
            // Form data tracking - no submission here
            setState(() {});
          },
          decoration: InputDecoration(
            hintText: 'Add acceptance criteria, notes, or links...',
            hintStyle: AppTextStyles.bodyMedium.copyWith(
              color: LightColors.onSurfaceVariant,
            ),
            filled: true,
            fillColor: LightColors.surfaceContainerLow,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppRadius.md),
              borderSide: const BorderSide(
                color: LightColors.outlineVariant,
                width: 1,
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppRadius.md),
              borderSide: const BorderSide(
                color: LightColors.outlineVariant,
                width: 1,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppRadius.md),
              borderSide: const BorderSide(
                color: LightColors.primary,
                width: 1,
              ),
            ),
            counterText: '',
            contentPadding: EdgeInsets.all(AppSpacing.md),
          ),
          style: AppTextStyles.bodyMedium.copyWith(
            color: LightColors.onBackground,
          ),
        ),
      ],
    );
  }

  /// Build priority selector (3 buttons)
  Widget _buildPrioritySelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          TextStrings.taskPriority,
          style: AppTextStyles.labelLarge.copyWith(
            color: LightColors.onBackground,
          ),
        ),

        SizedBox(height: AppSpacing.md),

        // Priority buttons row
        Row(
          children: [
            _buildPriorityButton(
              label: TextStrings.priorityLow,
              priority: TaskPriorityEntity.low,
              color: PriorityColors.low,
            ),
            SizedBox(width: AppSpacing.md),
            _buildPriorityButton(
              label: TextStrings.priorityMedium,
              priority: TaskPriorityEntity.medium,
              color: PriorityColors.medium,
            ),
            SizedBox(width: AppSpacing.md),
            _buildPriorityButton(
              label: TextStrings.priorityHigh,
              priority: TaskPriorityEntity.high,
              color: PriorityColors.high,
            ),
          ],
        ),
      ],
    );
  }

  /// Build individual priority button
  Widget _buildPriorityButton({
    required String label,
    required TaskPriorityEntity priority,
    required Color color,
  }) {
    final isSelected = selectedPriority == priority;

    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            selectedPriority = priority;
          });
        },
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.md,
          ),
          decoration: BoxDecoration(
            color: isSelected ? LightColors.primaryContainer : LightColors.surfaceContainerLow,
            border: Border.all(
              color: isSelected ? LightColors.primary : LightColors.outlineVariant,
              width: 1,
            ),
            borderRadius: BorderRadius.circular(AppRadius.md),
          ),
          child: Center(
            child: Text(
              label,
              style: AppTextStyles.labelMedium.copyWith(
                color: isSelected ? LightColors.onPrimaryContainer : LightColors.onSurfaceVariant,
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// Build due date picker field
  Widget _buildDueDateField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Label with required asterisk
        RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: TextStrings.taskDueDate,
                style: AppTextStyles.labelLarge.copyWith(
                  color: LightColors.onBackground,
                ),
              ),
              TextSpan(
                text: ' *',
                style: AppTextStyles.labelLarge.copyWith(
                  color: LightColors.error,
                ),
              ),
            ],
          ),
        ),

        SizedBox(height: AppSpacing.sm),

        // Date input field
        GestureDetector(
          onTap: _pickDate,
          child: TextField(
            controller: dateController,
            enabled: false,
            decoration: InputDecoration(
              hintText: 'MM/DD/YYYY',
              hintStyle: AppTextStyles.bodyMedium.copyWith(
                color: LightColors.onSurfaceVariant,
              ),
              filled: true,
              fillColor: LightColors.surfaceContainerLow,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppRadius.md),
                borderSide: const BorderSide(
                  color: LightColors.outlineVariant,
                  width: 1,
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppRadius.md),
                borderSide: const BorderSide(
                  color: LightColors.outlineVariant,
                  width: 1,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppRadius.md),
                borderSide: const BorderSide(
                  color: LightColors.primary,
                  width: 1,
                ),
              ),
              suffixIcon: const Icon(
                Icons.calendar_today,
                color: LightColors.onSurfaceVariant,
                size: 18,
              ),
              contentPadding: EdgeInsets.symmetric(
                horizontal: AppSpacing.md,
                vertical: AppSpacing.md,
              ),
            ),
            style: AppTextStyles.bodyMedium.copyWith(
              color: LightColors.onBackground,
              fontFamily: 'Space Mono',
            ),
          ),
        ),

        // Quick pick chips
        Padding(
          padding: EdgeInsets.only(top: AppSpacing.sm),
          child: Row(
            children: [
              _buildQuickDateChip(
                label: 'Today',
                onTap: () => _setQuickDate(Duration.zero),
              ),
              SizedBox(width: AppSpacing.sm),
              _buildQuickDateChip(
                label: 'Tomorrow',
                onTap: () => _setQuickDate(const Duration(days: 1)),
              ),
              SizedBox(width: AppSpacing.sm),
              _buildQuickDateChip(
                label: 'Next week',
                onTap: () => _setQuickDate(const Duration(days: 7)),
              ),
            ],
          ),
        ),

        // Error message
        if (formSubmitted && selectedDate == null)
          Padding(
            padding: EdgeInsets.only(top: AppSpacing.sm),
            child: Text(
              'Please select a due date.',
              style: AppTextStyles.bodySmall.copyWith(
                color: LightColors.error,
              ),
            ),
          ),
      ],
    );
  }

  /// Build quick date chip (Today, Tomorrow, Next week)
  Widget _buildQuickDateChip({
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.xs,
        ),
        decoration: BoxDecoration(
          color: LightColors.surfaceContainer,
          borderRadius: BorderRadius.circular(AppRadius.full),
        ),
        child: Text(
          label,
          style: AppTextStyles.labelMedium.copyWith(
            color: LightColors.onSurfaceVariant,
          ),
        ),
      ),
    );
  }

  /// Build action buttons (Submit & Cancel)
  Widget _buildActionButtons() {
    return Column(
      children: [
        // Submit Button
        GestureDetector(
          onTap: widget.isSubmitting
              ? null
              : () {
                  if (_validateForm()) {
                    widget.onSubmit(
                      titleController.text,
                      descriptionController.text,
                      selectedPriority,
                      selectedDate!,
                    );
                  }
                },
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(
              horizontal: AppSpacing.xl,
              vertical: AppSpacing.md,
            ),
            decoration: BoxDecoration(
              color: widget.isSubmitting ? LightColors.primary.withOpacity(0.6) : LightColors.primary,
              borderRadius: BorderRadius.circular(AppRadius.md),
            ),
            child: Center(
              child: widget.isSubmitting
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(LightColors.onPrimary),
                      ),
                    )
                  : Text(
                      widget.submitButtonText,
                      style: AppTextStyles.labelLarge.copyWith(
                        color: LightColors.onPrimary,
                      ),
                    ),
            ),
          ),
        ),

        SizedBox(height: AppSpacing.md),

        // Cancel Button
        if (widget.onCancel != null)
          GestureDetector(
            onTap: widget.onCancel,
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(
                horizontal: AppSpacing.xl,
                vertical: AppSpacing.md,
              ),
              decoration: BoxDecoration(
                color: LightColors.surfaceContainerLowest,
                borderRadius: BorderRadius.circular(AppRadius.md),
                border: Border.all(
                  color: LightColors.outlineVariant,
                  width: 1,
                ),
              ),
              child: Center(
                child: Text(
                  'Cancel',
                  style: AppTextStyles.labelLarge.copyWith(
                    color: LightColors.onBackground,
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
