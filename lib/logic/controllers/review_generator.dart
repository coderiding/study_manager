import 'package:uuid/uuid.dart';
import '../../data/models/task_model.dart';
import '../../data/models/review_schedule_model.dart';

class ReviewGenerator {
  final _uuid = const Uuid();
  final intervals = [1, 2, 4, 7, 15, 30];

  List<ReviewScheduleModel> generate(TaskModel task) {
    return intervals.map((days) {
      return ReviewScheduleModel(
        id: _uuid.v4(),
        taskId: task.id,
        reviewTime: task.createTime.add(Duration(days: days)),
        isDone: false,
      );
    }).toList();
  }
}
