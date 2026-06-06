import 'package:flutter/material.dart';
import '../models/todo_model.dart';
import '../models/todo_database.dart';

class TodoProvider extends ChangeNotifier {
  final TodoDatabase _database = TodoDatabase();
  List<TodoItem> _todos = [];
  String _filterCategory = 'all';
  String _searchQuery = '';

  List<TodoItem> get todos {
    List<TodoItem> filtered = _todos;

    // Filter by category
    if (_filterCategory != 'all') {
      filtered = filtered.where((todo) => todo.category == _filterCategory).toList();
    }

    // Search
    if (_searchQuery.isNotEmpty) {
      filtered = filtered
          .where((todo) =>
              todo.title.toLowerCase().contains(_searchQuery.toLowerCase()) ||
              todo.description.toLowerCase().contains(_searchQuery.toLowerCase()))
          .toList();
    }

    return filtered;
  }

  String get filterCategory => _filterCategory;
  String get searchQuery => _searchQuery;

  // Load todos
  Future<void> loadTodos() async {
    _todos = await _database.getTodos();
    notifyListeners();
  }

  // Add todo
  Future<void> addTodo(TodoItem todo) async {
    final id = await _database.insertTodo(todo);
    _todos.add(todo.copyWith(id: id));
    notifyListeners();
  }

  // Update todo
  Future<void> updateTodo(TodoItem todo) async {
    await _database.updateTodo(todo);
    final index = _todos.indexWhere((t) => t.id == todo.id);
    if (index != -1) {
      _todos[index] = todo;
      notifyListeners();
    }
  }

  // Toggle complete
  Future<void> toggleTodo(TodoItem todo) async {
    final updated = todo.copyWith(isCompleted: !todo.isCompleted);
    await updateTodo(updated);
  }

  // Delete todo
  Future<void> deleteTodo(int id) async {
    await _database.deleteTodo(id);
    _todos.removeWhere((todo) => todo.id == id);
    notifyListeners();
  }

  // Delete all completed
  Future<void> deleteCompleted() async {
    await _database.deleteCompleted();
    _todos.removeWhere((todo) => todo.isCompleted);
    notifyListeners();
  }

  // Set filter
  void setFilterCategory(String category) {
    _filterCategory = category;
    notifyListeners();
  }

  // Search
  void search(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  // Get statistics
  Future<Map<String, int>> getStats() async {
    return await _database.getStats();
  }
}
