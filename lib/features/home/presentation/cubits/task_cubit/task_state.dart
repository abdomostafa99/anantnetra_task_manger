import 'package:anantnetra_task/features/home/domain/entites/task_entity.dart';

enum TaskFilter { all, completed, pending }

abstract class TaskState {
  final TaskFilter currentFilter;
  const TaskState(this.currentFilter);
}

class TaskInitial extends TaskState {
  const TaskInitial() : super(TaskFilter.all);
}

class TaskLoading extends TaskState {
  const TaskLoading(super.currentFilter);
}

class TaskLoaded extends TaskState {
  final List<TaskEntity> allTasks;
  final List<TaskEntity> filteredTasks;

  const TaskLoaded({
    required this.allTasks,
    required this.filteredTasks,
    required TaskFilter currentFilter,
  }) : super(currentFilter);

  TaskLoaded copyWith({
    List<TaskEntity>? allTasks,
    List<TaskEntity>? filteredTasks,
    TaskFilter? currentFilter,
  }) {
    return TaskLoaded(
      allTasks: allTasks ?? this.allTasks,
      filteredTasks: filteredTasks ?? this.filteredTasks,
      currentFilter: currentFilter ?? this.currentFilter,
    );
  }
}

class TaskError extends TaskState {
  final String message;
  const TaskError(this.message) : super(TaskFilter.all);
}
