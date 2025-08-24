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
class TodoHomeScreen extends StatelessWidget {
  const TodoHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    List<Task> tasks = [
      Task(title: 'Task 1', isCompleted: false),
      Task(title: 'Task 2', isCompleted: true),
      Task(title: 'Task 3', isCompleted: false),
    ];

    return Scaffold(
      appBar: AppBar(title: Text('Flutter Todo Workshop'), backgroundColor: Colors.blue),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.task_alt, size: 80, color: Colors.blue),
            SizedBox(height: 16),
            Text('Welcome to Flutter!', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text('Let\'s build a todo app together', style: TextStyle(fontSize: 16, color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}
