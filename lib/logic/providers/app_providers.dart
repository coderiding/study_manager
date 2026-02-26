import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:study_manager/logic/controllers/review_generator.dart';
import '../../data/repositories/task_repository.dart';
import '../controllers/task_controller.dart';
import '../../data/models/task_model.dart';

final taskRepositoryProvider = Provider((ref) => TaskRepository());
final reviewGeneratorProvider = Provider((ref) => ReviewGenerator());

final taskControllerProvider =
    StateNotifierProvider<TaskController, List<TaskModel>>((ref) {
  final repo = ref.watch(taskRepositoryProvider);
  final generator = ref.watch(reviewGeneratorProvider);
  return TaskController(repo, generator);
});
