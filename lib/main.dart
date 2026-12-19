import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskmanagement/core/router/router.dart';
import 'package:taskmanagement/core/constants/color_constants.dart';
import 'package:taskmanagement/core/constants/text_constants.dart';
import 'package:taskmanagement/core/di/service_locator.dart';
import 'package:taskmanagement/features/tasks/presentation/bloc/task_bloc.dart';
import 'package:taskmanagement/features/tasks/presentation/bloc/task_event.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize service locator and Hive
  await setupServiceLocator();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<TaskBloc>(
      create: (context) => getIt<TaskBloc>()..add(const LoadTasks()),
      child: MaterialApp(
        title: TextStrings.appName,
        debugShowCheckedModeBanner: false,

        // Light Theme
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(
            seedColor: LightColors.primary,
            brightness: Brightness.light,
          ),
          fontFamily: 'Instrument Sans',
        ),

        // Dark Theme
        darkTheme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(
            seedColor: DarkColors.primary,
            brightness: Brightness.dark,
          ),
          fontFamily: 'Instrument Sans',
        ),

        themeMode: ThemeMode.light,

        // Navigation
        onGenerateRoute: AppRouter.generateRoute,
        initialRoute: AppRouter.splash,
      ),
    );
  }
}
