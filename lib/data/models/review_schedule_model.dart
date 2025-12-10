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
