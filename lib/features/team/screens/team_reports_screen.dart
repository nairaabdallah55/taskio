import 'package:flutter/material.dart';

class TeamReportsScreen extends StatelessWidget {
  const TeamReportsScreen({super.key});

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

      boxShadow: isDark
          ? []
          : [
        BoxShadow(
          color: Colors.black.withOpacity(0.05),
          blurRadius: 10,
          offset: const Offset(0, 4),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Team Reports"),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // =========================
            // TOP STATS
            // =========================
            Row(
              children: [
                _ReportStat(
                  title: "Team Avg Score",
                  value: "86%",
                  icon: Icons.trending_up,
                  color: Colors.blue,
                  decoration: cardDecoration(context),
                ),
                _ReportStat(
                  title: "Avg Hours/Day",
                  value: "7.4h",
                  icon: Icons.access_time,
                  color: Colors.greenAccent,
                  decoration: cardDecoration(context),
                ),
              ],
            ),

            const SizedBox(height: 10),

            Row(
              children: [
                _ReportStat(
                  title: "Tasks Completed",
                  value: "47",
                  icon: Icons.check_circle,
                  color: Colors.green,
                  decoration: cardDecoration(context),
                ),
                _ReportStat(
                  title: "Active Alerts",
                  value: "2",
                  icon: Icons.warning,
                  color: Colors.orange,
                  decoration: cardDecoration(context),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // =========================
            // WEEKLY TREND
            // =========================
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: cardDecoration(context),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    "Weekly Trend",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 10),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _DayStat(day: "Mon", value: "82%"),
                      _DayStat(day: "Tue", value: "87%"),
                      _DayStat(day: "Wed", value: "79%"),
                      _DayStat(day: "Thu", value: "85%"),
                      _DayStat(day: "Fri", value: "84%"),
                    ],
                  )
                ],
              ),
            ),

            const SizedBox(height: 20),

            // =========================
            // LEADERBOARD
            // =========================
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: cardDecoration(context),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    "PRODUCTIVITY LEADERBOARD",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 10),

                  _LeaderTile("Chris Lee", "96%", "8.1h/day"),
                  _LeaderTile("Sarah Chen", "94%", "7.9h/day"),
                  _LeaderTile("Alex Thompson", "91%", "7.5h/day"),
                  _LeaderTile("James Wilson", "88%", "8h/day"),
                  _LeaderTile("Maria Garcia", "82%", "6.8h/day"),
                  _LeaderTile("David Park", "65%", "5.2h/day"),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // =========================
            // DEPARTMENTS TITLE
            // =========================
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "BY DEPARTMENT",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ),

            const SizedBox(height: 10),

            // =========================
            // DEPARTMENTS
            // =========================
            Row(
              children: const [
                _DepartmentCard(
                  name: "Engineering",
                  people: "5",
                  score: "87%",
                  tasks: "28 tasks this week",
                ),
                _DepartmentCard(
                  name: "Design",
                  people: "2",
                  score: "83%",
                  tasks: "12 tasks this week",
                ),
              ],
            ),

            const SizedBox(height: 10),

            Row(
              children: const [
                _DepartmentCard(
                  name: "Product",
                  people: "1",
                  score: "91%",
                  tasks: "8 tasks this week",
                ),
                _DepartmentCard(
                  name: "Marketing",
                  people: "1",
                  score: "72%",
                  tasks: "5 tasks this week",
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

//////////////////////////////////////////////////////
/// REPORT STAT
//////////////////////////////////////////////////////

class _ReportStat extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;
  final BoxDecoration decoration;

  const _ReportStat({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
    required this.decoration,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.all(4),
        padding: const EdgeInsets.all(12),
        decoration: decoration,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, size: 16, color: color),
                const SizedBox(width: 6),
                Text(title),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              value,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

//////////////////////////////////////////////////////
/// DAY STAT
//////////////////////////////////////////////////////

class _DayStat extends StatelessWidget {
  final String day;
  final String value;

  const _DayStat({required this.day, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value),
        const SizedBox(height: 4),
        Text(day),
      ],
    );
  }
}

//////////////////////////////////////////////////////
/// LEADER TILE
//////////////////////////////////////////////////////

class _LeaderTile extends StatelessWidget {
  final String name;
  final String score;
  final String hours;

  const _LeaderTile(this.name, this.score, this.hours);

  Color getColor() {
    final num = int.parse(score.replaceAll("%", ""));
    if (num >= 90) return Colors.green;
    if (num >= 80) return Colors.blue;
    return Colors.orange;
  }

  double getWidth() {
    final num = int.parse(score.replaceAll("%", ""));
    return num / 100;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(child: Text(name)),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(score),
                Text(hours),
              ],
            ),
          ],
        ),
        const SizedBox(height: 4),
        LinearProgressIndicator(
          value: getWidth(),
          color: getColor(),
          backgroundColor: Colors.grey.shade300,
        ),
        const SizedBox(height: 10),
      ],
    );
  }
}

//////////////////////////////////////////////////////
/// DEPARTMENT CARD
//////////////////////////////////////////////////////

class _DepartmentCard extends StatelessWidget {
  final String name;
  final String people;
  final String score;
  final String tasks;

  const _DepartmentCard({
    required this.name,
    required this.people,
    required this.score,
    required this.tasks,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Expanded(
      child: Container(
        margin: const EdgeInsets.all(4),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
          borderRadius: BorderRadius.circular(16),

          border: Border.all(
            color: isDark
                ? Colors.white.withOpacity(0.05)
                : Colors.grey.shade300,
          ),

          boxShadow: isDark
              ? []
              : [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),

            Row(
              children: [
                const Icon(Icons.group, size: 16),
                const SizedBox(width: 4),
                Text(people),

                const SizedBox(width: 10),

                const Icon(Icons.show_chart, size: 16),
                const SizedBox(width: 4),
                Text(score),
              ],
            ),

            const SizedBox(height: 6),
            Text(tasks),
          ],
        ),
      ),
    );
  }
}