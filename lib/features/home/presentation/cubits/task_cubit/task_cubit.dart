import 'package:anantnetra_task/features/home/domain/entites/task_entity.dart';
import 'package:anantnetra_task/features/home/domain/repos/task_repository.dart';
import 'package:anantnetra_task/features/home/presentation/cubits/task_cubit/task_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TaskCubit extends Cubit<TaskState> {
  final TaskRepository repository;

  TaskCubit({required this.repository}) : super(const TaskInitial());

  Future<void> loadTasks() async {
    emit(TaskLoading(state.currentFilter));

    final result = await repository.getAllTasks();

    result.fold(
      (failure) {
        emit(TaskError(failure.message));
      },
      (tasks) {
        emit(TaskLoaded(
          allTasks: tasks,
          filteredTasks: tasks,
          currentFilter: TaskFilter.all,
        ));
      },
    );
  }

  void filterTasks(TaskFilter filter) {
    if (state is TaskLoaded) {
      final currentState = state as TaskLoaded;
      List<TaskEntity> filtered;

      switch (filter) {
        case TaskFilter.all:
          filtered = currentState.allTasks;
          break;

        case TaskFilter.completed:
          filtered =
              currentState.allTasks.where((task) => task.completed).toList();
          break;

        case TaskFilter.pending:
          filtered =
              currentState.allTasks.where((task) => !task.completed).toList();
          break;
      }

      emit(currentState.copyWith(
        filteredTasks: filtered,
        currentFilter: filter,
      ));
    }
  }
}
