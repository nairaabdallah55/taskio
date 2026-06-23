import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:taskio/features/manager/providers/manager_provider.dart';

class ManagerMainScreen extends ConsumerWidget {
  const ManagerMainScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dashboardAsync = ref.watch(managerDashboardNotifierProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Manager Dashboard"),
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
            return const Center(child: Text("No dashboard data available"));
          }

          final stats = data["data"] ?? {};
          final teamPerformance = stats["teamPerformance"]?.toString() ?? "0%";
          final activeEmployees = stats["activeEmployees"]?.toString() ?? "0";
          final tasksDone = stats["tasksDone"]?.toString() ?? "0";
          final alerts = stats["alerts"]?.toString() ?? "0";
          
          final List<dynamic> teamMembers = stats["teamMembers"] ?? [];

          return RefreshIndicator(
            onRefresh: () => ref.read(managerDashboardNotifierProvider.notifier).refresh(),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  // ================= TOP CARDS =================
                  Row(
                    children: [
                      _buildCard(
                        context,
                        title: "Team Performance",
                        value: teamPerformance,
                        icon: Icons.trending_up,
                        color: Colors.green,
                      ),
                      _buildCard(
                        context,
                        title: "Active Employees",
                        value: activeEmployees,
                        icon: Icons.people,
                        color: Colors.blue,
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      _buildCard(
                        context,
                        title: "Tasks Done",
                        value: tasksDone,
                        icon: Icons.check_circle,
                        color: Colors.orange,
                      ),
                      _buildCard(
                        context,
                        title: "Alerts",
                        value: alerts,
                        icon: Icons.warning,
                        color: Colors.red,
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  // ================= TEAM OVERVIEW =================
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Team Overview",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Expanded(
                    child: teamMembers.isEmpty
                        ? const Center(child: Text("No team members found"))
                        : ListView.builder(
                            itemCount: teamMembers.length,
                            itemBuilder: (context, index) {
                              final member = teamMembers[index];
                              final firstName = member["firstName"] ?? "";
                              final lastName = member["lastName"] ?? "";
                              final name = "$firstName $lastName".trim();
                              final status = member["status"] ?? "Unknown";
                              
                              Color statusColor = Colors.grey;
                              if (status.toLowerCase() == "active") {
                                statusColor = Colors.green;
                              } else if (status.toLowerCase() == "on break") {
                                statusColor = Colors.orange;
                              } else if (status.toLowerCase() == "idle") {
                                statusColor = Colors.red;
                              }

                              return _teamTile(
                                name.isNotEmpty ? name : (member["email"] ?? "Employee"),
                                status,
                                statusColor,
                              );
                            },
                          ),
                  ),
                ],
              ),
            ),
          );
        },
        error: (err, stack) => Center(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Error: $err", textAlign: TextAlign.center),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () => ref.read(managerDashboardNotifierProvider.notifier).refresh(),
                  child: const Text("Retry"),
                )
              ],
            ),
          ),
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
      ),
    );
  }

  // ================= CARD =================
  Widget _buildCard(
    BuildContext context, {
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.all(6),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Column(
          children: [
            Icon(icon, color: color),
            const SizedBox(height: 10),
            Text(
              value,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(title),
          ],
        ),
      ),
    );
  }
}

// ================= TEAM TILE =================
class _teamTile extends StatelessWidget {
  final String name;
  final String status;
  final Color color;

  const _teamTile(this.name, this.status, this.color);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(name),
          Row(
            children: [
              Icon(Icons.circle, size: 10, color: color),
              const SizedBox(width: 6),
              Text(status),
            ],
          ),
        ],
      ),
    );
  }
}