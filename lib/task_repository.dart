import 'data/db_helper.dart';
import 'task_model.dart';
import 'package:uuid/uuid.dart';

class TaskRepository {
  final _uuid = const Uuid();

  String generateId() => _uuid.v4();

  Future<List<Task>> getTasks() async {
    final db = await DBHelper.database;
    final result = await db.query('tasks', orderBy: 'createdAt DESC');

    return result.map((e) => Task.fromMap(e)).toList();
  }

  Future<void> insertTask(Task task) async {
    final db = await DBHelper.database;
    await db.insert('tasks', task.toMap());
  }

  Future<void> updateTask(Task task) async {
    final db = await DBHelper.database;
    await db.update(
      'tasks',
      task.toMap(),
      where: 'id = ?',
      whereArgs: [task.id],
    );
  }

  Future<void> deleteTask(String id) async {
    final db = await DBHelper.database;
    await db.delete('tasks', where: 'id = ?', whereArgs: [id]);
  }
}
