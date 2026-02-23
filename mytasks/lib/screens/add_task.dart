import 'package:flutter/material.dart';
import 'package:mytasks/models/tasks.dart';

class AddTaskScreen extends StatefulWidget {
  final String userName;

  const AddTaskScreen({super.key, required this.userName});

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  DateTime? _selectedDate;

  void _saveTask() {
    if (_titleController.text.isEmpty) return;

    final task = Task(
      title: _titleController.text,
      userName: widget.userName,
      createdAt: DateTime.now(),
      dueDate: _selectedDate,
      isDone: false,
    );

    Navigator.pop(context, task); // ✅ UNE SEULE FOIS
  }

  Future<void> _pickDate() async {
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2023),
      lastDate: DateTime(2100),
    );

    if (pickedDate != null) {
      setState(() {
        _selectedDate = pickedDate;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Ajouter une tâche")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: "Titre",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: _descriptionController,
              decoration: const InputDecoration(
                labelText: "Description",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  _selectedDate == null
                      ? "Aucune date choisie"
                      : "Date : ${_selectedDate!.day}/${_selectedDate!.month}/${_selectedDate!.year}",
                ),
                TextButton(
                  onPressed: _pickDate,
                  child: const Text("Choisir une date"),
                ),
              ],
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _saveTask,
              child: const Text("Enregistrer"),
            ),
          ],
        ),
      ),
    );
  }
}
