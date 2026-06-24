import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:taskio/features/manager/providers/manager_provider.dart';

class TeamReportsScreen extends ConsumerWidget {
  const TeamReportsScreen({super.key});

  BoxDecoration cardDecoration(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return BoxDecoration(
      color: isDark ? const Color(0xFF1E293B) : Colors.white,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(
        color: isDark ? const Color(0xFF334155) : const Color(0xFFE2E8F0),
        width: 1,
      ),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(isDark ? 0.2 : 0.04),
          blurRadius: 10,
          offset: const Offset(0, 4),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dashboardAsync = ref.watch(managerDashboardNotifierProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF0F172A) : const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: const Text("Team Reports"),
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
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

          // Split leaderboard into Podium and Rest
          final podiumMembers = leaderboard.take(3).toList();
          final remainingMembers = leaderboard.skip(3).toList();

          return RefreshIndicator(
            onRefresh: () => ref.read(managerDashboardNotifierProvider.notifier).refresh(),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              physics: const AlwaysScrollableScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // =========================
                  // TOP STATS GRID
                  // =========================
                  Row(
                    children: [
                      _ReportStat(
                        title: "Team Performance",
                        value: teamPerformance,
                        icon: Icons.trending_up_rounded,
                        color: const Color(0xFF10B981),
                        decoration: cardDecoration(context),
                      ),
                      _ReportStat(
                        title: "Active Users",
                        value: activeEmployees,
                        icon: Icons.people_alt_rounded,
                        color: const Color(0xFF3B82F6),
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
                        icon: Icons.check_circle_outline_rounded,
                        color: const Color(0xFFF59E0B),
                        decoration: cardDecoration(context),
                      ),
                      _ReportStat(
                        title: "Active Alerts",
                        value: alerts,
                        icon: Icons.warning_amber_rounded,
                        color: const Color(0xFFEF4444),
                        decoration: cardDecoration(context),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  
                  // =========================
                  // PRODUCTIVITY LEADERBOARD
                  // =========================
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: cardDecoration(context),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: const Color(0xFFF59E0B).withOpacity(0.1),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(Icons.emoji_events_rounded, color: Color(0xFFF59E0B), size: 20),
                            ),
                            const SizedBox(width: 12),
                            Text(
                              "PRODUCTIVITY LEADERBOARD",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 13,
                                letterSpacing: 0.8,
                                color: isDark ? Colors.white : const Color(0xFF1E293B),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 24),
                        if (leaderboard.isEmpty)
                          const Padding(
                            padding: EdgeInsets.symmetric(vertical: 20.0),
                            child: Center(child: Text("No productivity data available")),
                          )
                        else ...[
                          // Render Visual Podium
                          _PodiumView(podiumMembers: podiumMembers, isDark: isDark),
                          const SizedBox(height: 24),
                          const Divider(height: 1),
                          const SizedBox(height: 16),
                          // List of remaining members
                          if (remainingMembers.isEmpty)
                            const Center(
                              child: Text(
                                "No other members to list",
                                style: TextStyle(fontSize: 12, color: Colors.grey),
                              ),
                            )
                          else
                            ...remainingMembers.asMap().entries.map((entry) {
                              final idx = entry.key;
                              final member = entry.value;
                              final firstName = member["firstName"] ?? "";
                              final lastName = member["lastName"] ?? "";
                              final name = "$firstName $lastName".trim();
                              final score = "${member["productivityScore"] ?? 0}%";
                              final status = member["status"] ?? "Offline";

                              return _LeaderTile(
                                name: name.isNotEmpty ? name : (member["email"] ?? "Employee"),
                                score: score,
                                status: status,
                                rank: idx + 4, // since podium took top 3
                              );
                            }),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  
                  // =========================
                  // BY DEPARTMENT
                  // =========================
                  Padding(
                    padding: const EdgeInsets.only(left: 4),
                    child: Text(
                      "BY DEPARTMENT",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                        letterSpacing: 0.8,
                        color: isDark ? Colors.white : const Color(0xFF1E293B),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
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
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Expanded(
      child: Container(
        margin: const EdgeInsets.all(6),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
        decoration: decoration,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, size: 16, color: color),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    title,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: isDark ? Colors.white60 : Colors.grey[600],
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              value,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: isDark ? Colors.white : const Color(0xFF1E293B),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PodiumView extends StatelessWidget {
  final List<dynamic> podiumMembers;
  final bool isDark;

  const _PodiumView({required this.podiumMembers, required this.isDark});

  Widget _buildPodiumAvatar(String name, String score, String rankText, Color themeColor, double height) {
    final initials = name.isEmpty
        ? "?"
        : name.split(RegExp(r"\s+")).map((e) => e.isNotEmpty ? e[0] : "").take(2).join().toUpperCase();

    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Stack(
          alignment: Alignment.bottomCenter,
          children: [
            CircleAvatar(
              radius: height * 0.35,
              backgroundColor: themeColor.withOpacity(0.2),
              child: CircleAvatar(
                radius: height * 0.35 - 3,
                backgroundColor: isDark ? const Color(0xFF0F172A) : const Color(0xFFF1F5F9),
                child: Text(
                  initials,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white70 : const Color(0xFF475569),
                  ),
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: themeColor,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                rankText,
                style: const TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: Colors.white),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          name.split(" ").first,
          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 2),
        Text(
          score,
          style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: themeColor),
        ),
        const SizedBox(height: 8),
        Container(
          width: 70,
          height: height,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [themeColor.withOpacity(0.8), themeColor.withOpacity(0.3)],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(12),
              topRight: Radius.circular(12),
            ),
          ),
          child: Center(
            child: Text(
              rankText[0],
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    if (podiumMembers.isEmpty) return const SizedBox();

    final first = podiumMembers[0];
    final firstName = "${first["firstName"] ?? ""} ${first["lastName"] ?? ""}".trim();
    final firstScore = "${first["productivityScore"] ?? 0}%";

    final second = podiumMembers.length > 1 ? podiumMembers[1] : null;
    final secondName = second != null ? "${second["firstName"] ?? ""} ${second["lastName"] ?? ""}".trim() : "";
    final secondScore = second != null ? "${second["productivityScore"] ?? 0}%" : "";

    final third = podiumMembers.length > 2 ? podiumMembers[2] : null;
    final thirdName = third != null ? "${third["firstName"] ?? ""} ${third["lastName"] ?? ""}".trim() : "";
    final thirdScore = third != null ? "${third["productivityScore"] ?? 0}%" : "";

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        if (second != null)
          _buildPodiumAvatar(secondName, secondScore, "2nd", const Color(0xFF94A3B8), 65),
        _buildPodiumAvatar(firstName, firstScore, "1st", const Color(0xFFF59E0B), 90),
        if (third != null)
          _buildPodiumAvatar(thirdName, thirdScore, "3rd", const Color(0xFFB45309), 50),
      ],
    );
  }
}

class _LeaderTile extends StatelessWidget {
  final String name;
  final String score;
  final String status;
  final int rank;

  const _LeaderTile({
    required this.name,
    required this.score,
    required this.status,
    required this.rank,
  });

  Color getColor() {
    final numVal = int.tryParse(score.replaceAll("%", "")) ?? 0;
    if (numVal >= 90) return Colors.green;
    if (numVal >= 70) return Colors.blue;
    return Colors.orange;
  }

  double getWidth() {
    final numVal = int.tryParse(score.replaceAll("%", "")) ?? 0;
    return numVal / 100.0;
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final progressColor = getColor();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 6.0),
          child: Row(
            children: [
              Container(
                width: 24,
                height: 24,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: isDark ? const Color(0xFF0F172A) : const Color(0xFFF1F5F9),
                  shape: BoxShape.circle,
                ),
                child: Text(
                  "$rank",
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white60 : const Color(0xFF475569),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  name,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                    color: isDark ? Colors.white : const Color(0xFF1E293B),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    score,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                      color: progressColor,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    status,
                    style: TextStyle(
                      fontSize: 11,
                      color: isDark ? Colors.white38 : Colors.grey[550],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: getWidth(),
            color: progressColor,
            minHeight: 5,
            backgroundColor: isDark ? const Color(0xFF0F172A) : const Color(0xFFF1F5F9),
          ),
        ),
        const SizedBox(height: 14),
      ],
    );
  }
}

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
        margin: const EdgeInsets.all(6),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF1E293B) : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isDark ? const Color(0xFF334155) : const Color(0xFFE2E8F0),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(isDark ? 0.2 : 0.04),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              name, 
              style: TextStyle(
                fontWeight: FontWeight.bold, 
                fontSize: 14,
                color: isDark ? Colors.white : const Color(0xFF1E293B),
              ), 
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Icon(Icons.group, size: 14, color: isDark ? Colors.white38 : Colors.grey[400]),
                const SizedBox(width: 4),
                Text(
                  people,
                  style: TextStyle(
                    fontSize: 12,
                    color: isDark ? Colors.white70 : const Color(0xFF475569),
                  ),
                ),
                const SizedBox(width: 12),
                Icon(Icons.show_chart, size: 14, color: isDark ? Colors.white38 : Colors.grey[400]),
                const SizedBox(width: 4),
                Text(
                  score,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF6366F1),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              tasks, 
              style: TextStyle(
                fontSize: 11, 
                color: isDark ? Colors.white38 : Colors.grey[500],
              ),
            ),
          ],
        ),
      ),
    );
  }
}