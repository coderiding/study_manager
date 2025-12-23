import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:uuid/uuid.dart';

import '../../../logic/providers/app_providers.dart';
import '../../../data/models/task_model.dart';

class CreateTaskPage extends ConsumerStatefulWidget {
  final TaskModel? task;

  const CreateTaskPage({super.key, this.task});

  @override
  ConsumerState<CreateTaskPage> createState() => _CreateTaskPageState();
}

class _CreateTaskPageState extends ConsumerState<CreateTaskPage> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController titleCtrl;
  late final TextEditingController subjectCtrl;
  late final TextEditingController contentCtrl;

  bool get isEdit => widget.task != null;

  @override
  void initState() {
    super.initState();
    titleCtrl = TextEditingController(text: widget.task?.title ?? '');
    subjectCtrl = TextEditingController(text: widget.task?.subject ?? '');
    contentCtrl = TextEditingController(text: widget.task?.content ?? '');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? '编辑任务' : '创建任务'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: titleCtrl,
                decoration: const InputDecoration(
                  labelText: '任务标题 *',
                  border: OutlineInputBorder(),
                ),
                validator: (v) =>
                    v == null || v.trim().isEmpty ? '任务标题不能为空' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: subjectCtrl,
                decoration: const InputDecoration(
                  labelText: '学科',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: contentCtrl,
                maxLines: 4,
                decoration: const InputDecoration(
                  labelText: '任务内容 *',
                  border: OutlineInputBorder(),
                ),
                validator: (v) =>
                    v == null || v.trim().isEmpty ? '任务内容不能为空' : null,
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () async {
                    if (!_formKey.currentState!.validate()) return;

                    final task = TaskModel(
                      id: widget.task?.id ?? const Uuid().v4(),
                      title: titleCtrl.text.trim(),
                      subject: subjectCtrl.text.trim(),
                      content: contentCtrl.text.trim(),
                      createdAt:
                          widget.task?.createdAt ?? DateTime.now(),
                    );

                    final controller =
                        ref.read(taskControllerProvider.notifier);

                    if (isEdit) {
                      await controller.update(task);
                    } else {
                      await controller.add(task);
                    }

                    if (mounted) context.pop();
                  },
                  child: Text(isEdit ? '更新任务' : '保存任务'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

