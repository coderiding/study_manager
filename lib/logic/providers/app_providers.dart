import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import '../../data/repositories/task_repository.dart';
import '../controllers/task_controller.dart';
import '../../data/models/task_model.dart';

final taskRepositoryProvider =
    Provider((ref) => TaskRepository());

final taskControllerProvider =
    StateNotifierProvider<TaskController, List<TaskModel>>(
  (ref) => TaskController(ref.read(taskRepositoryProvider)),
);
