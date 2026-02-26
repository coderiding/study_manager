import 'package:flutter_riverpod/legacy.dart';
import 'package:study_manager/logic/controllers/review_generator.dart';

import '../../data/models/task_model.dart';
import '../../data/repositories/task_repository.dart';

class TaskController extends StateNotifier<List<TaskModel>> {
  final TaskRepository repo;
  final ReviewGenerator reviewGenerator;

  TaskController(this.repo, this.reviewGenerator) : super([]) {
    load();
  }

  Future<void> load() async {
    state = await repo.getAll();
  }

   Future<void> add(TaskModel task) async {
    // 1️⃣ 插入任务
    await repo.insert(task);

    // 2️⃣ 生成复习计划
    final reviewList = reviewGenerator.generate(task);

    // 3️⃣ 插入到 reviews 表
    for (final review in reviewList) {
      await repo.insertReview(review);
    }

    // 4️⃣ 刷新任务列表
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
