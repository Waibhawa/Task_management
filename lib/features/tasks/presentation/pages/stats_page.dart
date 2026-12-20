import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskmanagement/core/constants/app_constants.dart';
import 'package:taskmanagement/core/constants/color_constants.dart';
import 'package:taskmanagement/core/constants/text_constants.dart';
import 'package:taskmanagement/core/router/router.dart';
import 'package:taskmanagement/core/theme/theme_bloc.dart';
import 'package:taskmanagement/core/theme/theme_event.dart';
import 'package:taskmanagement/core/theme/theme_state.dart';
import 'package:taskmanagement/core/widgets/custom_nav_bar.dart';
import 'package:taskmanagement/features/tasks/presentation/bloc/task_bloc.dart';
import 'package:taskmanagement/features/tasks/presentation/bloc/task_state.dart';
import 'package:taskmanagement/features/tasks/presentation/widgets/stats_charts.dart';
import 'package:taskmanagement/features/tasks/presentation/widgets/task_list_widgets.dart';

class StatsPage extends StatefulWidget {
  const StatsPage({Key? key}) : super(key: key);

  @override
  State<StatsPage> createState() => _StatsPageState();
}

class _StatsPageState extends State<StatsPage> {
  NavBarTab _currentTab = NavBarTab.stats;

  void _onNavBarTabChanged(NavBarTab tab) {
    setState(() {
      _currentTab = tab;
    });

    if (tab == NavBarTab.tasks) {
      AppRouter.navigateToTaskList(context);
    } else if (tab == NavBarTab.stats) {
      // Already on stats page
    }
  }

  void _onAddTaskPressed() {
    AppRouter.navigateToAddTask(context);
  }

  void _toggleDarkMode() {
    // Emit toggle event to ThemeBloc
    context.read<ThemeBloc>().add(const ToggleDarkModeEvent());
  }

  String _getFormattedDate() {
    final now = DateTime.now();
    final day = now.day.toString().padLeft(2, '0');
    final months = ['JAN', 'FEB', 'MAR', 'APR', 'MAY', 'JUN', 'JUL', 'AUG', 'SEP', 'OCT', 'NOV', 'DEC'];
    final monthStr = months[now.month - 1];
    final dayOfWeek = ['SUN', 'MON', 'TUE', 'WED', 'THU', 'FRI', 'SAT'][now.weekday % 7];
    return '$dayOfWeek, $monthStr $day';
  }

  @override
  Widget build(BuildContext context) {
    final bgColor = AppColors.getBackgroundColor(context);

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        toolbarHeight: 0,
      ),
      body: SafeArea(
        child: BlocBuilder<TaskBloc, TaskState>(
          builder: (context, state) {
            return SingleChildScrollView(
              child: Column(
                children: [
                  // Header
                  _buildHeader(),

                  SizedBox(height: AppSpacing.xl),

                  // Summary Stats
                  _buildSummaryStats(state.statistics),

                  SizedBox(height: AppSpacing.xl),

                  // Completion Pie Chart
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                    child: TaskCompletionPieChart(
                      statistics: state.statistics,
                    ),
                  ),

                  SizedBox(height: AppSpacing.xl),

                  // Priority Bar Chart
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                    child: TaskPriorityBarChart(
                      statistics: state.statistics,
                    ),
                  ),

                  SizedBox(height: AppSpacing.xl),

                  // Additional Insights
                  _buildInsights(state.statistics),

                  SizedBox(height: AppSpacing.xl),
                ],
              ),
            );
          },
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

