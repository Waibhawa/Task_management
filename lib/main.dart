import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskmanagement/core/router/router.dart';
import 'package:taskmanagement/core/constants/color_constants.dart';
import 'package:taskmanagement/core/constants/text_constants.dart';
import 'package:taskmanagement/core/di/service_locator.dart';
import 'package:taskmanagement/core/theme/theme_bloc.dart';
import 'package:taskmanagement/core/theme/theme_state.dart';
import 'package:taskmanagement/features/tasks/presentation/bloc/task_bloc.dart';
import 'package:taskmanagement/features/tasks/presentation/bloc/task_event.dart';
import 'package:taskmanagement/features/tasks/presentation/pages/splash_screen.dart';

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
    return MultiBlocProvider(
      providers: [
        BlocProvider<TaskBloc>(
          create: (context) => getIt<TaskBloc>()..add(const LoadTasks()),
        ),
        BlocProvider<ThemeBloc>(
          create: (context) => getIt<ThemeBloc>(),
        ),
      ],
      child: BlocBuilder<ThemeBloc, ThemeState>(
        builder: (context, themeState) {
          return MaterialApp(
            title: TextStrings.appName,
            debugShowCheckedModeBanner: false,

            // Light Theme - Use custom LightColors
            theme: ThemeData(
              useMaterial3: true,
              brightness: Brightness.light,
              scaffoldBackgroundColor: LightColors.background,
              colorScheme: ColorScheme.light(
                surface: LightColors.surface,
                surfaceContainer: LightColors.surfaceContainer,
                surfaceContainerLowest: LightColors.surfaceContainerLowest,
                onSurface: LightColors.onSurface,
                onSurfaceVariant: LightColors.onSurfaceVariant,
                outlineVariant: LightColors.outlineVariant,
                primary: LightColors.primary,
                onPrimary: LightColors.onPrimary,
                secondary: LightColors.secondary,
                onSecondary: LightColors.onSecondary,
                error: LightColors.error,
                onError: LightColors.onError,
              ),
              fontFamily: 'Instrument Sans',
            ),

            // Dark Theme - Use custom DarkColors
            darkTheme: ThemeData(
              useMaterial3: true,
              brightness: Brightness.dark,
              scaffoldBackgroundColor: DarkColors.background,
              colorScheme: ColorScheme.dark(
                surface: DarkColors.surface,
                surfaceContainer: DarkColors.surfaceContainer,
                surfaceContainerLowest: DarkColors.surfaceContainerLowest,
                onSurface: DarkColors.onSurface,
                onSurfaceVariant: DarkColors.onSurfaceVariant,
                outlineVariant: DarkColors.outlineVariant,
                primary: DarkColors.primary,
                onPrimary: DarkColors.onPrimary,
                secondary: DarkColors.secondary,
                onSecondary: DarkColors.onSecondary,
                error: DarkColors.error,
                onError: DarkColors.onError,
              ),
              fontFamily: 'Instrument Sans',
            ),

            // Use dynamic theme mode from ThemeBloc
            themeMode: themeState.themeMode,

            // Navigation - Show splash screen immediately as home
            home: const SplashScreen(),
            onGenerateRoute: AppRouter.generateRoute,
          );
        },
      ),
    );
  }
}
