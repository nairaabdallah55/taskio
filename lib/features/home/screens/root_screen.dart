import 'package:flutter/material.dart';

import 'package:taskio/features/home/screens/home_screen.dart';
import 'package:taskio/features/dashboard/screens/dashboard_screen.dart';

class RootScreen extends StatefulWidget {
  const RootScreen({
    super.key,
    required this.onSectionChange, // 🔥 الجديد
  });

  // 🔥 بنبعت هل إحنا في Dashboard ولا Home
  final Function(bool isDashboard) onSectionChange;

  @override
  State<RootScreen> createState() => _RootScreenState();
}

class _RootScreenState extends State<RootScreen> {
  bool showDashboard = false;

  void toggleScreen() {
    setState(() {
      showDashboard = !showDashboard;
    });

    // 🔥 هنا بنبلغ الـ MainScreen
    widget.onSectionChange(showDashboard);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        transitionBuilder: (child, animation) {
          return FadeTransition(
            opacity: animation,
            child: child,
          );
        },

        child: showDashboard
            ? DashboardScreen(
          key: const ValueKey("dashboard"),
          onToggle: toggleScreen,
        )
            : HomeScreen(
          key: const ValueKey("home"),
          onToggle: toggleScreen,
        ),
      ),
    );
  }
}