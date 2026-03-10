import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:todo_list_app/dio_client.dart';
import 'package:todo_list_app/models/task_model.dart';

class TaskViewModel extends ChangeNotifier {
  final List<Task> taskList = [];
  List<Task> get tasks => taskList;
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  final Dio _dio = DioClient.instance;
  final String? _userId = FirebaseAuth.instance.currentUser?.uid;

  TaskViewModel() {
    fetchTasks();
  }

  /// [fetchTasks] - Fetches all tasks for the current user
  Future<void> fetchTasks() async {
    if (_userId == null) return;
    _isLoading = true;
    notifyListeners();

    try {
      // API call to get tasks
      final response = await DioClient.instance.get(
        '/users/$_userId/tasks.json',
      );
      taskList.clear();
      // Dio returns data already parsed as a Map/List
      final Map<String, dynamic>? data = response.data;

      if (data != null) {
        data.forEach((id, map) {
          taskList.add(Task.fromMap(id, map));
        });
      }
    } on DioException catch (e) {
      debugPrint("Dio Error: ${e.message}");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// [addTask] - Adds a new task with the given title
  Future<void> addTask(String title) async {
    try {
      // API call to add a new task
      await _dio.post(
        '/users/$_userId/tasks.json',
        data: {'title': title, 'isCompleted': false},
      );
      await fetchTasks(); 
    } catch (e) {
      debugPrint("Add Error: $e");
    }
  }

  /// [updateTask] - Updates an existing task
  Future<void> updateTask(Task task) async {
    try {
      // API call to update the task
      await _dio.patch(
        '/users/$_userId/tasks/${task.id}.json',
        data: {'title': task.title, 'isCompleted': task.isCompleted},
      );
      await fetchTasks();
    } catch (e) {
      debugPrint("Update Error: $e");
    }
  }

  /// [deleteTask] - Deletes a task by its ID
  Future<void> deleteTask(String id) async {
    try {
      // API call to delete the task
      await _dio.delete('/users/$_userId/tasks/$id.json');
      await fetchTasks();
    } catch (e) {
      debugPrint("Delete Error: $e");
    }
  }
}
