import 'package:flutter/material.dart';
import 'package:taskmanagement/core/constants/color_constants.dart';
import 'package:taskmanagement/core/constants/text_constants.dart';
import 'package:taskmanagement/core/constants/app_constants.dart';
import 'package:taskmanagement/core/router/router.dart';
import 'package:taskmanagement/core/widgets/custom_nav_bar.dart';
import 'package:taskmanagement/features/tasks/presentation/widgets/task_search_bar.dart';
import 'package:taskmanagement/features/tasks/presentation/widgets/task_status_filter.dart';
import 'package:taskmanagement/features/tasks/presentation/widgets/task_priority_filter.dart';
import 'package:taskmanagement/features/tasks/presentation/widgets/task_drag_drop_zone.dart';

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
    setState(() {
      _searchQuery = query;
    });
    // TODO: Implement search filtering
  }

  void _onStatusSelected(TaskStatus status) {
    setState(() {
      _selectedStatus = status;
    });
    // TODO: Implement status filtering
  }

  void _onPrioritySelected(TaskPriority priority) {
    setState(() {
      _selectedPriority = priority;
    });
    // TODO: Implement priority filtering
  }

  void _toggleSort() {
    setState(() {
      _sortBy = _sortBy == TextStrings.sortByDueDate
          ? TextStrings.sortByPriority
          : TextStrings.sortByDueDate;
    });
  }

  void _toggleDarkMode() {
    // TODO: Implement dark mode toggle
  }

  void _onTaskDropped(String taskId) {
    // TODO: Mark task as completed
    // Task marked as completed via drag-drop
  }

  String _getFormattedDate() {
    // Format: SAT, DEC 19
    final now = DateTime.now();
    final formatter = now.toString().split(' ')[0].toUpperCase();
    final day = now.day.toString().padLeft(2, '0');
    final months = ['JAN', 'FEB', 'MAR', 'APR', 'MAY', 'JUN', 'JUL', 'AUG', 'SEP', 'OCT', 'NOV', 'DEC'];
    final monthStr = months[now.month - 1];
    return '${formatter.split('-')[0]}, $monthStr $day';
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
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Top App Header Section
              _buildTopHeader(),

              SizedBox(height: AppSpacing.lg),

              // Task Statistics Strip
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
                child: TaskStatusFilter(
                  onStatusSelected: _onStatusSelected,
                  selectedStatus: _selectedStatus,
                ),
              ),

              SizedBox(height: AppSpacing.md),

              // Priority Filter Pills
              Padding(
                padding: EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                child: TaskPriorityFilter(
                  onPrioritySelected: _onPrioritySelected,
                  selectedPriority: _selectedPriority,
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

              // Task List (placeholder)
              Padding(
                padding: EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                child: Center(
                  child: Text(
                    'Task List Content',
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: LightColors.onSurfaceVariant,
                    ),
                  ),
                ),
              ),

              SizedBox(height: AppSpacing.xl),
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

          // Right Column - Sort Chip & Dark Mode Button
          Row(
            children: [
              // Sort Chip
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

              SizedBox(width: AppSpacing.md),

              // Dark Mode Button
              GestureDetector(
                onTap: _toggleDarkMode,
                child: Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: LightColors.surfaceContainerLowest,
                    border: Border.all(
                      color: LightColors.outlineVariant,
                      width: 1,
                    ),
                  ),
                  child: Center(
                    child: Icon(
                      Icons.dark_mode,
                      size: 18,
                      color: LightColors.onSurfaceVariant,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// Build Statistics Strip with Total, Pending, Completed
  Widget _buildStatisticsStrip() {
    final stats = [
      {'label': TextStrings.total, 'count': '5', 'color': LightColors.onBackground},
      {'label': TextStrings.pending, 'count': '3', 'color': LightColors.primary},
      {'label': TextStrings.completed, 'count': '2', 'color': LightColors.secondary},
    ];

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.lg),
      child: Row(
        children: List.generate(
          stats.length,
          (index) {
            final stat = stats[index];
            return Expanded(
              child: Padding(
                padding: EdgeInsets.only(
                  right: index < stats.length - 1 ? AppSpacing.sm : 0,
                ),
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
                    children: [
                      Text(
                        stat['label'] as String,
                        style: AppTextStyles.labelMedium.copyWith(
                          color: LightColors.onSurfaceVariant,
                        ),
                      ),
                      SizedBox(height: AppSpacing.xs),
                      Text(
                        stat['count'] as String,
                        style: AppTextStyles.headlineMedium.copyWith(
                          color: stat['color'] as Color,
                          fontFamily: 'Space Grotesk',
                        ),
                      ),
                    ],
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
