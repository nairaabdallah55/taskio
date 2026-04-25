import 'package:flutter/material.dart';

import '../widgets/task_card.dart';
import '../widgets/app_bar_widget.dart';
import '../widgets/notifications_dropdown.dart';
import 'package:taskio/features/shared/screens/issue_detail_screen.dart';
import 'package:taskio/features/shared/widgets/create_task_sheet.dart';

class TasksScreen extends StatefulWidget {
  const TasksScreen({super.key});

  @override
  State<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends State<TasksScreen> {
  List<Map<String, String>> tasks = [
    {"title": "Fix login bug", "status": "In Progress", "priority": "High"},
    {"title": "Update UI design", "status": "Done", "priority": "Medium"},
    {"title": "Create API integration", "status": "To Do", "priority": "High"},
  ];

  final List<NotificationModel> notifications = [
    NotificationModel(
        title: "@Ahmed mentioned you",
        body: "Check this issue",
        isNew: true),
    NotificationModel(
        title: "New Task Assigned",
        body: "Fix login bug",
        isNew: true),
    NotificationModel(title: "Sprint Started", body: "Sprint 12 is live"),
    NotificationModel(title: "Task Updated", body: "UI updated"),
  ];

  String selectedFilter = "All";
  String searchText = "";

  // ⭐ مهم جدًا
  bool isGrid = false;

  List<Map<String, String>> get filteredTasks {
    return tasks.where((task) {
      final matchesFilter =
          selectedFilter == "All" || task["status"] == selectedFilter;

      final matchesSearch =
      task["title"]!.toLowerCase().contains(searchText.toLowerCase());

      return matchesFilter && matchesSearch;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBarWidget(notifications: notifications),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            // ================= HEADER =================
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "My Tasks",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : Colors.black,
                  ),
                ),

                Row(
                  children: [

                    // GRID BUTTON
                    IconButton(
                      onPressed: () {
                        setState(() {
                          isGrid = true;
                        });
                      },
                      icon: Icon(
                        Icons.grid_view,
                        color: isGrid ? Colors.blue : Colors.grey,
                      ),
                    ),

                    // LIST BUTTON
                    IconButton(
                      onPressed: () {
                        setState(() {
                          isGrid = false;
                        });
                      },
                      icon: Icon(
                        Icons.view_list,
                        color: !isGrid ? Colors.blue : Colors.grey,
                      ),
                    ),

                    const SizedBox(width: 6),

                    // NEW BUTTON
                    GestureDetector(
                      onTap: () {
                        showCreateTaskSheet(context);
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFF4F46E5),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Row(
                          children: [
                            Icon(Icons.add, color: Colors.white, size: 18),
                            SizedBox(width: 4),
                            Text(
                              "New",
                              style: TextStyle(color: Colors.white),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 15),

            // SEARCH
            TextField(
              onChanged: (value) {
                setState(() => searchText = value);
              },
              decoration: InputDecoration(
                hintText: "Search tasks...",
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor:
                isDark ? Colors.grey.shade800 : Colors.grey.shade100,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 15),

            // FILTERS
            Row(
              children: ["All", "To Do", "In Progress", "Done"]
                  .map((filter) {
                final isSelected = selectedFilter == filter;

                return Expanded(
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedFilter = filter;
                      });
                    },
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? const Color(0xFF4F46E5)
                            : (isDark
                            ? Colors.grey.shade800
                            : Colors.grey.shade200),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Center(
                        child: Text(
                          filter,
                          style: TextStyle(
                            color: isSelected
                                ? Colors.white
                                : isDark
                                ? Colors.white
                                : Colors.black,
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),

            const SizedBox(height: 15),

            // ================= TASKS (FIXED GRID/LIST) =================
            Expanded(
              child: isGrid
                  ? GridView.builder(
                itemCount: filteredTasks.length,
                gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.9,
                ),
                itemBuilder: (context, index) {
                  final task = filteredTasks[index];

                  return TaskCard(
                    title: task["title"]!,
                    status: task["status"]!,
                    priority: task["priority"]!,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => IssueDetailScreen(
                            title: task["title"]!,
                          ),
                        ),
                      );
                    },
                  );
                },
              )
                  : ListView.builder(
                itemCount: filteredTasks.length,
                itemBuilder: (context, index) {
                  final task = filteredTasks[index];

                  return TaskCard(
                    title: task["title"]!,
                    status: task["status"]!,
                    priority: task["priority"]!,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => IssueDetailScreen(
                            title: task["title"]!,
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}