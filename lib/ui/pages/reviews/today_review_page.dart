import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../logic/providers/app_providers.dart';

class TodayReviewPage extends ConsumerWidget {
  const TodayReviewPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final list = ref.watch(todayReviewProvider);

    return Scaffold(
      appBar: AppBar(title: const Text("今日复习")),
      body: ListView.builder(
        itemCount: list.length,
        itemBuilder: (_, i) => ListTile(
          title: Text("复习任务：${list[i].taskId}"),
          subtitle: Text(list[i].reviewTime.toString()),
        ),
      ),
    );
  }
}
