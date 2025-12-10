import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../../../data/models/task_model.dart';
import '../../../logic/providers/app_providers.dart';
import '../../../logic/controllers/review_generator.dart';

class CreateTaskPage extends ConsumerWidget {
  const CreateTaskPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final titleController = TextEditingController();
    final contentController = TextEditingController();
    final subjectController = TextEditingController();
    final uuid = const Uuid();

    return Scaffold(
      appBar: AppBar(title: const Text("添加任务")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
                controller: titleController,
                decoration: const InputDecoration(labelText: "标题")),
            TextField(
                controller: subjectController,
                decoration: const InputDecoration(labelText: "科目")),
            TextField(
                controller: contentController,
                decoration: const InputDecoration(labelText: "内容")),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                final task = TaskModel(
                  id: uuid.v4(),
                  title: titleController.text,
                  subject: subjectController.text,
                  content: contentController.text,
                  createTime: DateTime.now(),
                );

                // 保存任务
                ref.read(taskRepositoryProvider).addTask(task);

                // 创建复习计划
                final generator = ref.read(reviewGeneratorProvider);
                final reviews = generator.generate(task);

                // 保存复习计划
                ref.read(reviewRepositoryProvider).addReviews(reviews);

                Navigator.pop(context);
              },
              child: const Text("保存"),
            )
          ],
        ),
      ),
    );
  }
}
