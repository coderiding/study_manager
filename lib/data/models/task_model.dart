class TaskModel {
  final String id;
  final String title;
  final String subject;
  final String content;
  final DateTime createdAt;

  TaskModel({
    required this.id,
    required this.title,
    required this.subject,
    required this.content,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'title': title,
        'subject': subject,
        'content': content,
        'created_at': createdAt.millisecondsSinceEpoch,
      };

  factory TaskModel.fromMap(Map<String, dynamic> map) {
    return TaskModel(
      id: map['id'],
      title: map['title'],
      subject: map['subject'],
      content: map['content'],
      createdAt:
          DateTime.fromMillisecondsSinceEpoch(map['created_at']),
    );
  }
}
