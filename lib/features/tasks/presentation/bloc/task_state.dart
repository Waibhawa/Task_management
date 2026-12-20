import 'package:equatable/equatable.dart';
import 'package:taskmanagement/features/tasks/domain/entities/task.dart';
import 'package:taskmanagement/features/tasks/presentation/bloc/task_event.dart';

/// Form validation state for Add/Edit Task
class AddTaskFormState extends Equatable {
  final String? titleError;
  final String? dueDateError;
  final bool showValidationBanner;
  final String? formErrorMessage;

  const AddTaskFormState({
    this.titleError,
    this.dueDateError,
    this.showValidationBanner = false,
    this.formErrorMessage,
  });

  /// Check if form is valid
  bool get isFormValid => titleError == null && dueDateError == null;

  AddTaskFormState copyWith({
    String? titleError,
    String? dueDateError,
    bool? showValidationBanner,
    String? formErrorMessage,
  }) {
    return AddTaskFormState(
      titleError: titleError,
      dueDateError: dueDateError,
      showValidationBanner: showValidationBanner ?? this.showValidationBanner,
      formErrorMessage: formErrorMessage,
    );
  }

  @override
  List<Object?> get props => [
        titleError,
        dueDateError,
        showValidationBanner,
        formErrorMessage,
      ];
}

/// Task statistics model
class TaskStatistics extends Equatable {
  final int totalTasks;
  final int completedTasks;
  final int pendingTasks;
  final int highPriorityTasks;
  final double completionPercentage;

  const TaskStatistics({
    required this.totalTasks,
    required this.completedTasks,
    required this.pendingTasks,
    required this.highPriorityTasks,
    required this.completionPercentage,
  });

  /// Factory constructor to calculate statistics from task list
  factory TaskStatistics.calculate(List<Task> tasks) {
    final total = tasks.length;
    final completed = tasks
        .where((t) => t.status == TaskStatusEntity.completed)
        .length;
    final pending = total - completed;
    final highPriority = tasks
        .where((t) => t.priority == TaskPriorityEntity.high)
        .length;
    final percentage = total == 0 ? 0.0 : (completed / total) * 100;

    return TaskStatistics(
      totalTasks: total,
      completedTasks: completed,
      pendingTasks: pending,
      highPriorityTasks: highPriority,
      completionPercentage: percentage,
    );
  }

  @override
  List<Object?> get props => [
        totalTasks,
        completedTasks,
        pendingTasks,
        highPriorityTasks,
        completionPercentage,
      ];
}

/// Main Bloc state for task management
class TaskState extends Equatable {
  final bool isLoading;
  final List<Task> tasks;
  final String? errorMessage;
  final String searchQuery;
  final TaskStatusEntity? selectedStatus;
  final TaskPriorityEntity? selectedPriority;
  final TaskSortField sortField;
  final bool sortAscending;
  final TaskStatistics statistics;
  final AddTaskFormState formState;

  const TaskState({
    this.isLoading = false,
    this.tasks = const [],
    this.errorMessage,
    this.searchQuery = '',
    this.selectedStatus,
    this.selectedPriority,
    this.sortField = TaskSortField.createdAt,
    this.sortAscending = false,
    TaskStatistics? statistics,
    AddTaskFormState? formState,
  })  : statistics = statistics ??
            const TaskStatistics(
              totalTasks: 0,
              completedTasks: 0,
              pendingTasks: 0,
              highPriorityTasks: 0,
              completionPercentage: 0.0,
            ),
        formState = formState ?? const AddTaskFormState();

  /// Get filtered and sorted tasks based on search, filters, and sort preferences
  List<Task> get filteredTasks {
    var filtered = List<Task>.from(tasks);

    // 1. Apply status filter
    if (selectedStatus != null) {
      filtered = filtered
          .where((task) => task.status == selectedStatus)
          .toList();
    }

    // 2. Apply priority filter
    if (selectedPriority != null) {
      filtered = filtered
          .where((task) => task.priority == selectedPriority)
          .toList();
    }

    // 3. Apply search query
    if (searchQuery.isNotEmpty) {
      final query = searchQuery.toLowerCase();
      filtered = filtered.where((task) {
        return task.title.toLowerCase().contains(query) ||
            task.description.toLowerCase().contains(query);
      }).toList();
    }

    // 4. Apply sorting
    filtered = _sortTasks(filtered);

    return filtered;
  }

  /// Sort tasks by selected field and direction
  List<Task> _sortTasks(List<Task> tasksToSort) {
    final sorted = List<Task>.from(tasksToSort);

    switch (sortField) {
      case TaskSortField.title:
        sorted.sort((a, b) {
          final comparison = a.title.compareTo(b.title);
          return sortAscending ? comparison : -comparison;
        });
        break;

      case TaskSortField.dueDate:
        sorted.sort((a, b) {
          final comparison = a.dueDate.compareTo(b.dueDate);
          return sortAscending ? comparison : -comparison;
        });
        break;

      case TaskSortField.priority:
        sorted.sort((a, b) {
          final aPriority = _priorityValue(a.priority);
          final bPriority = _priorityValue(b.priority);
          final comparison = aPriority.compareTo(bPriority);
          return sortAscending ? comparison : -comparison;
        });
        break;

      case TaskSortField.status:
        sorted.sort((a, b) {
          final aStatus = _statusValue(a.status);
          final bStatus = _statusValue(b.status);
          final comparison = aStatus.compareTo(bStatus);
          return sortAscending ? comparison : -comparison;
        });
        break;

      case TaskSortField.createdAt:
        sorted.sort((a, b) {
          final comparison = a.createdAt.compareTo(b.createdAt);
          return sortAscending ? comparison : -comparison;
        });
        break;
    }

    return sorted;
  }

  /// Convert priority enum to numeric value for sorting (high=2, medium=1, low=0)
  int _priorityValue(TaskPriorityEntity priority) {
    switch (priority) {
      case TaskPriorityEntity.high:
        return 2;
      case TaskPriorityEntity.medium:
        return 1;
      case TaskPriorityEntity.low:
        return 0;
    }
  }

  /// Convert status enum to numeric value for sorting (pending=0, completed=1)
  int _statusValue(TaskStatusEntity status) {
    switch (status) {
      case TaskStatusEntity.pending:
        return 0;
      case TaskStatusEntity.completed:
        return 1;
    }
  }

  /// Recalculate statistics based on current tasks
  TaskStatistics _calculateStatistics() {
    return TaskStatistics.calculate(tasks);
  }

  /// Copy with method for immutability
  TaskState copyWith({
    bool? isLoading,
    List<Task>? tasks,
    String? errorMessage,
    String? searchQuery,
    TaskStatusEntity? selectedStatus,
    TaskPriorityEntity? selectedPriority,
    TaskSortField? sortField,
    bool? sortAscending,
    AddTaskFormState? formState,
  }) {
    final newTasks = tasks ?? this.tasks;
    return TaskState(
      isLoading: isLoading ?? this.isLoading,
      tasks: newTasks,
      errorMessage: errorMessage,
      searchQuery: searchQuery ?? this.searchQuery,
      selectedStatus: selectedStatus,
      selectedPriority: selectedPriority,
      sortField: sortField ?? this.sortField,
      sortAscending: sortAscending ?? this.sortAscending,
      statistics: TaskStatistics.calculate(newTasks),
      formState: formState ?? this.formState,
    );
  }

  @override
  List<Object?> get props => [
        isLoading,
        tasks,
        errorMessage,
        searchQuery,
        selectedStatus,
        selectedPriority,
        sortField,
        sortAscending,
        statistics,
        formState,
      ];
}
