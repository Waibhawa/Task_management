import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskmanagement/core/constants/app_constants.dart';
import 'package:taskmanagement/core/constants/color_constants.dart';
import 'package:taskmanagement/core/constants/text_constants.dart';
import 'package:taskmanagement/core/constants/icon_constants.dart';
import 'package:taskmanagement/features/tasks/domain/entities/task.dart';
import 'package:taskmanagement/features/tasks/presentation/bloc/task_bloc.dart';
import 'package:taskmanagement/features/tasks/presentation/bloc/task_event.dart';
import 'package:taskmanagement/features/tasks/presentation/bloc/task_state.dart';
import 'package:taskmanagement/features/tasks/presentation/widgets/task_form.dart';

/// Edit Task Page
/// Full-screen form for editing existing tasks using the reusable TaskForm widget
class EditTaskPage extends StatefulWidget {
  final String taskId;

  const EditTaskPage({
    Key? key,
    required this.taskId,
  }) : super(key: key);

  @override
  State<EditTaskPage> createState() => _EditTaskPageState();
}

class _EditTaskPageState extends State<EditTaskPage> {
  bool _isSubmitting = false;

  /// Handle cancel action
  void _onCancel() {
    Navigator.pop(context);
  }

  /// Handle form submission (save changes)
  void _onSaveChanges(String title, String description, TaskPriorityEntity priority, DateTime dueDate) {
    final state = context.read<TaskBloc>().state;
    final originalTask = state.tasks.firstWhere(
      (t) => t.id == widget.taskId,
      orElse: () => null as dynamic,
    ) as Task?;

    if (originalTask == null) return;

    setState(() {
      _isSubmitting = true;
    });

    // Create updated task
    final updatedTask = originalTask.copyWith(
      title: title.trim(),
      description: description.trim(),
      priority: priority,
      dueDate: dueDate,
    );

    // Update task via Bloc
    context.read<TaskBloc>().add(UpdateTaskEvent(updatedTask));

    // Navigate back after a delay
    Future.delayed(const Duration(milliseconds: 500), () {
      if (mounted) {
        setState(() {
          _isSubmitting = false;
        });
        Navigator.pop(context);
      }
    });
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
      body: SafeArea(
        child: BlocBuilder<TaskBloc, TaskState>(
          builder: (context, state) {
            final task = state.tasks.firstWhere(
              (t) => t.id == widget.taskId,
              orElse: () => null as dynamic,
            ) as Task?;

            // If task was deleted, navigate back
            if (task == null && mounted) {
              Future.microtask(() {
                if (mounted && Navigator.canPop(context)) {
                  Navigator.pop(context);
                }
              });
              return const SizedBox.shrink();
            }

            if (task == null) {
              return const SizedBox.shrink();
            }

            final taskIndex = state.tasks.indexOf(task) + 1;

            return Column(
              children: [
                // Top Header
                _buildTopHeader(context, taskIndex),

                // Form Content
                Expanded(
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                      child: _buildFormCard(task),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  /// Build top header with back button and title
  Widget _buildTopHeader(BuildContext context, int taskIndex) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
      child: Row(
        children: [
          GestureDetector(
            onTap: _onCancel,
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: LightColors.surfaceContainerLowest,
                shape: BoxShape.circle,
                border: Border.all(
                  color: LightColors.outlineVariant,
                  width: 1,
                ),
              ),
              child: const Icon(
                AppIcons.back,
                size: 20,
                color: LightColors.onBackground,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Task #${taskIndex.toString().padLeft(2, '0')}',
                style: const TextStyle(
                  fontFamily: 'Instrument Sans',
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: LightColors.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                TextStrings.editTaskPage,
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
  Widget _buildFormCard(Task task) {
    return Padding(
      padding: EdgeInsets.only(bottom: AppSpacing.xl),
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
          initialTitle: task.title,
          initialDescription: task.description,
          initialDueDate: task.dueDate,
          initialPriority: task.priority,
          onSubmit: (title, description, priority, dueDate) {
            // Form is validated and user clicked submit button
            _onSaveChanges(title, description, priority, dueDate);
          },
          onCancel: _onCancel,
          submitButtonText: 'Save changes',
          isSubmitting: _isSubmitting,
        ),
      ),
    );
  }
}
