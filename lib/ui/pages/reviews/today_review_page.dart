import 'package:flutter/material.dart';

class TodayReviewPage extends StatelessWidget {
  const TodayReviewPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('今日复习'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          _ReviewCard(
            title: '英语单词：Unit 3',
            subtitle: '第 2 次复习（艾宾浩斯）',
          ),
          _ReviewCard(
            title: '数学：二次函数',
            subtitle: '第 1 次复习',
          ),
        ],
      ),
    );
  }
}

class _ReviewCard extends StatelessWidget {
  final String title;
  final String subtitle;

  const _ReviewCard({
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.check_circle_outline),
      ),
    );
  }
}
