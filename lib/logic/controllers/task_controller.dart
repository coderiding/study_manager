import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import '../../data/models/task_model.dart';
import '../../data/repositories/task_repository.dart';

class TaskController extends StateNotifier<List<TaskModel>> {
  final TaskRepository repo;

  TaskController(this.repo) : super([]) {
    load();
  }

  Future<void> load() async {
    state = await repo.getAll();
  }

  Future<void> add(TaskModel task) async {
    await repo.insert(task);
    await load();
  }
}
