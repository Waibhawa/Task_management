import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskmanagement/core/constants/color_constants.dart';
import 'package:taskmanagement/core/constants/text_constants.dart';
import 'package:taskmanagement/core/constants/app_constants.dart';
import 'package:taskmanagement/core/constants/icon_constants.dart';
import 'package:taskmanagement/core/widgets/custom_button.dart';
import 'package:taskmanagement/features/tasks/domain/entities/task.dart';
import 'package:taskmanagement/features/tasks/presentation/bloc/task_bloc.dart';
import 'package:taskmanagement/features/tasks/presentation/bloc/task_event.dart';
import 'package:taskmanagement/features/tasks/presentation/bloc/task_state.dart';
import 'package:taskmanagement/features/tasks/presentation/widgets/task_status_badge.dart';
import 'package:taskmanagement/features/tasks/presentation/widgets/task_priority_badge.dart';
import 'package:taskmanagement/features/tasks/presentation/widgets/task_metadata_tile.dart';
import 'package:taskmanagement/features/tasks/presentation/widgets/delete_confirmation_dialog.dart';
import 'package:taskmanagement/features/tasks/presentation/pages/edit_task_page.dart';

class TaskDetailPage extends StatefulWidget {
  final String taskId;

  const TaskDetailPage({
    Key? key,
    required this.taskId,
  }) : super(key: key);

  @override
  State<TaskDetailPage> createState() => _TaskDetailPageState();
}

class _TaskDetailPageState extends State<TaskDetailPage> {
  bool _showDeleteConfirmation = false;

  @override
  void initState() {
    super.initState();
    // Load specific task (if needed - assuming task is already in Bloc state)
  }

  void _onToggleStatus(Task task) {
    final newStatus = task.status == TaskStatusEntity.pending
        ? TaskStatusEntity.completed
        : TaskStatusEntity.pending;
    
    final updatedTask = task.copyWith(
      status: newStatus,
      completedAt: newStatus == TaskStatusEntity.completed ? DateTime.now() : null,
    );
    
    context.read<TaskBloc>().add(UpdateTaskEvent(updatedTask));
  }

