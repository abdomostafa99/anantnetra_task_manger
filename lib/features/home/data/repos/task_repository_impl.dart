import 'package:anantnetra_task/core/errors/exceptions.dart';
import 'package:anantnetra_task/core/errors/failures.dart';
import 'package:anantnetra_task/core/service/task_iservice.dart';
import 'package:anantnetra_task/features/home/domain/entites/task_entity.dart';
import 'package:anantnetra_task/features/home/domain/repos/task_repository.dart';
import 'package:dartz/dartz.dart';

class TaskRepositoryImpl implements TaskRepository {
  final TaskIService service;

  TaskRepositoryImpl({required this.service});

  @override
  Future<Either<Failure, List<TaskEntity>>> getAllTasks() async {
    try {
      final tasks = await service.getAllTasks();
      return Right(tasks);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('Unexpected error: $e'));
    }
  }
}
