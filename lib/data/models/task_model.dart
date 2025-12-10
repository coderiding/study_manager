class TaskModel {
  final String id;
  final String title;
  final String subject;
  final String content;
  final DateTime createTime;

  TaskModel({
    required this.id,
    required this.title,
    required this.subject,
    required this.content,
    required this.createTime,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'subject': subject,
        'content': content,
        'createTime': createTime.toIso8601String(),
      };

  factory TaskModel.fromJson(Map<String, dynamic> map) => TaskModel(
        id: map['id'],
        title: map['title'],
        subject: map['subject'],
        content: map['content'],
        createTime: DateTime.parse(map['createTime']),
      );
}
