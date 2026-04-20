import 'package:flutter/material.dart';
import '../models/task.dart';
import '../utils/task_service.dart';

class TaskController extends ChangeNotifier {
  final TaskService _service = TaskService();

  List<Task> _tasks = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<Task> get tasks => _tasks;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  // Tải danh sách task từ API
  Future<void> loadTasks() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _tasks = await _service.getTasks();
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Xóa task: gọi API DELETE rồi xóa khỏi UI bằng setState (notifyListeners)
  Future<bool> deleteTask(String id) async {
    try {
      final success = await _service.deleteTask(id);
      if (success) {
        _tasks.removeWhere((task) => task.id == id);
        notifyListeners();
      }
      return success;
    } catch (e) {
      _errorMessage = 'Xóa thất bại: $e';
      notifyListeners();
      return false;
    }
  }
}