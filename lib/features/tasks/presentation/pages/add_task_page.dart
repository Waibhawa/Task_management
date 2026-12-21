import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uuid/uuid.dart';

import 'package:taskmanagement/core/constants/app_constants.dart';
import 'package:taskmanagement/core/constants/color_constants.dart';
import 'package:taskmanagement/core/constants/text_constants.dart';
import 'package:taskmanagement/features/tasks/domain/entities/task.dart';
import 'package:taskmanagement/features/tasks/presentation/bloc/task_bloc.dart';
import 'package:taskmanagement/features/tasks/presentation/bloc/task_event.dart';
import 'package:taskmanagement/features/tasks/presentation/bloc/task_state.dart';
import 'package:taskmanagement/features/tasks/presentation/widgets/task_action_snackbar.dart';
import 'package:taskmanagement/features/tasks/presentation/widgets/task_form.dart';

/// Add Task Page
/// Full-screen form for creating new tasks using the reusable TaskForm widget
class AddTaskPage extends StatefulWidget {
  const AddTaskPage({super.key});

  @override
  State<AddTaskPage> createState() => _AddTaskPageState();
}

class _AddTaskPageState extends State<AddTaskPage> {
  bool _isSubmitting = false;
  bool _formSubmitted = false;

  @override
  void initState() {
    super.initState();
    // Reset form on page open
    context.read<TaskBloc>().add(const ResetAddTaskFormEvent());
  }

  /// Submit form and create task
  void _submitForm(String title, String description, TaskPriorityEntity priority, DateTime dueDate) {
    setState(() {
      _isSubmitting = true;
      _formSubmitted = true;
    });

    // Create new task
    final newTask = Task(
      id: const Uuid().v4(),
      title: title.trim(),
      description: description.trim(),
      priority: priority,
      status: TaskStatusEntity.pending,
      dueDate: dueDate,
      createdAt: DateTime.now(),
      completedAt: null,
    );

    // Add task via Bloc
    context.read<TaskBloc>().add(AddTaskEvent(newTask));
  }

  /// Show error message using custom snackbar
  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: const Color(0xFF1E293B),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              // Error icon badge
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: const Color(0xFFFFDAD6),
                  shape: BoxShape.circle,
                ),
                child: const Center(
                  child: Icon(
                    Icons.error,
                    size: 18,
                    color: Color(0xFF93000A),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Validation Error',
                      style: TextStyle(
                        fontFamily: 'Instrument Sans',
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        height: 20 / 14,
                        letterSpacing: 0.1,
                        color: Color(0xFFF1F5F9),
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      message,
                      style: const TextStyle(
                        fontFamily: 'Instrument Sans',
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        height: 16 / 12,
                        letterSpacing: 0.1,
                        color: Color(0xFFC3C0FF),
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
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
          if (_formSubmitted && state.tasks.isNotEmpty && _isSubmitting) {
            _isSubmitting = false;
            _formSubmitted = false;
            
            showTaskActionSnackbar(
              context,
              actionType: TaskActionType.created,
            );
            
            // Pop to previous screen
            Future.delayed(const Duration(milliseconds: 500), () {
              if (mounted) Navigator.pop(context);
            });
          }

          // Handle errors
          if (state.errorMessage != null) {
            setState(() {
              _isSubmitting = false;
            });
            _showError(state.errorMessage!);
          }
        },
        child: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
                // Header
                _buildHeader(context),

                // Form Card with TaskForm Widget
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

  /// Build form card with TaskForm widget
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
        child: TaskForm(
          onSubmit: (title, description, priority, dueDate) {
            // Form is validated and user clicked submit button
            _submitForm(title, description, priority, dueDate);
          },
          onCancel: () => Navigator.pop(context),
          submitButtonText: 'Create task',
          isSubmitting: _isSubmitting,
        ),
      ),
    );
  }
}
