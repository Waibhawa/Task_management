import 'package:flutter/material.dart';
import 'package:taskmanagement/core/constants/color_constants.dart';
import 'package:taskmanagement/core/constants/text_constants.dart';
import 'package:taskmanagement/core/constants/app_constants.dart';
import 'package:taskmanagement/core/router/router.dart';

class AddEditTaskPage extends StatefulWidget {
  final String? taskId;

  const AddEditTaskPage({Key? key, this.taskId}) : super(key: key);

  @override
  State<AddEditTaskPage> createState() => _AddEditTaskPageState();
}

class _AddEditTaskPageState extends State<AddEditTaskPage> {
  late bool isEditMode;

  @override
  void initState() {
    super.initState();
    isEditMode = widget.taskId != null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: LightColors.background,
      appBar: AppBar(
        backgroundColor: LightColors.background,
        elevation: 0,
        title: Text(
          isEditMode ? TextStrings.editTask : TextStrings.addTask,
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
      ),
      body: Padding(
        padding: EdgeInsets.all(AppSpacing.lg),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                isEditMode ? 'Edit Task Screen' : 'Add Task Screen',
                style: AppTextStyles.headlineLarge.copyWith(
                  color: LightColors.onBackground,
                ),
              ),
              SizedBox(height: AppSpacing.xl),
              ElevatedButton(
                onPressed: () {
                  AppRouter.navigateToTaskList(context);
                },
                child: Text(TextStrings.save),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
