import 'package:flutter/material.dart';
import 'db/database_helper.dart';
import 'screens/task_list_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final dbHelper = DatabaseHelper(
    host: 'localhost',
    port: 5432,
    databaseName: 'todolist',
    username: 'postgres',
    password: '0910',
  );

  await dbHelper.open();

  runApp(MyApp(dbHelper: dbHelper));
}

class MyApp extends StatelessWidget {
  final DatabaseHelper dbHelper;

  MyApp({required this.dbHelper});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Список задач',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: TaskListScreen(dbHelper: dbHelper),
    );
  }
}
