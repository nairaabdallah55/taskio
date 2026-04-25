import 'package:flutter/material.dart';

import 'package:taskio/features/shared/widgets/app_bar_widget.dart';
import 'package:taskio/features/shared/widgets/notifications_dropdown.dart';
import 'project_details_screen.dart';

class ProjectsScreen extends StatefulWidget {
  const ProjectsScreen({super.key});

  @override
  State<ProjectsScreen> createState() => _ProjectsScreenState();
}

class _ProjectsScreenState extends State<ProjectsScreen> {
  bool isGrid = true;

  final List<NotificationModel> notifications = [
    NotificationModel(title: "@Ahmed mentioned you", body: "Check this issue", isNew: true),
    NotificationModel(title: "New Task Assigned", body: "Fix login bug", isNew: true),
    NotificationModel(title: "Sprint Started", body: "Sprint 12 is live"),
    NotificationModel(title: "Task Updated", body: "UI updated"),
  ];

  final List<Map<String, dynamic>> projects = [
    {
      "name": "Taskio App",
      "tasks": 12,
      "done": 7,
      "members": 5,
      "color": Colors.indigo,
      "status": "Active",
    },
    {
      "name": "Dashboard System",
      "tasks": 8,
      "done": 8,
      "members": 3,
      "color": Colors.green,
      "status": "Completed",
    },
    {
      "name": "Chat Module",
      "tasks": 5,
      "done": 2,
      "members": 4,
      "color": Colors.orange,
      "status": "Active",
    },
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    int activeCount =
        projects.where((p) => p["status"] == "Active").length;

    int completedCount =
        projects.where((p) => p["status"] == "Completed").length;

    int membersCount = projects.fold(
      0,
          (sum, p) => sum + (p["members"] as int),
    );

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,

      // ✅ التعديل الوحيد
      appBar: AppBarWidget(notifications: notifications),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ================= HEADER =================
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Projects",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : Colors.black,
                  ),
                ),

                Row(
                  children: [
                    IconButton(
                      onPressed: () => setState(() => isGrid = true),
                      icon: Icon(
                        Icons.grid_view,
                        color: isGrid ? Colors.blue : Colors.grey,
                      ),
                    ),
                    IconButton(
                      onPressed: () => setState(() => isGrid = false),
                      icon: Icon(
                        Icons.view_list,
                        color: !isGrid ? Colors.blue : Colors.grey,
                      ),
                    ),

                    const SizedBox(width: 6),

                    GestureDetector(
                      onTap: () {},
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
                            Icon(Icons.add,
                                color: Colors.white, size: 18),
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

            // ================= STATS =================
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _statBox("Active", activeCount.toString(), Colors.green),
                _statBox("Completed", completedCount.toString(), Colors.blue),
                _statBox("Members", membersCount.toString(), Colors.orange),
              ],
            ),

            const SizedBox(height: 20),

            // ================= PROJECTS =================
            Expanded(
              child: isGrid
                  ? GridView.builder(
                itemCount: projects.length,
                gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.95,
                ),
                itemBuilder: (context, index) {
                  final project = projects[index];

                  final total = project["tasks"] as int;
                  final done = project["done"] as int;
                  final progress = total == 0 ? 0.0 : done / total;

                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ProjectDetailsScreen(
                            name: project["name"],
                            tasksCount: "${project["tasks"]}",
                            color: project["color"],
                          ),
                        ),
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: project["color"],
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(Icons.folder,
                              color: Colors.white),

                          const Spacer(),

                          Text(
                            project["name"],
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 6),

                          Text(
                            "$done/$total Tasks",
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 12,
                            ),
                          ),

                          const SizedBox(height: 10),

                          ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: LinearProgressIndicator(
                              value: progress,
                              backgroundColor: Colors.white24,
                              valueColor:
                              const AlwaysStoppedAnimation(
                                  Colors.white),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              )
                  : ListView.builder(
                itemCount: projects.length,
                itemBuilder: (context, index) {
                  final project = projects[index];

                  return Card(
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: project["color"],
                      ),
                      title: Text(project["name"]),
                      subtitle: Text(
                        "${project["done"]}/${project["tasks"]} tasks",
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _statBox(String title, String value, Color color) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Text(
              value,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: color,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              title,
              style: const TextStyle(fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}