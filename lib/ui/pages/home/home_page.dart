import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("学习管理系统")),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ElevatedButton(
              onPressed: () => context.go('/tasks'),
              child: const Text("查看任务"),
            ),
            ElevatedButton(
              onPressed: () => context.go('/tasks/create'),
              child: const Text("添加任务"),
            ),
            ElevatedButton(
              onPressed: () => context.go('/reviews/today'),
              child: const Text("今日复习"),
            ),
          ],
        ),
      ),
    );
  }
}
