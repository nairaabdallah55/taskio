import 'package:flutter/material.dart';
import '../task_card.dart';

class TasksSection extends StatelessWidget {
  const TasksSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "MY TASKS TODAY",
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w600,
            color: isDark ? Colors.white70 : Colors.grey,
          ),
        ),

        const SizedBox(height: 10),

        SizedBox(
          height: 140,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: const [
              SizedBox(
                width: 260,
                child: TaskCard(
                  title: "Fix login bug",
                  status: "In Progress",
                  priority: "High",
                ),
              ),
              SizedBox(width: 10),
              SizedBox(
                width: 260,
                child: TaskCard(
                  title: "Update dashboard UI",
                  status: "Done",
                  priority: "Medium",
                ),
              ),
              SizedBox(width: 10),
              SizedBox(
                width: 260,
                child: TaskCard(
                  title: "Prepare sprint report",
                  status: "In Progress",
                  priority: "Low",
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}