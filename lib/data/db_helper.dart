import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DBHelper {
  static Database? _database;

  static Future<Database> get database async {
    if (_database != null) return _database!;

    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'jadwalku.db');

    _database = await openDatabase(
      path,
      version: 1,
      onCreate: (db, _) async {
        await db.execute('''
          CREATE TABLE tasks (
            id TEXT PRIMARY KEY,
            title TEXT,
            description TEXT,
            priority TEXT,
            dueDate TEXT,
            isCompleted INTEGER,
            createdAt TEXT,
            updatedAt TEXT
          )
        ''');
      },
    );

    return _database!;
  }
}
