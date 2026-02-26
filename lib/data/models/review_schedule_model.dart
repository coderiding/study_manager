class ReviewScheduleModel {
  final String id;
  final String taskId;
  final DateTime reviewTime;
  final bool isDone;

  ReviewScheduleModel({
    required this.id,
    required this.taskId,
    required this.reviewTime,
    required this.isDone,
  });

   /// 转 Map 存入 SQLite
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'task_id': taskId,
      'review_at': reviewTime.millisecondsSinceEpoch,
      'finished': isDone ? 1 : 0,
    };
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'taskId': taskId,
        'reviewTime': reviewTime.toIso8601String(),
        'isDone': isDone,
      };

  factory ReviewScheduleModel.fromJson(Map<String, dynamic> map) =>
      ReviewScheduleModel(
        id: map['id'],
        taskId: map['taskId'],
        reviewTime: DateTime.parse(map['reviewTime']),
        isDone: map['isDone'],
      );
}
