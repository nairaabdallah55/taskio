import 'package:flutter/material.dart';

// 👇 لازم دول يكونوا screens حقيقية عندك
import 'package:taskio/features/shared/screens/home_screen.dart';
import 'package:taskio/features/shared/screens/tasks_screen.dart';
import 'package:taskio/features/shared/screens/projects_screen.dart';
import 'package:taskio/features/shared/screens/chat_screen.dart';
import 'package:taskio/features/shared/screens/me_screen.dart';

class EmployeeShell extends StatefulWidget {
  const EmployeeShell({super.key});

  @override
  State<EmployeeShell> createState() => _EmployeeShellState();
}

class _EmployeeShellState extends State<EmployeeShell> {
  int currentIndex = 0;

  final List<Widget> pages = const [
    HomeScreen(),
    TasksScreen(),
    ProjectsScreen(),
    ChatScreen(),
    MeScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[currentIndex],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },

        selectedItemColor: const Color(0xFF4F46E5),
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,

        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.check_box),
            label: "Tasks",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.folder),
            label: "Projects",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.chat),
            label: "Chat",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Me",
          ),
        ],
      ),
    );
  }
}