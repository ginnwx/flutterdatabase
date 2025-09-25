import 'package:postgres/postgres.dart';
import '../models/task.dart';

class DatabaseHelper {
  late PostgreSQLConnection _connection;

  DatabaseHelper({
    required String host,
    required int port,
    required String databaseName,
    required String username,
    required String password,
  }) {
    _connection = PostgreSQLConnection(
      host,
      port,
      databaseName,
      username: username,
      password: password,
    );
  }

  Future<void> open() async {
    await _connection.open();
    print('✅ Connected to PostgreSQL');
    await _createTableIfNotExists();
  }

  Future<void> close() async {
    await _connection.close();
    print('❌ Disconnected from PostgreSQL');
  }

  Future<void> _createTableIfNotExists() async {
    await _connection.query('''
      CREATE TABLE IF NOT EXISTS tasks (
        id SERIAL PRIMARY KEY,
        title TEXT NOT NULL,
        description TEXT NOT NULL
      )
    ''');
  }

  Future<List<Task>> getTasks() async {
    try {
      final results = await _connection.query(
        'SELECT id, title, description FROM tasks ORDER BY id ASC',
      );
      return results.map((row) => Task.fromRow(row)).toList();
    } catch (e) {
      print('Error getting tasks: $e');
      rethrow;
    }
  }

  Future<void> insertTask(Task task) async {
    await _connection.query(
      'INSERT INTO tasks (title, description) VALUES (@title, @description)',
      substitutionValues: {
        'title': task.title,
        'description': task.description,
      },
    );
  }

  Future<void> updateTask(Task task) async {
    if (task.id == null) throw Exception('Task id cannot be null');
    await _connection.query(
      'UPDATE tasks SET title = @title, description = @description WHERE id = @id',
      substitutionValues: {
        'id': task.id,
        'title': task.title,
        'description': task.description,
      },
    );
  }

  Future<void> deleteTask(int id) async {
    await _connection.query(
      'DELETE FROM tasks WHERE id = @id',
      substitutionValues: {'id': id},
    );
  }
}
