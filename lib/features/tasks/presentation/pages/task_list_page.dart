import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskmanagement/core/constants/color_constants.dart';
import 'package:taskmanagement/core/constants/text_constants.dart';
import 'package:taskmanagement/core/constants/app_constants.dart';
import 'package:taskmanagement/core/router/router.dart';
import 'package:taskmanagement/core/theme/theme_bloc.dart';
import 'package:taskmanagement/core/theme/theme_event.dart';
import 'package:taskmanagement/core/theme/theme_state.dart';
import 'package:taskmanagement/core/widgets/custom_nav_bar.dart';
import 'package:taskmanagement/features/tasks/domain/entities/task.dart';
import 'package:taskmanagement/features/tasks/presentation/bloc/task_bloc.dart';
import 'package:taskmanagement/features/tasks/presentation/bloc/task_event.dart';
import 'package:taskmanagement/features/tasks/presentation/bloc/task_state.dart';
import 'package:taskmanagement/features/tasks/presentation/widgets/task_card.dart';
import 'package:taskmanagement/features/tasks/presentation/widgets/task_priority_filter.dart';
import 'package:taskmanagement/features/tasks/presentation/widgets/delete_confirmation_dialog.dart';
import 'package:taskmanagement/features/tasks/presentation/widgets/task_shimmer_loader.dart';
import 'package:taskmanagement/features/tasks/presentation/widgets/task_list_widgets.dart';
import 'package:taskmanagement/features/tasks/presentation/widgets/task_action_snackbar.dart';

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
  bool _isDragging = false; // Track if any card is being dragged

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
      // Already on tasks
    } else if (tab == NavBarTab.stats) {
      AppRouter.navigateToStats(context);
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

    // Emit sort event to Bloc based on the selected sort option
    if (_sortBy == TextStrings.sortByDueDate) {
      context.read<TaskBloc>().add(
        const SortTasksEvent(TaskSortField.dueDate, ascending: false),
      );
    } else {
      context.read<TaskBloc>().add(
        const SortTasksEvent(TaskSortField.priority, ascending: false),
      );
    }
  }

  void _toggleDarkMode() {
    // Emit toggle event to ThemeBloc
    context.read<ThemeBloc>().add(const ToggleDarkModeEvent());
  }

  Future<void> _onRefresh() async {
    // Reload tasks from Bloc
    context.read<TaskBloc>().add(const LoadTasks());
    
    // Wait until loading is complete by listening to the bloc state
    final taskBloc = context.read<TaskBloc>();
    
    // Keep waiting while isLoading is true
    while (taskBloc.state.isLoading) {
      await Future.delayed(const Duration(milliseconds: 100));
    }
  }

  void _onTaskDropped(String taskId) {
    // Mark task as completed via drag-drop
    context.read<TaskBloc>().add(ToggleTaskStatusEvent(taskId));
  }

  void _onDeleteTask(String taskId) {
    // Find the task to show in dialog
    final task = context.read<TaskBloc>().state.tasks.firstWhere(
          (t) => t.id == taskId,
          orElse: () => null as dynamic,
        ) as Task?;

    if (task == null) return;

    // Show delete confirmation dialog
    showDeleteConfirmationDialog(
      context,
      task: task,
      onConfirm: () {
        context.read<TaskBloc>().add(DeleteTaskEvent(taskId));
        
        // Show success snackbar
        showTaskActionSnackbar(
          context,
          actionType: TaskActionType.deleted,
        );
      },
    );
  }

  void _onEditTask(String taskId) {
    AppRouter.navigateToEditTask(context, taskId);
  }

  void _navigateToTaskDetail(String taskId) {
    AppRouter.navigateToTaskDetails(context, taskId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.getBackgroundColor(context),
      appBar: AppBar(
        backgroundColor: AppColors.getBackgroundColor(context),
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
          child: Column(
            children: [
              // ===== FIXED HEADER SECTION (NOT SCROLLABLE) =====
              // 1. Top App Header Section
              BlocBuilder<ThemeBloc, ThemeState>(
                builder: (context, themeState) {
                  return PageHeader(
                    title: TextStrings.myTasks,
                    sortBy: _sortBy,
                    isDarkMode: themeState.isDarkMode,
                    onSortTap: _toggleSort,
                    onThemeToggleTap: _toggleDarkMode,
                  );
                },
              ),

              // 2. Task Statistics Strip (inline to allow drag detection)
              const SizedBox(height: 16),
              BlocBuilder<TaskBloc, TaskState>(
                builder: (context, state) {
                  final stats = state.statistics;
                  final completedColor = AppColors.getPrimaryColor(context);

                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        StatCard(
                          label: TextStrings.total,
                          value: stats.totalTasks.toString(),
                          valueColor: AppColors.getOnBackgroundColor(context),
                        ),
                        const SizedBox(width: 12),
                        StatCard(
                          label: TextStrings.pending,
                          value: stats.pendingTasks.toString(),
                          valueColor: AppColors.getOnBackgroundColor(context),
                        ),
                        const SizedBox(width: 12),
                        CompletedStatCard(
                          label: 'Completed',
                          value: stats.completedTasks.toString(),
                          valueColor: completedColor,
                          isDragging: _isDragging,
                          onTaskDropped: _onTaskDropped,
                        ),
                      ],
                    ),
                  );
                },
              ),

              // ===== SCROLLABLE CONTENT AREA (CARDS DRAGGABLE) =====
              Expanded(
                child: RefreshIndicator(
                  onRefresh: _onRefresh,
                  color: LightColors.primary,
                  backgroundColor: LightColors.surfaceContainerLowest,
                  child: SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    child: Column(
                      children: [
                        // 3. Search & Filters Section (now scrollable)
                        const SizedBox(height: 16),
                        TaskSearchBar(onChanged: _onSearchChanged),

                        const SizedBox(height: 12),
                        _buildStatusFilterRow(context),

                        const SizedBox(height: 12),
                        _buildPriorityFilterRow(context),

                        const SizedBox(height: 32),

                        // Task List (displays from Bloc state)
                        _buildTaskList(),

                        SizedBox(height: AppSpacing.xl),
                      ],
                    ),
                  ),
                ),
              ),
            ],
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

  /// Build Status Filter Row with StatusFilterPill widgets
  Widget _buildStatusFilterRow(BuildContext context) {
    final labelColor = AppColors.getLabelColor(context);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            Text(
              'Status:',
              style: TextStyle(
                fontFamily: 'Instrument Sans',
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: labelColor,
              ),
            ),
            const SizedBox(width: 12),
            StatusFilterPill(
              label: 'All',
              isActive: _selectedStatus == TaskStatus.all,
              onTap: () {
                setState(() => _selectedStatus = TaskStatus.all);
                _onStatusSelected(null);
              },
            ),
            const SizedBox(width: 8),
            StatusFilterPill(
              label: 'Pending',
              isActive: _selectedStatus == TaskStatus.pending,
              onTap: () {
                setState(() => _selectedStatus = TaskStatus.pending);
                _onStatusSelected(TaskStatusEntity.pending);
              },
            ),
            const SizedBox(width: 8),
            StatusFilterPill(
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
    );
  }

  /// Build Priority Filter Row with PriorityFilterPill widgets
  Widget _buildPriorityFilterRow(BuildContext context) {
    final labelColor = AppColors.getLabelColor(context);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            Text(
              TextStrings.filterPriorityLabel,
              style: TextStyle(
                fontFamily: 'Instrument Sans',
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: labelColor,
              ),
            ),
            const SizedBox(width: 12),
            PriorityFilterPill(
              label: 'All',
              isActive: _selectedPriority == TaskPriority.all,
              onTap: () {
                setState(() => _selectedPriority = TaskPriority.all);
                _onPrioritySelected(null);
              },
            ),
            const SizedBox(width: 8),
            PriorityFilterPill(
              label: 'High',
              isActive: _selectedPriority == TaskPriority.high,
              customColor: const Color(0xFFBA1A1A),
              onTap: () {
                setState(() => _selectedPriority = TaskPriority.high);
                _onPrioritySelected(TaskPriorityEntity.high);
              },
            ),
            const SizedBox(width: 8),
            PriorityFilterPill(
              label: 'Medium',
              isActive: _selectedPriority == TaskPriority.medium,
              customColor: const Color(0xFFB45309),
              onTap: () {
                setState(() => _selectedPriority = TaskPriority.medium);
                _onPrioritySelected(TaskPriorityEntity.medium);
              },
            ),
            const SizedBox(width: 8),
            PriorityFilterPill(
              label: 'Low',
              isActive: _selectedPriority == TaskPriority.low,
              customColor: const Color(0xFF0D9488),
              onTap: () {
                setState(() => _selectedPriority = TaskPriority.low);
                _onPrioritySelected(TaskPriorityEntity.low);
              },
            ),
          ],
        ),
      ),
    );
  }

  /// Build task list from Bloc state
  Widget _buildTaskList() {
    return BlocBuilder<TaskBloc, TaskState>(
      builder: (context, state) {
        // Show shimmer loading effect while loading
        if (state.isLoading) {
          return Padding(
            padding: EdgeInsets.symmetric(horizontal: AppSpacing.lg),
            child: TaskShimmerLoader(itemCount: 3),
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
                  onDragStateChanged: (isDragging) {
                    setState(() => _isDragging = isDragging);
                  },
                  onTap: () => _navigateToTaskDetail(task.id),
                ),
              );
            },
          ),
        );
      },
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
