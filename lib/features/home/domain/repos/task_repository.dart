import 'package:anantnetra_task/core/errors/failures.dart';
import 'package:anantnetra_task/features/home/domain/entites/task_entity.dart';
import 'package:dartz/dartz.dart';

abstract class TaskRepository {
  Future<Either<Failure, List<TaskEntity>>> getAllTasks();
}
