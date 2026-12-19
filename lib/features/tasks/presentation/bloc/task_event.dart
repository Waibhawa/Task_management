import 'package:equatable/equatable.dart';
import 'package:taskmanagement/features/tasks/domain/entities/task.dart';

/// Base class for all task events
abstract class TaskEvent extends Equatable {
  const TaskEvent();

  @override
  List<Object?> get props => [];
}

/// Load all tasks from repository
class LoadTasks extends TaskEvent {
  const LoadTasks();
}

/// Add a new task
class AddTaskEvent extends TaskEvent {
  final Task task;

  const AddTaskEvent(this.task);

  @override
  List<Object?> get props => [task];
}

/// Update an existing task
class UpdateTaskEvent extends TaskEvent {
  final Task task;

  const UpdateTaskEvent(this.task);

  @override
  List<Object?> get props => [task];
}

/// Delete a task by ID
class DeleteTaskEvent extends TaskEvent {
  final String taskId;

  const DeleteTaskEvent(this.taskId);

  @override
  List<Object?> get props => [taskId];
}

/// Toggle task completion status (pending <-> completed)
class ToggleTaskStatusEvent extends TaskEvent {
  final String taskId;

  const ToggleTaskStatusEvent(this.taskId);

  @override
  List<Object?> get props => [taskId];
}

/// Search tasks by title or description
class SearchTasksEvent extends TaskEvent {
  final String query;

  const SearchTasksEvent(this.query);

  @override
  List<Object?> get props => [query];
}

/// Filter tasks by status (pending/completed)
class FilterTasksByStatusEvent extends TaskEvent {
  final TaskStatusEntity? status;

  const FilterTasksByStatusEvent(this.status);

  @override
  List<Object?> get props => [status];
}

/// Filter tasks by priority (low/medium/high)
class FilterTasksByPriorityEvent extends TaskEvent {
  final TaskPriorityEntity? priority;

  const FilterTasksByPriorityEvent(this.priority);

  @override
  List<Object?> get props => [priority];
}

/// Clear all active filters and search query
class ClearTaskFiltersEvent extends TaskEvent {
  const ClearTaskFiltersEvent();
}

/// Sort tasks by field (title, dueDate, priority, etc.)
class SortTasksEvent extends TaskEvent {
  final TaskSortField sortField;
  final bool ascending;

  const SortTasksEvent(this.sortField, {this.ascending = true});

  @override
  List<Object?> get props => [sortField, ascending];
}

/// Enum for task sorting options
enum TaskSortField {
  title,      // Sort by task title
  dueDate,    // Sort by due date
  priority,   // Sort by priority (high to low)
  status,     // Sort by status (pending first)
  createdAt,  // Sort by creation date
}
