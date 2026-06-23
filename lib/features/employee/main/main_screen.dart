import 'package:flutter/material.dart';

import 'package:taskio/features/home/screens/home_screen.dart';
import 'package:taskio/features/dashboard/screens/dashboard_screen.dart';
import 'package:taskio/features/team/screens/team_screen.dart';
import 'package:taskio/features/tasks/screens/tasks_screen.dart';
import 'package:taskio/features/projects/screens/projects_screen.dart';
import 'package:taskio/features/chat/screens/chat_screen.dart';
import 'package:taskio/features/profile/screens/me_screen.dart';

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

    final List<Widget> screens = isManager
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

    final List<BottomNavigationBarItem> items = isManager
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
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF4F46E5),
        unselectedItemColor: Colors.grey,

        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },

        items: items,
      ),
    );
  }
}