  /// Build page header with title, sort chip, and dark mode button
  Widget _buildHeader() {
    return BlocBuilder<ThemeBloc, ThemeState>(
      builder: (context, themeState) {
        final titleColor = AppColors.getOnBackgroundColor(context);
        final chipBgColor = AppColors.getCardColor(context);
        final chipBorderColor = AppColors.getBorderColor(context);
        final chipTextColor = AppColors.getOnBackgroundColor(context);
        final chipIconColor = AppColors.getPrimaryColor(context);
        final dateColor = AppColors.getLabelColor(context);

        return Container(
          padding: const EdgeInsets.fromLTRB(16, 24, 16, 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Left Column - Date Eyebrow & Title
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Date Eyebrow: "SAT, DEC 19"
                  Text(
                    _getFormattedDate(),
                    style: TextStyle(
                      fontFamily: 'Instrument Sans',
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      height: 14 / 12,
                      letterSpacing: 0.3,
                      color: dateColor,
                    ),
                  ),
                  const SizedBox(height: 4),
                  // Page Title: "Statistics"
                  Text(
                    'Statistics',
                    style: TextStyle(
                      fontFamily: 'Space Grotesk',
                      fontSize: 28,
                      fontWeight: FontWeight.w700,
                      height: 34 / 28,
                      letterSpacing: -0.3,
                      color: titleColor,
                    ),
                  ),
                ],
              ),
              // Right Column - Dark Mode Button Only
              GestureDetector(
                onTap: _toggleDarkMode,
                child: Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: chipBgColor,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: chipBorderColor,
                      width: 1,
                    ),
                  ),
                  child: Icon(
                    themeState.isDarkMode ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
                    size: 18,
                    color: themeState.isDarkMode ? chipIconColor : dateColor,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  /// Build summary stats row (reusing StatCard and CompletedStatCard from task_list_widgets)
  Widget _buildSummaryStats(TaskStatistics statistics) {
    return BlocBuilder<TaskBloc, TaskState>(
      builder: (context, state) {
        final completedColor = AppColors.getPrimaryColor(context);

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              StatCard(
                label: TextStrings.total,
                value: statistics.totalTasks.toString(),
                valueColor: AppColors.getOnBackgroundColor(context),
              ),
              const SizedBox(width: 12),
              StatCard(
                label: TextStrings.pending,
                value: statistics.pendingTasks.toString(),
                valueColor: AppColors.getOnBackgroundColor(context),
              ),
              const SizedBox(width: 12),
              CompletedStatCard(
                label: 'Completed',
                value: statistics.completedTasks.toString(),
                valueColor: completedColor,
                isDragging: false,
                onTaskDropped: (_) {}, // No-op for stats page
              ),
            ],
          ),
        );
      },
    );
  }

  /// Build additional insights
  Widget _buildInsights(TaskStatistics statistics) {
    return Builder(
      builder: (context) {
        final bgColor = AppColors.getCardColor(context);
        final borderColor = AppColors.getBorderColor(context);
        final titleColor = AppColors.getOnBackgroundColor(context);
        final labelColor = AppColors.getLabelColor(context);

        return Padding(
          padding: EdgeInsets.symmetric(horizontal: AppSpacing.lg),
          child: Container(
            padding: EdgeInsets.all(AppSpacing.lg),
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(AppRadius.lg),
              border: Border.all(
                color: borderColor,
                width: 1,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Quick Insights',
                  style: TextStyle(
                    fontFamily: 'Space Grotesk',
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: titleColor,
                  ),
                ),
                SizedBox(height: AppSpacing.lg),
                _buildInsightItem(
                  'Completion Rate',
                  '${statistics.completionPercentage.toStringAsFixed(1)}%',
                  const Color(0xFF7C3AED),
                ),
                SizedBox(height: AppSpacing.md),
                _buildInsightItem(
                  'High Priority Tasks',
                  statistics.highPriorityTasks.toString(),
                  const Color(0xFFBA1A1A),
                ),
                SizedBox(height: AppSpacing.md),
                _buildInsightItem(
                  'Average Completion',
                  statistics.totalTasks == 0
                      ? '0'
                      : ((statistics.completedTasks / statistics.totalTasks) * 100)
                          .toStringAsFixed(0),
                  LightColors.primary,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  /// Build individual insight item
  Widget _buildInsightItem(String label, String value, Color color) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontFamily: 'Instrument Sans',
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Color(0xFF475569),
          ),
        ),
        Container(
          padding: EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.xs,
          ),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            value,
            style: TextStyle(
              fontFamily: 'Space Grotesk',
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
        ),
      ],
    );
  }
}
