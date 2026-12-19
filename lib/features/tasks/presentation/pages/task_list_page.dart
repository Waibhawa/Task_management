import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskmanagement/core/constants/color_constants.dart';
import 'package:taskmanagement/core/constants/text_constants.dart';
import 'package:taskmanagement/core/constants/app_constants.dart';
import 'package:taskmanagement/core/router/router.dart';
import 'package:taskmanagement/core/widgets/custom_nav_bar.dart';
import 'package:taskmanagement/features/tasks/domain/entities/task.dart';
import 'package:taskmanagement/features/tasks/presentation/bloc/task_bloc.dart';
import 'package:taskmanagement/features/tasks/presentation/bloc/task_event.dart';
import 'package:taskmanagement/features/tasks/presentation/bloc/task_state.dart';
import 'package:taskmanagement/features/tasks/presentation/widgets/task_card.dart';
import 'package:taskmanagement/features/tasks/presentation/widgets/task_search_bar.dart';
import 'package:taskmanagement/features/tasks/presentation/widgets/task_status_filter.dart';
import 'package:taskmanagement/features/tasks/presentation/widgets/task_priority_filter.dart';
import 'package:taskmanagement/features/tasks/presentation/widgets/task_drag_drop_zone.dart';

enum TaskStatus { all, pending, completed }

class TaskListPage extends StatefulWidget {
  const TaskListPage({Key? key}) : super(key: key);

  @override
  State<TaskListPage> createState() => _TaskListPageState();
}

class _TaskListPageState extends State<TaskListPage> {
  NavBarTab _currentTab = NavBarTab.tasks;
  String _searchQuery = '';
  TaskStatus _selectedStatus = TaskStatus.all;
  TaskPriority _selectedPriority = TaskPriority.all;
  String _sortBy = TextStrings.sortByDueDate;

  @override
  void initState() {
    super.initState();
    // Load tasks from Hive when page opens
    context.read<TaskBloc>().add(const LoadTasks());
  }

  void _onNavBarTabChanged(NavBarTab tab) {
    setState(() {
      _currentTab = tab;
    });

    if (tab == NavBarTab.tasks) {
      // Scroll to top of task list
      // TODO: Implement scroll to top when task list is added
    } else if (tab == NavBarTab.stats) {
      // Show stats modal
      // TODO: Show stats modal when implemented
    }
  }

  void _onAddTaskPressed() {
    AppRouter.navigateToAddTask(context);
  }

  void _onSearchChanged(String query) {
    context.read<TaskBloc>().add(SearchTasksEvent(query));
  }

  void _onStatusSelected(TaskStatusEntity? status) {
    context.read<TaskBloc>().add(FilterTasksByStatusEvent(status));
  }

  void _onPrioritySelected(TaskPriorityEntity? priority) {
    context.read<TaskBloc>().add(FilterTasksByPriorityEvent(priority));
  }

  void _toggleSort() {
    setState(() {
      _sortBy = _sortBy == TextStrings.sortByDueDate
          ? TextStrings.sortByPriority
          : TextStrings.sortByDueDate;
    });
  }

  void _onTaskDropped(String taskId) {
    // Mark task as completed via drag-drop
    context.read<TaskBloc>().add(ToggleTaskStatusEvent(taskId));
  }

  void _onDeleteTask(String taskId) {
    context.read<TaskBloc>().add(DeleteTaskEvent(taskId));
  }

  void _onEditTask(String taskId) {
    AppRouter.navigateToEditTask(context, taskId);
  }

