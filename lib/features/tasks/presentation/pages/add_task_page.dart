import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:uuid/uuid.dart';

import 'package:taskmanagement/core/constants/app_constants.dart';
import 'package:taskmanagement/core/constants/color_constants.dart';
import 'package:taskmanagement/core/constants/text_constants.dart';
import 'package:taskmanagement/features/tasks/domain/entities/task.dart';
import 'package:taskmanagement/features/tasks/presentation/bloc/task_bloc.dart';
import 'package:taskmanagement/features/tasks/presentation/bloc/task_event.dart';
import 'package:taskmanagement/features/tasks/presentation/bloc/task_state.dart';

/// Add Task Page
/// Full-screen form for creating new tasks with validation, priority selection,
/// due date picker, and success/error feedback.
class AddTaskPage extends StatefulWidget {
  const AddTaskPage({super.key});

  @override
  State<AddTaskPage> createState() => _AddTaskPageState();
}

class _AddTaskPageState extends State<AddTaskPage> {
  // Form controllers
  late TextEditingController titleController;
  late TextEditingController descriptionController;
  late TextEditingController dateController;

  // Form state
  TaskPriorityEntity selectedPriority = TaskPriorityEntity.medium;
  DateTime? selectedDate;
  bool formSubmitted = false;

  @override
  void initState() {
    super.initState();
    titleController = TextEditingController();
    descriptionController = TextEditingController();
    dateController = TextEditingController();

    // Reset form on page open
    context.read<TaskBloc>().add(const ResetAddTaskFormEvent());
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
    formSubmitted = false; // Clear any validation errors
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

  /// Validate and submit form
  void _submitForm() {
    setState(() {
      formSubmitted = true;
    });

    // Validate
    if (titleController.text.trim().isEmpty) {
      _showError('Please enter a task title.');
      return;
    }

    if (selectedDate == null) {
      _showError('Please select a due date.');
      return;
    }

    // Show validation banner
    context.read<TaskBloc>().add(
          ValidateAddTaskFormEvent(
            title: titleController.text,
            description: descriptionController.text,
            priority: selectedPriority,
            dueDate: selectedDate!,
          ),
        );

    // Create task after a short delay to show banner
    Future.delayed(const Duration(milliseconds: 500), () {
      if (!mounted) return;

      final newTask = Task(
        id: const Uuid().v4(),
        title: titleController.text.trim(),
        description: descriptionController.text.trim(),
        priority: selectedPriority,
        status: TaskStatusEntity.pending,
        dueDate: selectedDate!,
        createdAt: DateTime.now(),
        completedAt: null,
      );

      context.read<TaskBloc>().add(AddTaskEvent(newTask));
    });
  }

  /// Show error message
  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: LightColors.error,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: LightColors.background,
      appBar: AppBar(
        backgroundColor: LightColors.background,
        elevation: 0,
        toolbarHeight: 0,
      ),
      body: BlocListener<TaskBloc, TaskState>(
        listener: (context, state) {
          // Handle successful task creation
          if (state.tasks.isNotEmpty && formSubmitted) {
            formSubmitted = false;
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Task created successfully!'),
                backgroundColor: LightColors.success,
                duration: Duration(seconds: 2),
              ),
            );
            // Pop to previous screen
            Future.delayed(const Duration(milliseconds: 500), () {
              if (mounted) Navigator.pop(context);
            });
          }

          // Handle errors
          if (state.errorMessage != null) {
            _showError(state.errorMessage!);
          }
        },
        child: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
                // Header
                _buildHeader(context),

                // Validation Banner (shown after form validation)
                BlocBuilder<TaskBloc, TaskState>(
                  builder: (context, state) {
                    if (state.formState.showValidationBanner) {
                      return _buildValidationBanner();
                    }
                    return const SizedBox.shrink();
                  },
                ),

                // Form Card
                _buildFormCard(),

                // Bottom padding
                SizedBox(height: AppSpacing.xl),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Build header with back button and title
  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.xl,
      ),
      child: Row(
        children: [
          // Back button
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: LightColors.surfaceContainerLowest,
                border: Border.all(
                  color: LightColors.outlineVariant,
                  width: 1,
                ),
              ),
              child: const Center(
                child: Icon(
                  Icons.arrow_back,
                  size: 20,
                  color: LightColors.onBackground,
                ),
              ),
            ),
          ),

          SizedBox(width: AppSpacing.md + AppSpacing.xs),

          // Title stack
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Eyebrow
              Text(
                'NEW ENTRY',
                style: AppTextStyles.labelSmall.copyWith(
                  color: LightColors.onSurfaceVariant,
                ),
              ),

              // Page title
              Text(
                'Add Task',
                style: AppTextStyles.headlineMedium.copyWith(
                  color: LightColors.onBackground,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// Build validation success banner
  Widget _buildValidationBanner() {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.md,
      ),
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.md,
        ),
        decoration: BoxDecoration(
          color: LightColors.successContainer,
          borderRadius: BorderRadius.circular(AppRadius.lg),
        ),
        child: Row(
          children: [
            Icon(
              Icons.check_circle,
              size: 20,
              color: LightColors.onSuccessContainer,
            ),
            SizedBox(width: AppSpacing.md),
            Expanded(
              child: Text(
                'Task validated and ready to save!',
                style: AppTextStyles.labelMedium.copyWith(
                  color: LightColors.onSuccessContainer,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Build form card with all fields
  Widget _buildFormCard() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.lg),
      child: Container(
        decoration: BoxDecoration(
          color: LightColors.surfaceContainerLowest,
          borderRadius: BorderRadius.circular(AppRadius.lg),
          border: Border.all(
            color: LightColors.outlineVariant,
            width: 1,
          ),
        ),
        padding: EdgeInsets.all(AppSpacing.xl),
        child: Column(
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
        ),
      ),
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

  /// Build action buttons (Create & Cancel)
  Widget _buildActionButtons() {
    return Column(
      children: [
        // Create Task Button
        GestureDetector(
          onTap: _submitForm,
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(
              horizontal: AppSpacing.xl,
              vertical: AppSpacing.md,
            ),
            decoration: BoxDecoration(
              color: LightColors.primary,
              borderRadius: BorderRadius.circular(AppRadius.md),
            ),
            child: Center(
              child: Text(
                'Create task',
                style: AppTextStyles.labelLarge.copyWith(
                  color: LightColors.onPrimary,
                ),
              ),
            ),
          ),
        ),

        SizedBox(height: AppSpacing.md),

        // Cancel Button
        GestureDetector(
          onTap: () => Navigator.pop(context),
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
