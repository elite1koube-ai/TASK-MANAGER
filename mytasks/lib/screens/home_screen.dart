import 'package:flutter/material.dart';
import 'package:mytasks/Acceuil.dart';
import 'package:mytasks/Parametre.dart';
import 'package:mytasks/models/Historique.dart';
import 'package:mytasks/models/record.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key, required String userName}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  List<Record> activeTasks = [];
  List<Record> completedTasks = [];

  void _onItemTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  void _completeTask(Record task) {
    setState(() {
      activeTasks.remove(task);
      completedTasks.add(task);
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      AccueilPage(tasks: activeTasks, onComplete: _completeTask),
      HistoriquePage(tasks: completedTasks),
      const ParametrePage(),
    ];

    return Scaffold(
      body: pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Accueil"),
          BottomNavigationBarItem(
            icon: Icon(Icons.history),
            label: "Historique",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: "Paramètres",
          ),
        ],
      ),
    );
  }
}
