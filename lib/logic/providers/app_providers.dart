import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/repositories/task_repository.dart';
import '../../data/repositories/review_repository.dart';
import '../controllers/review_generator.dart';

final taskRepositoryProvider = Provider((ref) => TaskRepository());
final reviewRepositoryProvider = Provider((ref) => ReviewRepository());
final reviewGeneratorProvider = Provider((ref) => ReviewGenerator());

final tasksProvider = Provider((ref) {
  return ref.watch(taskRepositoryProvider).getAllTasks();
});

final todayReviewProvider = Provider((ref) {
  return ref.watch(reviewRepositoryProvider).getTodayReviews(DateTime.now());
});
