import 'package:flutter/material.dart';

class ProjectDetailsScreen extends StatelessWidget {
  final String name;
  final String tasksCount;
  final Color color;

  const ProjectDetailsScreen({
    super.key,
    required this.name,
    required this.tasksCount,
    required this.color,
  });
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,

      // ================= APP BAR =================
      appBar: AppBar(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        elevation: 0,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Image.asset("assets/images/logo.png", height: 50),
            Icon(Icons.more_vert, color: isDark ? Colors.white : Colors.black),
          ],
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // ================= TITLE =================
            const Text(
              "Auth Service",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 6),

            const Text(
              "Authentication & authorization microservice for the platform. Handles user login, OAuth, session management, and role-based access control.",
              style: TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 20),

            // ================= OVERALL PROGRESS HEADER =================
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text("Overall Progress",
                    style: TextStyle(fontWeight: FontWeight.bold)),
                Text("72%",
                    style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.blue)),
              ],
            ),

            const SizedBox(height: 8),

            // ================= PROGRESS BAR =================
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: const LinearProgressIndicator(
                value: 0.72,
                minHeight: 8,
                backgroundColor: Colors.black12,
                valueColor: AlwaysStoppedAnimation(Colors.blue),
              ),
            ),

            const SizedBox(height: 8),

            // ================= TASK INFO =================
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text("13 of 18 tasks completed",
                    style: TextStyle(color: Colors.grey)),
                Text("5 remaining",
                    style: TextStyle(color: Colors.grey)),
              ],
            ),

            const SizedBox(height: 20),

            // ================= STATS CARDS =================
            Row(
              children: [
                _statCard(Icons.group, "4", "Members", Colors.indigo),
                const SizedBox(width: 10),
                _statCard(Icons.work, "2", "In Progress", Colors.orange),
                const SizedBox(width: 10),
                _statCard(Icons.check_circle, "2", "Done", Colors.green),
              ],
            ),

            const SizedBox(height: 25),

            // ================= MILESTONES =================
            const Text(
              "MILESTONES",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            _milestone("Alpha Release", "Mar 15", true),
            _milestone("Beta Testing", "Apr 1", false),
            _milestone("Security Audit", "Apr 20", false),
            _milestone("Production Launch", "May 1", false),

            const SizedBox(height: 25),

            // ================= TEAM =================
            const Text(
              "TEAM",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            Row(
              children:  [
                _teamMember("JD", "John", "Lead"),
                SizedBox(width: 10),
                _teamMember("AJ", "Alex", "Dev"),
                SizedBox(width: 10),
                _teamMember("SC", "Sara", "Dev"),
                SizedBox(width: 10),
                _teamMember("MT", "Mike", "QA"),
              ],
            ),

            const SizedBox(height: 25),

            // ================= TASKS =================
            const Text(
              "TASKS",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            _taskItem("Fix login API timeout", "JD", "High", true),
            _taskItem("Add OAuth2 Google provider", "AJ", "Medium", true),
            _taskItem("Session expiry edge case", "SC", "High", false),
            _taskItem("Write integration tests", "MT", "Medium", false),
            _taskItem("Rate limiting middleware", "AJ", "Low", false),
            _taskItem("Implement refresh tokens", "JD", "High", true),
          ],
        ),
      ),
    );
  }

  // ================= STAT CARD =================
  static Widget _statCard(IconData icon, String value, String label, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Icon(icon, color: color),
            const SizedBox(height: 6),
            Text(value,
                style: TextStyle(
                    fontWeight: FontWeight.bold, color: color)),
            Text(label, style: const TextStyle(fontSize: 12)),
          ],
        ),
      ),
    );
  }

  // ================= MILESTONE =================
  static Widget _milestone(String title, String date, bool active) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Column(
            children: [
              Container(
                width: 14,
                height: 14,
                decoration: BoxDecoration(
                  color: active ? Colors.green : Colors.grey.withOpacity(0.3),
                  shape: BoxShape.circle,
                ),
              ),
              Container(
                width: 2,
                height: 40,
                color: active ? Colors.green : Colors.grey.withOpacity(0.2),
              ),
            ],
          ),

          const SizedBox(width: 10),

          Expanded(
            child: Text(title),
          ),

          Text(date, style: const TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }

  // ================= TEAM MEMBER =================
  static Widget _teamMember(String initials, String name, String role) {
    return Column(
      children: [
        CircleAvatar(child: Text(initials)),
        const SizedBox(height: 4),
        Text(name),
        Text(role, style: const TextStyle(fontSize: 10, color: Colors.grey)),
      ],
    );
  }

  // ================= TASK ITEM =================
  static Widget _taskItem(
      String title, String user, String priority, bool done) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey.withOpacity(0.08),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(
            done ? Icons.check_circle : Icons.radio_button_unchecked,
            color: done ? Colors.green : Colors.grey,
          ),
          const SizedBox(width: 10),

          Expanded(child: Text(title)),

          Text(user,
              style: const TextStyle(
                  fontWeight: FontWeight.bold, fontSize: 12)),

          const SizedBox(width: 10),

          Text(priority,
              style: TextStyle(
                  color: priority == "High"
                      ? Colors.red
                      : priority == "Medium"
                      ? Colors.orange
                      : Colors.green)),
        ],
      ),
    );
  }
}