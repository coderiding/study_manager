import 'package:flutter/material.dart';

class DailyPlanPage extends StatelessWidget {
  const DailyPlanPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('今日学习计划'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          _SectionTitle('🧠 需要复习'),
          _PlanItem(
            title: '英语单词',
            desc: '第 3 次复习（艾宾浩斯）',
          ),
          _PlanItem(
            title: '物理公式',
            desc: '第 1 次复习',
          ),
          SizedBox(height: 16),
          _SectionTitle('📘 新任务'),
          _PlanItem(
            title: '数学作业',
            desc: '预计 40 分钟',
          ),
          SizedBox(height: 16),
          _SectionTitle('🏃 生活建议'),
          _PlanItem(
            title: '户外运动',
            desc: '跳绳 / 慢跑 20 分钟',
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String text;

  const _SectionTitle(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

class _PlanItem extends StatelessWidget {
  final String title;
  final String desc;

  const _PlanItem({
    required this.title,
    required this.desc,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        title: Text(title),
        subtitle: Text(desc),
        trailing: const Icon(Icons.chevron_right),
      ),
    );
  }
}
