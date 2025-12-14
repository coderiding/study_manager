import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:uuid/uuid.dart';
import '../../../logic/providers/app_providers.dart';
import '../../../data/models/task_model.dart';

class CreateTaskPage extends ConsumerWidget {
  CreateTaskPage({super.key});

  final titleCtrl = TextEditingController();
  final subjectCtrl = TextEditingController();
  final contentCtrl = TextEditingController();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('创建任务')),
      body: Column(
        children: [
          TextField(controller: titleCtrl),
          TextField(controller: subjectCtrl),
          TextField(controller: contentCtrl),
          ElevatedButton(
            onPressed: () async {
              final task = TaskModel(
                id: const Uuid().v4(),
                title: titleCtrl.text,
                subject: subjectCtrl.text,
                content: contentCtrl.text,
                createdAt: DateTime.now(),
              );

              await ref
                  .read(taskControllerProvider.notifier)
                  .add(task);

              if (context.mounted) {
                context.go('/tasks');
              }
            },
            child: const Text('保存'),
          ),
        ],
      ),
    );
  }
}
