import 'package:flutter/material.dart';
import '../db/database_helper.dart';
import '../models/task.dart';

class AddEditTaskScreen extends StatefulWidget {
  final DatabaseHelper dbHelper;
  final Task? task;

  AddEditTaskScreen({required this.dbHelper, this.task});

  @override
  _AddEditTaskScreenState createState() => _AddEditTaskScreenState();
}

class _AddEditTaskScreenState extends State<AddEditTaskScreen> {
  final _formKey = GlobalKey<FormState>();
  late String _title;
  late String _description;

  @override
  void initState() {
    super.initState();
    _title = widget.task?.title ?? '';
    _description = widget.task?.description ?? '';
  }

  void _saveTask() async {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      if (widget.task == null) {
        await widget.dbHelper.insertTask(Task(title: _title, description: _description));
      } else {
        await widget.dbHelper.updateTask(Task(
          id: widget.task!.id,
          title: _title,
          description: _description,
        ));
      }
      Navigator.of(context).pop(true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.task == null ? 'Добавить задачу' : 'Редактировать задачу'),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                initialValue: _title,
                decoration: InputDecoration(labelText: 'Название'),
                validator: (val) => val == null || val.isEmpty ? 'Введите название' : null,
                onSaved: (val) => _title = val!,
              ),
              TextFormField(
                initialValue: _description,
                decoration: InputDecoration(labelText: 'Описание'),
                validator: (val) => val == null || val.isEmpty ? 'Введите описание' : null,
                onSaved: (val) => _description = val!,
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: _saveTask,
                child: Text('Сохранить'),
              )
            ],
          ),
        ),
      ),
    );
  }
}
