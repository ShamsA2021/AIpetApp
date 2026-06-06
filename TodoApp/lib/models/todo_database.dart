import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'todo_model.dart';

class TodoDatabase {
  static final TodoDatabase _instance = TodoDatabase._internal();
  static Database? _database;

  factory TodoDatabase() {
    return _instance;
  }

  TodoDatabase._internal();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final databasesPath = await getDatabasesPath();
    final path = join(databasesPath, 'todo_app.db');

    return openDatabase(
      path,
      version: 1,
      onCreate: _createDb,
    );
  }

  Future<void> _createDb(Database db, int version) async {
    await db.execute(
      '''
      CREATE TABLE todos(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT NOT NULL,
        description TEXT,
        isCompleted INTEGER DEFAULT 0,
        priority TEXT DEFAULT 'medium',
        category TEXT DEFAULT 'personal',
        createdAt TEXT NOT NULL,
        dueDate TEXT
      )
      ''',
    );
  }

  // Create
  Future<int> insertTodo(TodoItem todo) async {
    final db = await database;
    return await db.insert(
      'todos',
      todo.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // Read
  Future<List<TodoItem>> getTodos() async {
    final db = await database;
    final maps = await db.query('todos');
    return List.generate(
      maps.length,
      (i) => TodoItem.fromMap(maps[i]),
    );
  }

  // Read by category
  Future<List<TodoItem>> getTodosByCategory(String category) async {
    final db = await database;
    final maps = await db.query(
      'todos',
      where: 'category = ?',
      whereArgs: [category],
    );
    return List.generate(
      maps.length,
      (i) => TodoItem.fromMap(maps[i]),
    );
  }

  // Search
  Future<List<TodoItem>> searchTodos(String query) async {
    final db = await database;
    final maps = await db.query(
      'todos',
      where: 'title LIKE ? OR description LIKE ?',
      whereArgs: ['%$query%', '%$query%'],
    );
    return List.generate(
      maps.length,
      (i) => TodoItem.fromMap(maps[i]),
    );
  }

  // Update
  Future<int> updateTodo(TodoItem todo) async {
    final db = await database;
    return await db.update(
      'todos',
      todo.toMap(),
      where: 'id = ?',
      whereArgs: [todo.id],
    );
  }

  // Delete
  Future<int> deleteTodo(int id) async {
    final db = await database;
    return await db.delete(
      'todos',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // Delete all completed
  Future<int> deleteCompleted() async {
    final db = await database;
    return await db.delete(
      'todos',
      where: 'isCompleted = ?',
      whereArgs: [1],
    );
  }

  // Get statistics
  Future<Map<String, int>> getStats() async {
    final db = await database;
    final totalResult = await db.rawQuery('SELECT COUNT(*) as count FROM todos');
    final completedResult = await db.rawQuery('SELECT COUNT(*) as count FROM todos WHERE isCompleted = 1');
    
    return {
      'total': totalResult.first['count'] as int? ?? 0,
      'completed': completedResult.first['count'] as int? ?? 0,
    };
  }

  // Close database
  Future<void> closeDatabase() async {
    final db = await database;
    db.close();
  }
}
