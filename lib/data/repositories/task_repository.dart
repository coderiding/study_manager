import 'package:sqflite/sqflite.dart';
import '../../core/database/app_database.dart';
import '../models/task_model.dart';

class TaskRepository {
  final Database db = AppDatabase.instance.db;

  Future<List<TaskModel>> getAll() async {
    final list = await db.query('tasks');
    return list.map(TaskModel.fromMap).toList();
  }

  Future<void> insert(TaskModel task) async {
    await db.insert('tasks', task.toMap());
  }

   Future<void> update(TaskModel task) async {
    await db.update(
      'tasks',
      task.toMap(),
      where: 'id = ?',
      whereArgs: [task.id],
    );
  }

  Future<void> delete(String id) async {
    await db.delete(
      'tasks',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
