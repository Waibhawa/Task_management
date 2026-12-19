import 'package:flutter/material.dart';
import 'package:taskmanagement/core/constants/color_constants.dart';
import 'package:taskmanagement/core/constants/text_constants.dart';
import 'package:taskmanagement/core/constants/app_constants.dart';
import 'package:taskmanagement/core/router/router.dart';

class TaskDetailsPage extends StatefulWidget {
  final String taskId;

  const TaskDetailsPage({
    Key? key,
    required this.taskId,
  }) : super(key: key);

  @override
  State<TaskDetailsPage> createState() => _TaskDetailsPageState();
}

class _TaskDetailsPageState extends State<TaskDetailsPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: LightColors.background,
      appBar: AppBar(
        backgroundColor: LightColors.background,
        elevation: 0,
        title: Text(
          TextStrings.taskDetails,
          style: AppTextStyles.headlineMedium.copyWith(
            color: LightColors.onBackground,
          ),
        ),
        centerTitle: false,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: LightColors.onBackground,
          onPressed: () {
            AppRouter.pop(context);
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            color: LightColors.onBackground,
            onPressed: () {
              AppRouter.navigateToEditTask(context, widget.taskId);
            },
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(AppSpacing.lg),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Task Details Screen',
                style: AppTextStyles.headlineLarge.copyWith(
                  color: LightColors.onBackground,
                ),
              ),
              SizedBox(height: AppSpacing.sm),
              Text(
                'Task ID: ${widget.taskId}',
                style: AppTextStyles.bodyMedium.copyWith(
                  color: LightColors.onSurfaceVariant,
                ),
              ),
              SizedBox(height: AppSpacing.xl),
              ElevatedButton(
                onPressed: () {
                  AppRouter.pop(context);
                },
                child: Text(TextStrings.close),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
