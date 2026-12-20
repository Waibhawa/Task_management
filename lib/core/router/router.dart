import 'package:flutter/material.dart';
import 'package:taskmanagement/features/tasks/presentation/pages/splash_screen.dart';
import 'package:taskmanagement/features/tasks/presentation/pages/task_list_page.dart';
import 'package:taskmanagement/features/tasks/presentation/pages/add_task_page.dart';
import 'package:taskmanagement/features/tasks/presentation/pages/edit_task_page.dart';
import 'package:taskmanagement/features/tasks/presentation/pages/task_detail_page.dart';
import 'package:taskmanagement/features/tasks/presentation/pages/stats_page.dart';

/// App Router - Centralized navigation management
class AppRouter {
  static const String splash = '/';
  static const String taskList = '/task_list';
  static const String addTask = '/add_task';
  static const String editTask = '/edit_task';
  static const String taskDetails = '/task_details';
  static const String stats = '/stats';

  /// Generate routes for navigation
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return _buildRoute(
          const SplashScreen(),
          settings: settings,
        );

      case taskList:
        return _buildRoute(
          const TaskListPage(),
          settings: settings,
        );

      case addTask:
        return _buildRoute(
          const AddTaskPage(),
          settings: settings,
        );

      case editTask:
        return _buildRoute(
          EditTaskPage(taskId: settings.arguments as String),
          settings: settings,
        );

      case taskDetails:
        return _buildRoute(
          TaskDetailPage(taskId: settings.arguments as String),
          settings: settings,
        );

      case stats:
        return _buildRoute(
          const StatsPage(),
          settings: settings,
        );

      default:
        return _buildRoute(
          const SplashScreen(),
          settings: settings,
        );
    }
  }

  /// Helper method to build routes with fade transition
  static Route<dynamic> _buildRoute(
    Widget page, {
    required RouteSettings settings,
    bool fullscreenDialog = false,
  }) {
    return PageRouteBuilder(
      settings: settings,
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = Offset(1.0, 0.0);
        const end = Offset.zero;
        const curve = Curves.ease;

        final tween = Tween(begin: begin, end: end).chain(
          CurveTween(curve: curve),
        );

        return SlideTransition(
          position: animation.drive(tween),
          child: child,
        );
      },
      fullscreenDialog: fullscreenDialog,
    );
  }

  /// Navigate to a named route
  static Future<dynamic> navigateTo(
    BuildContext context,
    String routeName, {
    Object? arguments,
    bool replace = false,
  }) {
    if (replace) {
      return Navigator.of(context).pushReplacementNamed(
        routeName,
        arguments: arguments,
      );
    }
    return Navigator.of(context).pushNamed(
      routeName,
      arguments: arguments,
    );
  }

  /// Navigate to splash screen (exit point)
  static Future<dynamic> navigateToSplash(BuildContext context) {
    return Navigator.of(context).pushReplacementNamed(splash);
  }

  /// Navigate to task list
  static Future<dynamic> navigateToTaskList(BuildContext context) {
    return Navigator.of(context).pushReplacementNamed(taskList);
  }

  /// Navigate to add task
  static Future<dynamic> navigateToAddTask(BuildContext context) {
    return Navigator.of(context).pushNamed(addTask);
  }

  /// Navigate to edit task
  static Future<dynamic> navigateToEditTask(
    BuildContext context,
    String taskId,
  ) {
    return Navigator.of(context).pushNamed(
      editTask,
      arguments: taskId,
    );
  }

  /// Navigate to task details
  static Future<dynamic> navigateToTaskDetails(
    BuildContext context,
    String taskId,
  ) {
    return Navigator.of(context).pushNamed(
      taskDetails,
      arguments: taskId,
    );
  }

  /// Navigate to stats
  static Future<dynamic> navigateToStats(BuildContext context) {
    return Navigator.of(context).pushNamed(stats);
  }

  /// Go back to previous page
  static void pop<T extends Object?>(BuildContext context, [T? result]) {
    Navigator.of(context).pop(result);
  }

  /// Check if can pop
  static bool canPop(BuildContext context) {
    return Navigator.of(context).canPop();
  }
}
