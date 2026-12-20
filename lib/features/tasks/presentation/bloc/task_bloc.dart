import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskmanagement/features/tasks/domain/usecases/add_task.dart';
import 'package:taskmanagement/features/tasks/domain/usecases/delete_task.dart';
import 'package:taskmanagement/features/tasks/domain/usecases/get_tasks.dart';
import 'package:taskmanagement/features/tasks/domain/usecases/toggle_task_status.dart';
import 'package:taskmanagement/features/tasks/domain/usecases/update_task.dart';
import 'package:taskmanagement/features/tasks/presentation/bloc/task_event.dart';
import 'package:taskmanagement/features/tasks/presentation/bloc/task_state.dart';

/// Main Bloc for managing tasks
/// Handles events for loading, creating, updating, deleting tasks
/// Also handles filtering, searching, and sorting operations
class TaskBloc extends Bloc<TaskEvent, TaskState> {
  final GetTasks getTasks;
  final AddTask addTask;
  final UpdateTask updateTask;
  final DeleteTask deleteTask;
  final ToggleTaskStatus toggleTaskStatus;

  TaskBloc({
    required this.getTasks,
    required this.addTask,
    required this.updateTask,
    required this.deleteTask,
    required this.toggleTaskStatus,
  }) : super(const TaskState()) {
    // Register event handlers
    on<LoadTasks>(_onLoadTasks);
    on<AddTaskEvent>(_onAddTask);
    on<UpdateTaskEvent>(_onUpdateTask);
    on<DeleteTaskEvent>(_onDeleteTask);
    on<ToggleTaskStatusEvent>(_onToggleTaskStatus);
    on<SearchTasksEvent>(_onSearchTasks);
    on<FilterTasksByStatusEvent>(_onFilterTasksByStatus);
    on<FilterTasksByPriorityEvent>(_onFilterTasksByPriority);
    on<ClearTaskFiltersEvent>(_onClearFilters);
    on<SortTasksEvent>(_onSortTasks);
    on<UpdateFormEvent>(_onUpdateForm);
    on<ResetAddTaskFormEvent>(_onResetAddTaskForm);
    on<ValidateAddTaskFormEvent>(_onValidateAddTaskForm);
  }

  /// Load all tasks from repository
  /// Sets loading state, fetches tasks, handles errors
  Future<void> _onLoadTasks(LoadTasks event, Emitter<TaskState> emit) async {
    emit(state.copyWith(isLoading: true));

    try {
      final result = await getTasks();

      result.fold(
        (failure) {
          emit(state.copyWith(
            isLoading: false,
            errorMessage: failure.message,
          ));
        },
        (tasks) {
          emit(state.copyWith(
            isLoading: false,
            tasks: tasks,
            errorMessage: null,
          ));
        },
      );
    } catch (e) {
      emit(state.copyWith(
        isLoading: false,
        errorMessage: 'Failed to load tasks: $e',
      ));
    }
  }

  /// Add a new task
  /// After successful addition, reload all tasks
  Future<void> _onAddTask(AddTaskEvent event, Emitter<TaskState> emit) async {
    try {
      final result = await addTask(event.task);

      result.fold(
        (failure) {
          emit(state.copyWith(errorMessage: failure.message));
        },
        (_) {
          // Reload tasks to reflect changes
          add(const LoadTasks());
        },
      );
    } catch (e) {
      emit(state.copyWith(errorMessage: 'Failed to add task: $e'));
    }
  }

  /// Update an existing task
  /// After successful update, replace in list immediately
  Future<void> _onUpdateTask(
      UpdateTaskEvent event, Emitter<TaskState> emit) async {
    try {
      final result = await updateTask(event.task);

      result.fold(
        (failure) {
          emit(state.copyWith(errorMessage: failure.message));
        },
        (_) {
          // Replace the task in the list immediately
          final updatedTasks = state.tasks.map((task) {
            if (task.id == event.task.id) {
              return event.task; // Use the event task (already updated)
            }
            return task;
          }).toList();
          
          // Emit new state with updated tasks (statistics will be recalculated)
          emit(state.copyWith(tasks: updatedTasks, errorMessage: null));
        },
      );
    } catch (e) {
      emit(state.copyWith(errorMessage: 'Failed to update task: $e'));
    }
  }

