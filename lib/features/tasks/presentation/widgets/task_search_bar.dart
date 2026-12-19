import 'package:flutter/material.dart';
import 'package:taskmanagement/core/constants/color_constants.dart';
import 'package:taskmanagement/core/constants/text_constants.dart';
import 'package:taskmanagement/core/constants/app_constants.dart';

class TaskSearchBar extends StatefulWidget {
  final Function(String) onSearchChanged;
  final String initialValue;

  const TaskSearchBar({
    Key? key,
    required this.onSearchChanged,
    this.initialValue = '',
  }) : super(key: key);

  @override
  State<TaskSearchBar> createState() => _TaskSearchBarState();
}

class _TaskSearchBarState extends State<TaskSearchBar> {
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialValue);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    
    return TextField(
      controller: _controller,
      onChanged: widget.onSearchChanged,
      style: AppTextStyles.bodyMedium.copyWith(
        color: LightColors.onBackground,
      ),
      decoration: InputDecoration(
        hintText: TextStrings.searchTasksPlaceholder,
        hintStyle: AppTextStyles.bodyMedium.copyWith(
          color: LightColors.onSurfaceVariant,
        ),
        prefixIcon: Padding(
          padding: EdgeInsets.only(right: AppSpacing.sm),
          child: Icon(
            Icons.search,
            size: 20,
            color: LightColors.onSurfaceVariant,
          ),
        ),
        prefixIconConstraints: BoxConstraints(
          minWidth: 36,
          minHeight: 36,
        ),
        filled: true,
        fillColor: isDarkMode ? DarkColors.surfaceContainer : LightColors.surfaceContainerLowest,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
          borderSide: BorderSide(
            color: isDarkMode ? DarkColors.outlineVariant : LightColors.outlineVariant,
            width: 1,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
          borderSide: BorderSide(
            color: isDarkMode ? DarkColors.outlineVariant : LightColors.outlineVariant,
            width: 1,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
          borderSide: BorderSide(
            color: LightColors.primary,
            width: 1,
          ),
        ),
        contentPadding: EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.sm,
        ),
      ),
    );
  }
}
