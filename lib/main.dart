import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

// Root App Widget (Stateless)
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Workshop Todo App',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: TodoHomeScreen(),
    );
  }
}

class Task {
  String title;
  bool isCompleted;

  Task({required this.title, this.isCompleted = false});
}

// Main Home Screen (Stateless for now)
class TodoHomeScreen extends StatefulWidget {
  const TodoHomeScreen({super.key});

  @override
  State<TodoHomeScreen> createState() => _TodoHomeScreenState();
}

class _TodoHomeScreenState extends State<TodoHomeScreen> {
  List<Task> tasks = [
    Task(title: 'Task 1', isCompleted: false),
    Task(title: 'Task 2', isCompleted: true),
    Task(title: 'Task 3', isCompleted: false),
  ];

  // Toggle task completion
  void _toggleTask(int index) {
    setState(() {
      tasks[index].isCompleted = !tasks[index].isCompleted;
    });
  }

  // Delete task
  void _deleteTask(int index) {
    setState(() {
      tasks.removeAt(index);
    });
  }

  final TextEditingController _taskController = TextEditingController();

  // Add new task method
  void _addTask() {
    if (_taskController.text.isNotEmpty) {
      setState(() {
        tasks.add(Task(title: _taskController.text));
        _taskController.clear();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Flutter Todo Workshop'), backgroundColor: Colors.blue),
      body: Center(
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.all(16),
              color: Colors.blue.shade50,
              width: double.infinity,
              child: Text('${tasks.length} Total Tasks', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ),

            // Add Task Input
            Padding(
              padding: EdgeInsets.all(16),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _taskController,
                      decoration: InputDecoration(hintText: 'Add a new task...', border: OutlineInputBorder()),
                    ),
                  ),
                  SizedBox(width: 16),
                  ElevatedButton(onPressed: _addTask, child: Text('Add')),
                ],
              ),
            ),

            // Task List
            Expanded(
              child: ListView.builder(
                itemCount: tasks.length,
                itemBuilder: (context, index) {
                  return _buildTaskItem(index);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  ListTile _buildTaskItem(int index) {
    Task task = tasks[index];

    return ListTile(
      leading: Icon(
        task.isCompleted ? Icons.check_box : Icons.check_box_outline_blank,
        color: task.isCompleted ? Colors.green : Colors.grey,
      ),
      title: Text(
        task.title,
        style: TextStyle(decoration: task.isCompleted ? TextDecoration.lineThrough : TextDecoration.none),
      ),
      onTap: () => _toggleTask(index),
      trailing: IconButton(icon: Icon(Icons.delete_outline), onPressed: () => _deleteTask(index)),
    );
  }

  @override
  void dispose() {
    _taskController.dispose();
    super.dispose();
  }
}
