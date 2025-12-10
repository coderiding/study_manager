import 'package:hive_flutter/hive_flutter.dart';
import '../models/task_model.dart';

class TaskRepository {
  final box = Hive.box('tasks');

  Future<void> addTask(TaskModel task) async {
    await box.put(task.id, task.toJson());
  }

  List<TaskModel> getAllTasks() {
    return box.values
        .map((e) => TaskModel.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }
}
