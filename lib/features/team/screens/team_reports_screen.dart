import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:taskio/features/manager/providers/manager_provider.dart';

class TeamReportsScreen extends ConsumerWidget {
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
  Widget build(BuildContext context, WidgetRef ref) {
    final dashboardAsync = ref.watch(managerDashboardNotifierProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Team Reports"),
        actions: [
          IconButton(
            onPressed: () => ref.read(managerDashboardNotifierProvider.notifier).refresh(),
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: dashboardAsync.when(
        data: (data) {
          if (data == null) {
            return const Center(child: Text("No report data available"));
          }

          final stats = data["data"] ?? {};
          final teamPerformance = stats["teamPerformance"]?.toString() ?? "0%";
          final activeEmployees = stats["activeEmployees"]?.toString() ?? "0";
          final tasksDone = stats["tasksDone"]?.toString() ?? "0";
          final alerts = stats["alerts"]?.toString() ?? "0";

          final List<dynamic> teamMembers = stats["teamMembers"] ?? [];

          // Sort members by productivityScore descending for leaderboard
          final leaderboard = List<dynamic>.from(teamMembers);
          leaderboard.sort((a, b) {
            final scoreA = a["productivityScore"] ?? 0;
            final scoreB = b["productivityScore"] ?? 0;
            return scoreB.compareTo(scoreA);
          });

          // Calculate department metrics dynamically
          final Map<String, List<dynamic>> departmentsMap = {};
          for (var member in teamMembers) {
            final dept = member["department"] ?? "General";
            departmentsMap.putIfAbsent(dept, () => []).add(member);
          }

          return RefreshIndicator(
            onRefresh: () => ref.read(managerDashboardNotifierProvider.notifier).refresh(),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              physics: const AlwaysScrollableScrollPhysics(),
              child: Column(
                children: [
                  // =========================
                  // TOP STATS
                  // =========================
                  Row(
                    children: [
                      _ReportStat(
                        title: "Team Performance",
                        value: teamPerformance,
                        icon: Icons.trending_up,
                        color: Colors.blue,
                        decoration: cardDecoration(context),
                      ),
                      _ReportStat(
                        title: "Active Users",
                        value: activeEmployees,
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
                        value: tasksDone,
                        icon: Icons.check_circle,
                        color: Colors.green,
                        decoration: cardDecoration(context),
                      ),
                      _ReportStat(
                        title: "Active Alerts",
                        value: alerts,
                        icon: Icons.warning,
                        color: Colors.orange,
                        decoration: cardDecoration(context),
                      ),
                    ],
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
                      children: [
                        const Text(
                          "PRODUCTIVITY LEADERBOARD",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 10),
                        if (leaderboard.isEmpty)
                          const Padding(
                            padding: EdgeInsets.symmetric(vertical: 20.0),
                            child: Center(child: Text("No data available")),
                          )
                        else
                          ...leaderboard.take(6).map((member) {
                            final firstName = member["firstName"] ?? "";
                            final lastName = member["lastName"] ?? "";
                            final fullName = "$firstName $lastName".trim();
                            final name = fullName.isNotEmpty ? fullName : (member["email"] ?? "Employee");
                            final score = "${member["productivityScore"] ?? 0}%";
                            final status = member["status"] ?? "Offline";
                            
                            return _LeaderTile(name, score, status);
                          }),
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
                  // DEPARTMENTS LIST
                  // =========================
                  if (departmentsMap.isEmpty)
                    const Center(child: Text("No department data"))
                  else
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: (departmentsMap.length / 2).ceil(),
                      itemBuilder: (context, index) {
                        final keys = departmentsMap.keys.toList();
                        final leftIndex = index * 2;
                        final rightIndex = leftIndex + 1;

                        final leftKey = keys[leftIndex];
                        final leftMembers = departmentsMap[leftKey]!;
                        final leftAvgScore = leftMembers.map((e) => (e["productivityScore"] as num?) ?? 0).reduce((a, b) => a + b) / leftMembers.length;

                        final rightKey = rightIndex < keys.length ? keys[rightIndex] : null;
                        final rightMembers = rightKey != null ? departmentsMap[rightKey]! : null;
                        final rightAvgScore = rightMembers != null
                            ? rightMembers.map((e) => (e["productivityScore"] as num?) ?? 0).reduce((a, b) => a + b) / rightMembers.length
                            : 0.0;

                        return Row(
                          children: [
                            _DepartmentCard(
                              name: leftKey,
                              people: leftMembers.length.toString(),
                              score: "${leftAvgScore.toInt()}%",
                              tasks: "Active department",
                            ),
                            if (rightKey != null)
                              _DepartmentCard(
                                name: rightKey,
                                people: rightMembers!.length.toString(),
                                score: "${rightAvgScore.toInt()}%",
                                tasks: "Active department",
                              )
                            else
                              const Expanded(child: SizedBox()),
                          ],
                        );
                      },
                    ),
                ],
              ),
            ),
          );
        },
        error: (err, stack) => Center(child: Text("Error fetching report data: $err")),
        loading: () => const Center(child: CircularProgressIndicator()),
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
                Expanded(child: Text(title, overflow: TextOverflow.ellipsis)),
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
/// LEADER TILE
//////////////////////////////////////////////////////

class _LeaderTile extends StatelessWidget {
  final String name;
  final String score;
  final String status;

  const _LeaderTile(this.name, this.score, this.status);

  Color getColor() {
    final num = int.tryParse(score.replaceAll("%", "")) ?? 0;
    if (num >= 90) return Colors.green;
    if (num >= 70) return Colors.blue;
    return Colors.orange;
  }

  double getWidth() {
    final num = int.tryParse(score.replaceAll("%", "")) ?? 0;
    return num / 100.0;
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
                Text(score, style: const TextStyle(fontWeight: FontWeight.bold)),
                Text(status, style: const TextStyle(fontSize: 12, color: Colors.grey)),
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
            Text(name, style: const TextStyle(fontWeight: FontWeight.bold), overflow: TextOverflow.ellipsis),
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
            Text(tasks, style: const TextStyle(fontSize: 12, color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}