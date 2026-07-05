import 'package:flutter/material.dart';

class AccueilPage extends StatelessWidget {
  final List<Record> tasks;
  final Function(Record) onComplete;

  const AccueilPage({required this.tasks, required this.onComplete});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: tasks.length,
      itemBuilder: (context, index) {
        final task = tasks[index];

        return ListTile(
          title: Text(task.title),
          subtitle: Text(task.description),
          trailing: IconButton(
            icon: Icon(Icons.check, color: Colors.green),
            onPressed: () => onComplete(task),
          ),
        );
      },
    );
  }
}
