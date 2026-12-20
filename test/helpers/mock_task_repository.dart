import 'package:mocktail/mocktail.dart';
import 'package:dartz/dartz.dart' hide Task;
import 'package:bloc_test/bloc_test.dart';
import 'package:taskmanagement/core/errors/failures.dart';
import 'package:taskmanagement/features/tasks/domain/entities/task.dart';
import 'package:taskmanagement/features/tasks/domain/repositories/task_repository.dart';
import 'package:taskmanagement/features/tasks/domain/usecases/get_tasks.dart';
import 'package:taskmanagement/features/tasks/domain/usecases/add_task.dart';
import 'package:taskmanagement/features/tasks/domain/usecases/update_task.dart';
import 'package:taskmanagement/features/tasks/domain/usecases/delete_task.dart';
import 'package:taskmanagement/features/tasks/domain/usecases/toggle_task_status.dart';
import 'package:taskmanagement/features/tasks/data/datasources/task_local_data_source.dart';
import 'package:taskmanagement/features/tasks/data/models/task_model.dart';
import 'package:taskmanagement/features/tasks/presentation/bloc/task_bloc.dart';
import 'package:taskmanagement/features/tasks/presentation/bloc/task_state.dart';
import 'package:taskmanagement/features/tasks/presentation/bloc/task_event.dart';
import 'package:taskmanagement/core/theme/theme_bloc.dart';
import 'package:taskmanagement/core/theme/theme_state.dart';
import 'package:taskmanagement/core/theme/theme_event.dart';

// Mock Repository
class MockTaskRepository extends Mock implements TaskRepository {}

// Mock Use Cases - these need to be callable with proper return types
class MockGetTasks extends Mock implements GetTasks {
  @override
  Future<Either<Failure, List<Task>>> call() async => Right(const []);
}

class MockAddTask extends Mock implements AddTask {
  @override
  Future<Either<Failure, void>> call(Task task) async => const Right(null);
}

class MockUpdateTask extends Mock implements UpdateTask {
  @override
  Future<Either<Failure, void>> call(Task task) async => const Right(null);
}

class MockDeleteTask extends Mock implements DeleteTask {
  @override
  Future<Either<Failure, void>> call(String taskId) async => const Right(null);
}

class MockToggleTaskStatus extends Mock implements ToggleTaskStatus {
  @override
  Future<Either<Failure, Task>> call(String taskId) async => Left(UnknownFailure(message: 'Not mocked'));
}

// Mock Data Source
class MockTaskLocalDataSource extends Mock implements TaskLocalDataSource {}

// Mock Blocs
class MockTaskBloc extends MockBloc<TaskEvent, TaskState> implements TaskBloc {}

class MockThemeBloc extends MockBloc<ThemeEvent, ThemeState> implements ThemeBloc {}

// Fallback values for mocktail
class FakeTask extends Fake implements Task {}

class FakeTaskModel extends Fake implements TaskModel {}

class FakeTaskList extends Fake implements List<Task> {}

class FakeFailure extends Fake implements Failure {}

class FakeTaskEvent extends Fake implements TaskEvent {}

class FakeTaskState extends Fake implements TaskState {}

class FakeThemeEvent extends Fake implements ThemeEvent {}

class FakeThemeState extends Fake implements ThemeState {}

void setUpFallbackValues() {
  registerFallbackValue(FakeTask());
  registerFallbackValue(FakeTaskModel());
  registerFallbackValue(FakeTaskList());
  registerFallbackValue(FakeFailure());
  registerFallbackValue(FakeTaskEvent());
  registerFallbackValue(FakeTaskState());
  registerFallbackValue(FakeThemeEvent());
  registerFallbackValue(FakeThemeState());
}
