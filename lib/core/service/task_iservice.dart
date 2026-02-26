import 'package:anantnetra_task/features/home/data/models/task_model.dart';

abstract class TaskIService {
  Future<List<TaskModel>> getAllTasks();
}
