import 'package:flutter/material.dart';

import 'package:taskio/features/manager/manager_main_screen.dart';
import 'package:taskio/features/team/screens/team_screen.dart';
import 'package:taskio/features/team/screens/team_reports_screen.dart';
import 'package:taskio/features/tasks/screens/tasks_screen.dart';
import 'package:taskio/features/projects/screens/projects_screen.dart';
import 'package:taskio/features/chat/screens/chat_screen.dart';
import 'package:taskio/features/profile/screens/me_screen.dart';

class ManagerShell extends StatefulWidget {
  const ManagerShell({super.key});

  @override
  State<ManagerShell> createState() => _ManagerShellState();
}

class _ManagerShellState extends State<ManagerShell> {
  int currentIndex = 0;

  final List<Widget> pages = const [
    ManagerMainScreen(),
    TeamScreen(),
    TeamReportsScreen(),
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
            icon: Icon(Icons.dashboard),
            label: "Dashboard",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.groups),
            label: "Teams",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bar_chart),
            label: "Reports",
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