import 'dart:io';
import 'package:flutter/material.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

class AppDatabase {
  static final AppDatabase instance = AppDatabase._();
  AppDatabase._();

  late Database db;

  Future<void> init() async {
    // Windows / macOS / Linux 使用 ffi
    if (Platform.isWindows || Platform.isLinux || Platform.isMacOS) {
      sqfliteFfiInit();
      var databaseFactory = databaseFactoryFfi;
      final path = join(await getDatabasesPath(), 'study_manager.db');

      debugPrint('📁 Database windows path: $path');
      
      db = await databaseFactory.openDatabase(path, options: OpenDatabaseOptions(
        version: 1,
        onCreate: _onCreate,
      ));
    } else {
      // Android / iOS
      final path = join(await getDatabasesPath(), 'study_manager.db');

      debugPrint('📁 Database android / ios path: $path');

      db = await openDatabase(
        path,
        version: 1,
        onCreate: _onCreate,
      );
    }
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE tasks (
        id TEXT PRIMARY KEY,
        title TEXT,
        subject TEXT,
        content TEXT,
        created_at INTEGER
      )
    ''');

    await db.execute('''
      CREATE TABLE reviews (
        id TEXT PRIMARY KEY,
        task_id TEXT,
        review_at INTEGER,
        finished INTEGER
      )
    ''');
  }
}
