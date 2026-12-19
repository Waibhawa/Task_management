import 'package:flutter/material.dart';
import 'package:taskmanagement/core/constants/color_constants.dart';
import 'package:taskmanagement/core/constants/text_constants.dart';
import 'package:taskmanagement/core/constants/app_constants.dart';

enum NavBarTab { tasks, stats }

class CustomNavBar extends StatefulWidget {
  final Function(NavBarTab tab) onTabChanged;
  final VoidCallback onAddTaskPressed;
  final NavBarTab currentTab;

  const CustomNavBar({
    Key? key,
    required this.onTabChanged,
    required this.onAddTaskPressed,
    this.currentTab = NavBarTab.tasks,
  }) : super(key: key);

  @override
  State<CustomNavBar> createState() => _CustomNavBarState();
}

class _CustomNavBarState extends State<CustomNavBar> {
  late NavBarTab _currentTab;

  @override
  void initState() {
    super.initState();
    _currentTab = widget.currentTab;
  }

  @override
  void didUpdateWidget(CustomNavBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.currentTab != widget.currentTab) {
      _currentTab = widget.currentTab;
    }
  }

  void _handleTabChange(NavBarTab tab) {
    setState(() {
      _currentTab = tab;
    });
    widget.onTabChanged(tab);
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final backgroundColor =
        isDarkMode ? DarkColors.surfaceContainerLow : LightColors.surfaceContainerLowest;
    final borderColor = isDarkMode ? DarkColors.outlineVariant : LightColors.outlineVariant;
    final inactiveColor = isDarkMode ? DarkColors.onSurfaceVariant : LightColors.onSurfaceVariant;
    final activeColor = isDarkMode ? DarkColors.primary : LightColors.secondary;

    return Container(
      decoration: BoxDecoration(
        color: backgroundColor,
        border: Border(
          top: BorderSide(
            color: borderColor,
            width: 1,
          ),
        ),
      ),
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.md,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          // Left Tab — Tasks
          _buildNavTab(
            icon: Icons.checklist,
            label: 'Tasks',
            isActive: _currentTab == NavBarTab.tasks,
            activeColor: activeColor,
            inactiveColor: inactiveColor,
            onTap: () => _handleTabChange(NavBarTab.tasks),
          ),

          // Center Action — Add Task Button
          _buildAddTaskButton(
            activeColor: activeColor,
            isDarkMode: isDarkMode,
          ),

          // Right Tab — Stats
          _buildNavTab(
            icon: Icons.bar_chart,
            label: 'Stats',
            isActive: _currentTab == NavBarTab.stats,
            activeColor: activeColor,
            inactiveColor: inactiveColor,
            onTap: () => _handleTabChange(NavBarTab.stats),
          ),
        ],
      ),
    );
  }

  /// Build individual navigation tab
  Widget _buildNavTab({
    required IconData icon,
    required String label,
    required bool isActive,
    required Color activeColor,
    required Color inactiveColor,
    required VoidCallback onTap,
  }) {
    final color = isActive ? activeColor : inactiveColor;

    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: AppSpacing.xs),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                size: 22,
                color: color,
              ),
              SizedBox(height: AppSpacing.xs),
              Text(
                label,
                style: AppTextStyles.labelMedium.copyWith(
                  color: color,
                ),
              ),
              SizedBox(height: AppSpacing.xs),
              // Underline indicator
              Container(
                height: 2,
                width: 30,
                decoration: BoxDecoration(
                  color: isActive ? color : Colors.transparent,
                  borderRadius: BorderRadius.circular(1),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Build Add Task button
  Widget _buildAddTaskButton({
    required Color activeColor,
    required bool isDarkMode,
  }) {
    final buttonColor = isDarkMode ? DarkColors.primary : LightColors.primary;
    final textColor = isDarkMode ? DarkColors.onPrimary : LightColors.onPrimary;

    return GestureDetector(
      onTap: widget.onAddTaskPressed,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: AnimatedScale(
          scale: 1.0,
          duration: AppDurations.short,
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: AppSpacing.md,
            ),
            decoration: BoxDecoration(
              color: buttonColor,
              borderRadius: BorderRadius.circular(AppRadius.full),
              boxShadow: [
                BoxShadow(
                  color: buttonColor.withValues(alpha: 0.3),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.add,
                  size: 20,
                  color: textColor,
                ),
                SizedBox(width: AppSpacing.xs),
                Text(
                  'Add task',
                  style: AppTextStyles.labelLarge.copyWith(
                    color: textColor,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
