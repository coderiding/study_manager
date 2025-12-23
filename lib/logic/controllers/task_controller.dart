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

  /// 更新任务
  Future<void> update(TaskModel task) async {
    await repo.update(task);
    await load();
  }

  /// 删除任务
  Future<void> delete(String id) async {
    await repo.delete(id);
    await load();
  }
}
