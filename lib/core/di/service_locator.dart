import 'package:get_it/get_it.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:taskmanagement/core/theme/theme_bloc.dart';
import 'package:taskmanagement/features/tasks/data/datasources/task_local_data_source.dart';
import 'package:taskmanagement/features/tasks/data/models/task_model.dart';
import 'package:taskmanagement/features/tasks/data/repositories/task_repository_impl.dart';
import 'package:taskmanagement/features/tasks/domain/repositories/task_repository.dart';
import 'package:taskmanagement/features/tasks/domain/usecases/add_task.dart';
import 'package:taskmanagement/features/tasks/domain/usecases/delete_task.dart';
import 'package:taskmanagement/features/tasks/domain/usecases/get_tasks.dart';
import 'package:taskmanagement/features/tasks/domain/usecases/toggle_task_status.dart';
import 'package:taskmanagement/features/tasks/domain/usecases/update_task.dart';
import 'package:taskmanagement/features/tasks/presentation/bloc/task_bloc.dart';

final getIt = GetIt.instance;

/// Initialize all dependencies
Future<void> setupServiceLocator() async {
  // Initialize Hive
  await _initializeHive();

  // Register Data Source
  getIt.registerSingleton<TaskLocalDataSource>(
    TaskLocalDataSourceImpl(
      taskBox: Hive.box<TaskModel>('tasks'),
    ),
  );

  // Register Repository
  getIt.registerSingleton<TaskRepository>(
    TaskRepositoryImpl(
      localDataSource: getIt<TaskLocalDataSource>(),
    ),
  );

  // Register Use Cases
  getIt.registerSingleton<GetTasks>(
    GetTasks(getIt<TaskRepository>()),
  );

  getIt.registerSingleton<AddTask>(
    AddTask(getIt<TaskRepository>()),
  );

  getIt.registerSingleton<UpdateTask>(
    UpdateTask(getIt<TaskRepository>()),
  );

  getIt.registerSingleton<DeleteTask>(
    DeleteTask(getIt<TaskRepository>()),
  );

  getIt.registerSingleton<ToggleTaskStatus>(
    ToggleTaskStatus(getIt<TaskRepository>()),
  );

  // Register Bloc
  getIt.registerSingleton<TaskBloc>(
    TaskBloc(
      getTasks: getIt<GetTasks>(),
      addTask: getIt<AddTask>(),
      updateTask: getIt<UpdateTask>(),
      deleteTask: getIt<DeleteTask>(),
      toggleTaskStatus: getIt<ToggleTaskStatus>(),
    ),
  );

  // Register Theme Bloc
  getIt.registerSingleton<ThemeBloc>(
    ThemeBloc(),
  );
}

/// Initialize Hive database
Future<void> _initializeHive() async {
  await Hive.initFlutter();

  // Register adapters
  Hive.registerAdapter(TaskModelAdapter());

  // Open boxes
  await Hive.openBox<TaskModel>('tasks');
}
