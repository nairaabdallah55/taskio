import 'package:flutter/material.dart';

import 'package:taskio/features/shared/screens/home_screen.dart';
import 'package:taskio/features/shared/screens/dashboard_screen.dart';
import 'package:taskio/features/shared/screens/team_screen.dart';
import 'package:taskio/features/shared/screens/tasks_screen.dart';
import 'package:taskio/features/shared/screens/projects_screen.dart';
import 'package:taskio/features/shared/screens/chat_screen.dart';
import 'package:taskio/features/shared/screens/me_screen.dart';

class MainScreen extends StatefulWidget {
  final bool isManager;

  const MainScreen({
    super.key,
    required this.isManager,
  });

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final isManager = widget.isManager;

    final screens = isManager
        ? [
      const DashboardScreen(),
      const TeamScreen(),
      const TasksScreen(),
      const ProjectsScreen(),
      const ChatScreen(),
      const MeScreen(),
    ]
        : [
      const HomeScreen(),
      const TasksScreen(),
      const ProjectsScreen(),
      const ChatScreen(),
      const MeScreen(),
    ];

    final items = isManager
        ? const [
      BottomNavigationBarItem(
        icon: Icon(Icons.dashboard),
        label: "Dashboard",
      ),
      BottomNavigationBarItem(
        icon: Icon(Icons.group),
        label: "Team",
      ),
      BottomNavigationBarItem(
        icon: Icon(Icons.checklist),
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
    ]
        : const [
      BottomNavigationBarItem(
        icon: Icon(Icons.home),
        label: "Home",
      ),
      BottomNavigationBarItem(
        icon: Icon(Icons.checklist),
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
    ];

    return Scaffold(
      body: screens[currentIndex],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        selectedItemColor: const Color(0xFF4F46E5),
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,

        onTap: (i) {
          setState(() {
            currentIndex = i;
          });
        },

        items: items,
      ),
    );
  }
}