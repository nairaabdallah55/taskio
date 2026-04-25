import 'package:flutter/material.dart';

class TeamProfileScreen extends StatelessWidget {
  final String initials;
  final String name;
  final String role;
  final String status;
  final String app;
  final String time;
  final double progress;

  const TeamProfileScreen({
    super.key,
    required this.initials,
    required this.name,
    required this.role,
    required this.status,
    required this.app,
    required this.time,
    required this.progress,
  });

  // ================= CARD STYLE FIX =================
  BoxDecoration cardDecoration(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return BoxDecoration(
      color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(
        color: isDark
            ? Colors.white.withOpacity(0.05)
            : Colors.grey.shade300,
      ),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(isDark ? 0.2 : 0.06),
          blurRadius: 10,
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(title: Text(name)),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            // ================= HEADER =================
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: cardDecoration(context),
              child: Column(
                children: [
                  CircleAvatar(radius: 40, child: Text(initials)),
                  const SizedBox(height: 10),

                  Text(
                    name,
                    style: const TextStyle(
                        fontSize: 20, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 4),

                  Text(role,
                      style: const TextStyle(color: Colors.grey)),

                  const SizedBox(height: 12),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Icon(Icons.email,
                          size: 16, color: Colors.grey),
                      SizedBox(width: 4),
                      Text("john@taskio.com"),
                      SizedBox(width: 12),
                      Icon(Icons.apartment,
                          size: 16, color: Colors.grey),
                      SizedBox(width: 4),
                      Text("Engineering"),
                    ],
                  ),

                  const SizedBox(height: 10),

                  const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.calendar_month,
                          size: 16, color: Colors.grey),
                      SizedBox(width: 6),
                      Text("Joined Jan 2024"),
                    ],
                  ),

                  const SizedBox(height: 10),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Icon(Icons.circle,
                          size: 10, color: Colors.green),
                      SizedBox(width: 6),
                      Text("Active"),
                      SizedBox(width: 10),
                      Icon(Icons.computer, size: 16),
                      SizedBox(width: 4),
                      Text("VS Code"),
                      SizedBox(width: 10),
                      Icon(Icons.access_time, size: 16),
                      SizedBox(width: 4),
                      Text("Since 9:00 AM"),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // ================= STATS =================
            Row(
              children: [
                _statBox(context, "7.8h", "Avg Hours", Icons.access_time, Colors.blue),
                _statBox(context, "34", "Tasks", Icons.check_circle, Colors.green),
                _statBox(context, "89%", "Score", Icons.trending_up,
                    const Color(0xFF7CFF9B)),
              ],
            ),

            const SizedBox(height: 20),

            // ================= WEEK =================
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: cardDecoration(context),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("This Week",
                      style:
                      TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 15),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: const [
                        _weekItem("8.1h", "Mon"),
                        _weekItem("7.5h", "Tue"),
                        _weekItem("8.3h", "Wed"),
                        _weekItem("7.2h", "Thu"),
                        _weekItem("7.8h", "Fri"),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // ================= TASKS =================
            const Align(
              alignment: Alignment.centerLeft,
              child: Text("ACTIVE TASKS",
                  style: TextStyle(fontWeight: FontWeight.bold)),
            ),

            const SizedBox(height: 10),

            _taskBox(context, true, "Fix login API timeout", "Auth Service"),
            _taskBox(context, false, "Review PR #142", "Core API"),
            _taskBox(context, false, "Add search filters", "Analytics"),

            const SizedBox(height: 20),

            // ================= ACTIVITY =================
            const Align(
              alignment: Alignment.centerLeft,
              child: Text("RECENT ACTIVITY",
                  style: TextStyle(fontWeight: FontWeight.bold)),
            ),

            const SizedBox(height: 10),

            _activityBox(context, Icons.access_time,
                "Checked in at 9:00 AM", "3h ago"),
            _activityBox(context, Icons.check_circle,
                'Completed Update header component', "2h ago"),
            _activityBox(context, Icons.chat_bubble_outline,
                "Commented on PR #142", "1h ago"),
            _activityBox(context, Icons.check_circle_outline,
                'Started Fix login API timeout', "45m ago"),
          ],
        ),
      ),
    );
  }

  // ================= STAT BOX =================
  Widget _statBox(BuildContext context, String value, String label,
      IconData icon, Color color) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.all(6),
        padding: const EdgeInsets.all(16),
        decoration: cardDecoration(context),
        child: Column(
          children: [
            Icon(icon, color: color),
            const SizedBox(height: 10),
            Text(value,
                style: const TextStyle(
                    fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            Text(label),
          ],
        ),
      ),
    );
  }

  // ================= TASK BOX =================
  Widget _taskBox(
      BuildContext context, bool done, String title, String sub) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: cardDecoration(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                done
                    ? Icons.check_circle
                    : Icons.radio_button_unchecked,
                color: done ? Colors.green : Colors.grey,
              ),
              const SizedBox(width: 10),
              Text(title),
            ],
          ),
          const SizedBox(height: 6),
          Text(sub),
        ],
      ),
    );
  }

  // ================= ACTIVITY BOX =================
  Widget _activityBox(BuildContext context, IconData icon,
      String text, String time) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: cardDecoration(context),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(icon, color: Colors.grey),
              const SizedBox(width: 10),
              Text(text),
            ],
          ),
          Text(time),
        ],
      ),
    );
  }
}

// ================= WEEK ITEM =================
class _weekItem extends StatelessWidget {
  final String value;
  final String day;

  const _weekItem(this.value, this.day);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 60,
      margin: const EdgeInsets.only(right: 10),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        children: [
          Text(value,
              style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 5),
          Text(day),
        ],
      ),
    );
  }
}