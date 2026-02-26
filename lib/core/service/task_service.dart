import 'package:anantnetra_task/core/constants/api_constants.dart';
import 'package:anantnetra_task/core/errors/exceptions.dart';
import 'package:anantnetra_task/core/service/task_iservice.dart';
import 'package:anantnetra_task/features/home/data/models/task_model.dart';
import 'package:dio/dio.dart';

class TaskService implements TaskIService {
  final Dio dio;

  TaskService({required this.dio});

  @override
  Future<List<TaskModel>> getAllTasks() async {
    try {
      final response = await dio.get(ApiConstants.todosEndpoint);

      if (response.statusCode == 200) {
        final data = response.data;

        late final List<dynamic> jsonList;

        if (data is List) {
          jsonList = data;
        } else if (data is Map<String, dynamic> && data['todos'] is List) {
          jsonList = data['todos'] as List<dynamic>;
        } else {
          throw ServerException('Unexpected response format from server.');
        }

        return jsonList
            .map((json) => TaskModel.fromJson(json as Map<String, dynamic>))
            .toList();
      } else {
        throw ServerException('Failed to load tasks: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw ServerException('Unexpected error: $e');
    }
  }

  Exception _handleDioError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
        return NetworkException(
            'Connection timeout. Please check your internet.');

      case DioExceptionType.sendTimeout:
        return NetworkException('Send timeout.');

      case DioExceptionType.receiveTimeout:
        return NetworkException('Receive timeout.');

      case DioExceptionType.connectionError:
        return NetworkException('No internet connection.');

      case DioExceptionType.badResponse:
        return ServerException(
            'Server error: ${error.response?.statusCode ?? 'Unknown'}');

      case DioExceptionType.cancel:
        return NetworkException('Request cancelled.');

      default:
        return ServerException('Something went wrong: ${error.message}');
    }
  }
}
