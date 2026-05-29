import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/task_provider.dart';

class HomeScreen extends StatelessWidget {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _categoryController = TextEditingController();

  HomeScreen({super.key});

  void _showAddTaskDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Add New Task"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(labelText: "Task Title"),
            ),
            TextField(
              controller: _categoryController,
              decoration: const InputDecoration(labelText: "Category"),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () {
              if (_titleController.text.isNotEmpty) {
                Provider.of<TaskProvider>(context, listen: false)
                    .addTask(_titleController.text, _categoryController.text);
                _titleController.clear();
                _categoryController.clear();
                Navigator.of(ctx).pop();
              }
            },
            child: const Text("Add"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("My Tasks")),
      body: Consumer<TaskProvider>(
        builder: (context, taskData, child) => ListView.builder(
          itemCount: taskData.tasks.length,
          itemBuilder: (ctx, i) => Card(
            margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            child: ListTile(
              leading: Checkbox(
                value: taskData.tasks[i].isDone,
                onChanged: (_) => taskData.toggleTaskStatus(taskData.tasks[i].id),
              ),
              title: Text(
                taskData.tasks[i].title,
                style: TextStyle(
                  decoration: taskData.tasks[i].isDone
                      ? TextDecoration.lineThrough
                      : null,
                ),
              ),
              subtitle: Text("Category: ${taskData.tasks[i].category}"),
              trailing: IconButton(
                icon: const Icon(Icons.delete, color: Colors.red),
                onPressed: () => taskData.deleteTask(taskData.tasks[i].id),
              ),
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddTaskDialog(context),
        child: const Icon(Icons.add),
      ),
    );
  }
}