  /// Delete a task
  /// After successful deletion, remove from list immediately
  Future<void> _onDeleteTask(
      DeleteTaskEvent event, Emitter<TaskState> emit) async {
    try {
      final result = await deleteTask(event.taskId);

      result.fold(
        (failure) {
          emit(state.copyWith(errorMessage: failure.message));
        },
        (_) {
          // Remove the task from the list immediately
          final updatedTasks = state.tasks
              .where((task) => task.id != event.taskId)
              .toList();
          
          // Emit new state with updated tasks (statistics will be recalculated)
          emit(state.copyWith(tasks: updatedTasks, errorMessage: null));
        },
      );
    } catch (e) {
      emit(state.copyWith(errorMessage: 'Failed to delete task: $e'));
    }
  }

  /// Toggle task completion status (pending <-> completed)
  /// After successful toggle, reload all tasks
  Future<void> _onToggleTaskStatus(
      ToggleTaskStatusEvent event, Emitter<TaskState> emit) async {
    try {
      final result = await toggleTaskStatus(event.taskId);

      result.fold(
        (failure) {
          emit(state.copyWith(errorMessage: failure.message));
        },
        (updatedTask) {
          // Update the task in the current list immediately
          final updatedTasks = state.tasks.map((task) {
            if (task.id == event.taskId) {
              return updatedTask;
            }
            return task;
          }).toList();
          
          // Emit new state with updated tasks (statistics will be recalculated)
          emit(state.copyWith(tasks: updatedTasks, errorMessage: null));
        },
      );
    } catch (e) {
      emit(state.copyWith(errorMessage: 'Failed to toggle task status: $e'));
    }
  }

  /// Search tasks by query
  /// Updates search query without reloading tasks
  /// Filtering happens via filteredTasks getter
  void _onSearchTasks(SearchTasksEvent event, Emitter<TaskState> emit) {
    emit(state.copyWith(searchQuery: event.query));
  }

  /// Filter tasks by status (pending or completed)
  /// Null status means no status filter applied
  void _onFilterTasksByStatus(
      FilterTasksByStatusEvent event, Emitter<TaskState> emit) {
    emit(state.copyWith(selectedStatus: event.status));
  }

  /// Filter tasks by priority (low, medium, or high)
  /// Null priority means no priority filter applied
  void _onFilterTasksByPriority(
      FilterTasksByPriorityEvent event, Emitter<TaskState> emit) {
    emit(state.copyWith(selectedPriority: event.priority));
  }

  /// Clear all active filters and search query
  /// Resets to show all tasks
  void _onClearFilters(ClearTaskFiltersEvent event, Emitter<TaskState> emit) {
    emit(state.copyWith(
      searchQuery: '',
      selectedStatus: null,
      selectedPriority: null,
    ));
  }

  /// Sort tasks by selected field and direction
  /// Supports sorting by: title, dueDate, priority, status, createdAt
  void _onSortTasks(SortTasksEvent event, Emitter<TaskState> emit) {
    emit(state.copyWith(
      sortField: event.sortField,
      sortAscending: event.ascending,
    ));
  }

  /// Update form fields (for real-time form state)
  void _onUpdateForm(UpdateFormEvent event, Emitter<TaskState> emit) {
    // This event can be used to update form fields in real-time
    // Currently just emits state as is (form state is managed locally in widget)
    emit(state);
  }

  /// Reset add task form to initial state
  void _onResetAddTaskForm(
      ResetAddTaskFormEvent event, Emitter<TaskState> emit) {
    emit(state.copyWith(
      formState: const AddTaskFormState(),
    ));
  }

  /// Validate add task form and show success banner if valid
  void _onValidateAddTaskForm(
      ValidateAddTaskFormEvent event, Emitter<TaskState> emit) {
    // Validate title
    final titleError =
        event.title.trim().isEmpty ? 'Please enter a task title.' : null;

    // Validate due date
    final dueDateError = event.dueDate.isBefore(DateTime.now())
        ? 'Due date cannot be in the past.'
        : null;

    final formState = AddTaskFormState(
      titleError: titleError,
      dueDateError: dueDateError,
      showValidationBanner: titleError == null && dueDateError == null,
      formErrorMessage: null,
    );

    emit(state.copyWith(formState: formState));
  }
}
