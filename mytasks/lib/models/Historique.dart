import 'package:flutter/material.dart';
import 'package:mytasks/models/record.dart'; // 👈 AJOUTE ÇA

class HistoriquePage extends StatelessWidget {
  final List<Record> tasks;

  const HistoriquePage({required this.tasks, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (tasks.isEmpty) {
      return const Center(child: Text("Aucune tâche réalisée"));
    }

    return ListView.builder(
      itemCount: tasks.length,
      itemBuilder: (context, index) {
        final task = tasks[index];

        return ListTile(
          title: Text(
            task.title,
            style: const TextStyle(decoration: TextDecoration.lineThrough),
          ),
          subtitle: Text(task.description),
        );
      },
    );
  }
}