  String _getFormattedDate() {
    final now = DateTime.now();
    final day = now.day.toString().padLeft(2, '0');
    final months = ['JAN', 'FEB', 'MAR', 'APR', 'MAY', 'JUN', 'JUL', 'AUG', 'SEP', 'OCT', 'NOV', 'DEC'];
    final monthStr = months[now.month - 1];
    return '${monthStr.substring(0, 3)} $day';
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
        bottom: false,
        child: BlocListener<TaskBloc, TaskState>(
          listener: (context, state) {
            // Show error messages if any
            if (state.errorMessage != null) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.errorMessage!),
                  backgroundColor: LightColors.error,
                  duration: const Duration(seconds: 2),
                ),
              );
            }
          },
          child: SingleChildScrollView(
            child: Column(
              children: [
                // Top App Header Section
                _buildTopHeader(),

                SizedBox(height: AppSpacing.lg),

                // Task Statistics Strip (from Bloc state)
                _buildStatisticsStrip(),

                SizedBox(height: AppSpacing.lg),

                // Search Bar
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                  child: TaskSearchBar(
                    onSearchChanged: _onSearchChanged,
                    initialValue: _searchQuery,
                  ),
                ),

                SizedBox(height: AppSpacing.md),

                // Status Filter Pills
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        _buildStatusFilterButton(
                          label: 'All',
                          isActive: _selectedStatus == TaskStatus.all,
                          onTap: () {
                            setState(() => _selectedStatus = TaskStatus.all);
                            _onStatusSelected(null);
                          },
                        ),
                        SizedBox(width: AppSpacing.md),
                        _buildStatusFilterButton(
                          label: 'Pending',
                          isActive: _selectedStatus == TaskStatus.pending,
                          onTap: () {
                            setState(() => _selectedStatus = TaskStatus.pending);
                            _onStatusSelected(TaskStatusEntity.pending);
                          },
                        ),
                        SizedBox(width: AppSpacing.md),
                        _buildStatusFilterButton(
                          label: 'Completed',
                          isActive: _selectedStatus == TaskStatus.completed,
                          onTap: () {
                            setState(() => _selectedStatus = TaskStatus.completed);
                            _onStatusSelected(TaskStatusEntity.completed);
                          },
                        ),
                      ],
                    ),
                  ),
                ),

                SizedBox(height: AppSpacing.md),

                // Priority Filter Pills
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        _buildPriorityFilterButton(
                          label: 'All',
                          isActive: _selectedPriority == TaskPriority.all,
                          onTap: () {
                            setState(() => _selectedPriority = TaskPriority.all);
                            _onPrioritySelected(null);
                          },
                        ),
                        SizedBox(width: AppSpacing.md),
                        _buildPriorityFilterButton(
                          label: 'Low',
                          isActive: _selectedPriority == TaskPriority.low,
                          onTap: () {
                            setState(() => _selectedPriority = TaskPriority.low);
                            _onPrioritySelected(TaskPriorityEntity.low);
                          },
                        ),
                        SizedBox(width: AppSpacing.md),
                        _buildPriorityFilterButton(
                          label: 'Medium',
                          isActive: _selectedPriority == TaskPriority.medium,
                          onTap: () {
                            setState(() => _selectedPriority = TaskPriority.medium);
                            _onPrioritySelected(TaskPriorityEntity.medium);
                          },
                        ),
                        SizedBox(width: AppSpacing.md),
                        _buildPriorityFilterButton(
                          label: 'High',
                          isActive: _selectedPriority == TaskPriority.high,
                          onTap: () {
                            setState(() => _selectedPriority = TaskPriority.high);
                            _onPrioritySelected(TaskPriorityEntity.high);
                          },
                        ),
                      ],
                    ),
                  ),
                ),

                SizedBox(height: AppSpacing.xl),

                // Drag & Drop Zone for Completing Tasks
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                  child: TaskDragDropZone(
                    onTaskDropped: _onTaskDropped,
                  ),
                ),

                SizedBox(height: AppSpacing.xl),

                // Task List (displays from Bloc state)
                _buildTaskList(),

                SizedBox(height: AppSpacing.xl),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: CustomNavBar(
          currentTab: _currentTab,
          onTabChanged: _onNavBarTabChanged,
          onAddTaskPressed: _onAddTaskPressed,
        ),
      ),
    );
  }

  /// Build task list from Bloc state
  Widget _buildTaskList() {
    return BlocBuilder<TaskBloc, TaskState>(
      builder: (context, state) {
        // Show loading indicator
        if (state.isLoading) {
          return Padding(
            padding: EdgeInsets.symmetric(vertical: AppSpacing.xl),
            child: const CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation(LightColors.primary),
            ),
          );
        }

        // Show empty state if no tasks
        if (state.filteredTasks.isEmpty) {
          return Padding(
            padding: EdgeInsets.symmetric(
              horizontal: AppSpacing.lg,
              vertical: AppSpacing.xl,
            ),
            child: Column(
              children: [
                Icon(
                  Icons.inbox_outlined,
                  size: 48,
                  color: LightColors.onSurfaceVariant,
                ),
                SizedBox(height: AppSpacing.lg),
                Text(
                  'No tasks yet',
                  style: AppTextStyles.headlineMedium.copyWith(
                    color: LightColors.onBackground,
                  ),
                ),
                SizedBox(height: AppSpacing.sm),
                Text(
                  'Create your first task to get started',
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: LightColors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          );
        }

        // Show list of task cards
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: AppSpacing.lg),
          child: ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: state.filteredTasks.length,
            itemBuilder: (context, index) {
              final task = state.filteredTasks[index];
              final isOverdue = task.dueDate.isBefore(DateTime.now()) &&
                  task.status == TaskStatusEntity.pending;

              return Padding(
                padding: EdgeInsets.only(bottom: AppSpacing.lg),
                child: TaskCard(
                  taskId: task.id,
                  title: task.title,
                  description: task.description,
                  priority: _mapTaskPriorityToCardPriority(task.priority),
                  isCompleted: task.status == TaskStatusEntity.completed,
                  isOverdue: isOverdue,
                  dueDate: task.dueDate,
                  onEdit: () => _onEditTask(task.id),
                  onDelete: () => _onDeleteTask(task.id),
                  onToggleComplete: (_) => _onTaskDropped(task.id),
                ),
              );
            },
          ),
        );
      },
    );
  }

  /// Build statistics strip from Bloc state
  Widget _buildStatisticsStrip() {
    return BlocBuilder<TaskBloc, TaskState>(
      builder: (context, state) {
        final stats = state.statistics;
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: AppSpacing.lg),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildStatItem(
                label: 'Total',
                value: stats.totalTasks.toString(),
                color: LightColors.primary,
              ),
              _buildStatItem(
                label: 'Done',
                value: stats.completedTasks.toString(),
                color: LightColors.success,
              ),
              _buildStatItem(
                label: 'Pending',
                value: stats.pendingTasks.toString(),
                color: LightColors.warning,
              ),
              _buildStatItem(
                label: 'Urgent',
                value: stats.highPriorityTasks.toString(),
                color: LightColors.error,
              ),
            ],
          ),
        );
      },
    );
  }

  /// Build individual stat item
  Widget _buildStatItem({
    required String label,
    required String value,
    required Color color,
  }) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: LightColors.surfaceContainerLowest,
          borderRadius: BorderRadius.circular(AppRadius.md),
          border: Border.all(
            color: LightColors.outlineVariant,
            width: 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              value,
              style: AppTextStyles.headlineMedium.copyWith(
                color: color,
              ),
            ),
            SizedBox(height: AppSpacing.xs),
            Text(
              label,
              style: AppTextStyles.labelSmall.copyWith(
                color: LightColors.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Build status filter button
  Widget _buildStatusFilterButton({
    required String label,
    required bool isActive,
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
          color: isActive ? LightColors.primaryContainer : LightColors.surfaceContainerLow,
          border: Border.all(
            color: isActive ? LightColors.primary : LightColors.outlineVariant,
            width: 1,
          ),
          borderRadius: BorderRadius.circular(AppRadius.full),
        ),
        child: Text(
          label,
          style: AppTextStyles.labelMedium.copyWith(
            color: isActive ? LightColors.onPrimaryContainer : LightColors.onSurfaceVariant,
          ),
        ),
      ),
    );
  }

  /// Build priority filter button
  Widget _buildPriorityFilterButton({
    required String label,
    required bool isActive,
    required VoidCallback onTap,
  }) {
    Color getColor() {
      if (label == 'Low') return PriorityColors.low;
      if (label == 'Medium') return PriorityColors.medium;
      if (label == 'High') return PriorityColors.high;
      return LightColors.primary;
    }

    final color = getColor();

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.xs,
        ),
        decoration: BoxDecoration(
          color: isActive ? color.withValues(alpha: 0.2) : LightColors.surfaceContainerLow,
          border: Border.all(
            color: isActive ? color : LightColors.outlineVariant,
            width: 1,
          ),
          borderRadius: BorderRadius.circular(AppRadius.full),
        ),
        child: Text(
          label,
          style: AppTextStyles.labelMedium.copyWith(
            color: isActive ? color : LightColors.onSurfaceVariant,
          ),
        ),
      ),
    );
  }

  /// Build Top Header with Date, Title, Sort, and Dark Mode
  Widget _buildTopHeader() {
    return Container(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.xl,
        AppSpacing.lg,
        AppSpacing.md,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Left Column - Date & Title
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _getFormattedDate(),
                style: AppTextStyles.labelSmall.copyWith(
                  color: LightColors.onSurfaceVariant,
                ),
              ),
              SizedBox(height: AppSpacing.xs),
              Text(
                TextStrings.myTasks,
                style: AppTextStyles.headlineLarge.copyWith(
                  color: LightColors.onBackground,
                ),
              ),
            ],
          ),

          // Right Column - Sort Chip
          GestureDetector(
            onTap: _toggleSort,
            child: Container(
              padding: EdgeInsets.symmetric(
                horizontal: AppSpacing.md,
                vertical: AppSpacing.xs,
              ),
              decoration: BoxDecoration(
                color: LightColors.surfaceContainerLowest,
                borderRadius: BorderRadius.circular(AppRadius.full),
                border: Border.all(
                  color: LightColors.outlineVariant,
                  width: 1,
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.swap_vert,
                    size: 16,
                    color: LightColors.primary,
                  ),
                  SizedBox(width: AppSpacing.xs),
                  Text(
                    _sortBy,
                    style: AppTextStyles.labelMedium.copyWith(
                      color: LightColors.onBackground,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Map domain layer TaskPriorityEntity to presentation layer TaskPriority
  TaskPriority _mapTaskPriorityToCardPriority(TaskPriorityEntity priority) {
    switch (priority) {
      case TaskPriorityEntity.high:
        return TaskPriority.high;
      case TaskPriorityEntity.medium:
        return TaskPriority.medium;
      case TaskPriorityEntity.low:
        return TaskPriority.low;
    }
  }
}
