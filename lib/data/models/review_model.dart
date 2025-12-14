class ReviewModel {
  final String id;
  final String taskId;
  final DateTime reviewAt;
  final bool finished;

  ReviewModel({
    required this.id,
    required this.taskId,
    required this.reviewAt,
    required this.finished,
  });
}