  void _onEditTask(Task task) {
    // Navigate to edit page with the task ID
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => EditTaskPage(taskId: task.id),
      ),
    );
  }

  void _onDeleteTask(Task task) {
    context.read<TaskBloc>().add(DeleteTaskEvent(task.id));
    Navigator.pop(context);
  }

  String _formatDate(DateTime date) {
    final months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    return '${months[date.month - 1]} ${date.day}, ${date.year}';
  }

  bool _isTaskOverdue(Task task) {
    return task.dueDate.isBefore(DateTime.now()) && task.status == TaskStatusEntity.pending;
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TaskBloc, TaskState>(
      builder: (context, state) {
        // Find the task by ID
        final task = state.tasks.firstWhere(
          (t) => t.id == widget.taskId,
          orElse: () => null as dynamic,
        ) as Task?;

        if (task == null) {
          return Scaffold(
            backgroundColor: LightColors.background,
            appBar: AppBar(
              backgroundColor: LightColors.background,
              elevation: 0,
              leading: IconButton(
                icon: const Icon(Icons.arrow_back, color: Color(0xFF1E293B)),
                onPressed: () => Navigator.pop(context),
              ),
            ),
            body: const Center(
              child: Text('Task not found'),
            ),
          );
        }

        final isOverdue = _isTaskOverdue(task);
        final taskIndex = state.tasks.indexOf(task) + 1;

        return Scaffold(
          backgroundColor: LightColors.background,
          appBar: AppBar(
            backgroundColor: LightColors.background,
            elevation: 0,
            toolbarHeight: 0,
          ),
          body: SafeArea(
            child: Column(
              children: [
                // Top Header
                _buildTopHeader(task, taskIndex),

                // Main Content
                Expanded(
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: _buildDetailCard(task, isOverdue),
                    ),
                  ),
                ),

                // Bottom Action Buttons with SafeArea protection
                SafeArea(
                  top: false,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                    child: _buildActionButtons(task),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  /// Build Top Header with Back, Title, and Edit Button
  Widget _buildTopHeader(Task task, int taskIndex) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Left Group - Back Button & Title Stack
          Row(
            children: [
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFFFFF),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: const Color(0xFFCBD5E1),
                      width: 1,
                    ),
                  ),
                  child: const Icon(
                    AppIcons.back,
                    size: 20,
                    color: Color(0xFF1E293B),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'TASK #${taskIndex.toString().padLeft(2, '0')}',
                    style: const TextStyle(
                      fontFamily: 'Instrument Sans',
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      height: 14 / 12,
                      letterSpacing: 0.3,
                      color: Color(0xFF475569),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    TextStrings.taskDetailsPage,
                    style: const TextStyle(
                      fontFamily: 'Space Grotesk',
                      fontSize: 22,
                      fontWeight: FontWeight.w600,
                      height: 28 / 22,
                      letterSpacing: -0.2,
                      color: Color(0xFF1E293B),
                    ),
                  ),
                ],
              ),
            ],
          ),

          // Right Action - Edit Button
          GestureDetector(
            onTap: () => _onEditTask(task),
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: const Color(0xFFFFFFFF),
                shape: BoxShape.circle,
                border: Border.all(
                  color: const Color(0xFFCBD5E1),
                  width: 1,
                ),
              ),
              child: const Icon(
                AppIcons.edit,
                size: 20,
                color: Color(0xFF4F46E5),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Build Main Detail Card
  Widget _buildDetailCard(Task task, bool isOverdue) {
    return Container(
      margin: const EdgeInsets.only(top: 16, bottom: 24),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFFFF),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: const Color(0xFFCBD5E1),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Status, Overdue & Priority Badges Row
          _buildBadgesRow(task, isOverdue),

          const SizedBox(height: 16),

          // Title & Description
          _buildTitleAndDescription(task),

          const SizedBox(height: 16),

          // Divider
          Container(
            height: 1,
            color: const Color(0xFFE5EAFF),
            margin: const EdgeInsets.only(top: 12, bottom: 12),
          ),

          // Metadata Grid
          _buildMetadataGrid(task, isOverdue),

          const SizedBox(height: 16),

          // Status Toggle Button
          _buildStatusToggleButton(task),
        ],
      ),
    );
  }

  /// Build Badges Row (Status, Overdue, Priority)
  Widget _buildBadgesRow(Task task, bool isOverdue) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            TaskStatusBadge(
              status: task.status,
              isOverdue: isOverdue,
            ),
            if (isOverdue) ...[
              const SizedBox(width: 8),
            ],
          ],
        ),
        TaskPriorityBadge(priority: task.priority),
      ],
    );
  }

  /// Build Title & Description
  Widget _buildTitleAndDescription(Task task) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          task.title,
          style: TextStyle(
            fontFamily: 'Space Grotesk',
            fontSize: 22,
            fontWeight: FontWeight.w600,
            height: 28 / 22,
            color: task.isCompleted ? const Color(0xFF475569) : const Color(0xFF1E293B),
            decoration: task.isCompleted ? TextDecoration.lineThrough : null,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          task.description,
          style: const TextStyle(
            fontFamily: 'Instrument Sans',
            fontSize: 16,
            fontWeight: FontWeight.w400,
            height: 24 / 16,
            color: Color(0xFF475569),
          ),
        ),
      ],
    );
  }

  /// Build Metadata Grid (Due Date, Created Date)
  Widget _buildMetadataGrid(Task task, bool isOverdue) {
    return Row(
      children: [
        Expanded(
          child: TaskMetadataTile(
            label: TextStrings.dueDate,
            value: _formatDate(task.dueDate),
            isOverdue: isOverdue,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: TaskMetadataTile(
            label: TextStrings.taskCreatedDate,
            value: _formatDate(task.createdAt),
          ),
        ),
      ],
    );
  }

  /// Build Status Toggle Button
  Widget _buildStatusToggleButton(Task task) {
    final isCompleted = task.status == TaskStatusEntity.completed;
    final label = isCompleted ? TextStrings.markAsPending : TextStrings.markAsCompleted;

    return GestureDetector(
      onTap: () => _onToggleStatus(task),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: const Color(0xFFFFFFFF),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: const Color(0xFFCBD5E1),
            width: 1,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              isCompleted ? AppIcons.pending : AppIcons.checkCircle,
              size: 20,
              color: const Color(0xFF4F46E5),
            ),
            const SizedBox(width: 8),
            Text(
              label,
              style: const TextStyle(
                fontFamily: 'Instrument Sans',
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Color(0xFF1E293B),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Build Action Buttons (Edit & Delete)
  Widget _buildActionButtons(Task task) {
    return Column(
      children: [
        // Edit Button
        PrimaryActionButton(
          label: TextStrings.editTask,
          icon: Icons.edit,
          onPressed: () => _onEditTask(task),
        ),
        const SizedBox(height: 8),
        // Delete Button
        DestructiveActionButton(
          label: TextStrings.deleteTask,
          icon: Icons.delete,
          onPressed: () => _showDeleteDialog(task),
        ),
      ],
    );
  }

  /// Show Delete Confirmation Dialog
  void _showDeleteDialog(Task task) {
    showDeleteConfirmationDialog(
      context,
      task: task,
      onConfirm: () => _onDeleteTask(task),
    );
  }
}
