import 'package:flutter/material.dart';
import 'package:mytasks/screens/add_task.dart';

class HomeScreen extends StatefulWidget {
  final String userName;

  const HomeScreen({super.key, required this.userName});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List tasks = [];

  void addTask(task) {
    setState(() {
      tasks.add(task);
    });
  }

  void toggleTask(task) {
    setState(() {
      task.isDone = !task.isDone;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Bienvenue ${widget.userName}")),
      body: tasks.isEmpty
          ? const Center(child: Text("Aucune tâche"))
          : ListView.builder(
              itemCount: tasks.length,
              itemBuilder: (context, index) {
                final task = tasks[index];

                return Card(
                  margin: const EdgeInsets.all(8),
                  child: ListTile(
                    title: Text(
                      task.title,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        decoration: task.isDone
                            ? TextDecoration.lineThrough
                            : null,
                      ),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("👤 ${task.userName}"),
                        Text(
                          "📅 Créée le : ${task.createdAt.day}/${task.createdAt.month}/${task.createdAt.year}",
                        ),
                        if (task.dueDate != null)
                          Text(
                            "⏳ À réaliser le : ${task.dueDate!.day}/${task.dueDate!.month}/${task.dueDate!.year}",
                          ),
                      ],
                    ),
                    trailing: Checkbox(
                      value: task.isDone,
                      onChanged: (_) => toggleTask(task),
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final newTask = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => AddTaskScreen(userName: widget.userName),
            ),
          );

          if (newTask != null) {
            addTask(newTask);
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
