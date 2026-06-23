import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:taskio/features/manager/providers/manager_provider.dart';
import 'package:taskio/features/shared/widgets/app_bar_widget.dart';
import 'package:taskio/features/team/widgets/team_card.dart';

class TeamScreen extends ConsumerStatefulWidget {
  const TeamScreen({super.key});

  @override
  ConsumerState<TeamScreen> createState() => _TeamScreenState();
}

class _TeamScreenState extends ConsumerState<TeamScreen> {
  String selectedFilter = "All";
  final TextEditingController searchController = TextEditingController();

  Color getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case "active":
        return Colors.green;
      case "on break":
        return Colors.blue;
      case "idle":
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final dashboardAsync = ref.watch(managerDashboardNotifierProvider);

    return Scaffold(
      appBar: AppBarWidget(
        notifications: const [],
      ),
      body: dashboardAsync.when(
        data: (data) {
          if (data == null) {
            return const Center(child: Text("No team data available"));
          }

          final stats = data["data"] ?? {};
          final List<dynamic> teamMembers = stats["teamMembers"] ?? [];

          // Map list of dynamic members to structured list
          final allUsers = teamMembers.map((member) {
            final firstName = member["firstName"] ?? "";
            final lastName = member["lastName"] ?? "";
            final fullName = "$firstName $lastName".trim();
            final name = fullName.isNotEmpty ? fullName : (member["email"] ?? "Employee");
            
            // Get Initials
            String initials = "EM";
            if (firstName.isNotEmpty) {
              initials = firstName[0].toUpperCase();
              if (lastName.isNotEmpty) {
                initials += lastName[0].toUpperCase();
              }
            } else if (name.length >= 2) {
              initials = name.substring(0, 2).toUpperCase();
            }

            final role = member["jobTitle"] ?? member["role"] ?? "Employee";
            final status = member["status"] ?? "Offline";
            final app = member["currentApp"] ?? member["activeWindow"] ?? "None";
            final time = member["lastActiveAt"] != null ? "Active" : "";
            final progress = (member["productivityScore"] != null) 
                ? (member["productivityScore"] as num).toDouble() / 100.0 
                : 0.0;

            return {
              "initials": initials,
              "name": name,
              "role": role,
              "progress": progress,
              "status": status,
              "app": app,
              "time": time,
            };
          }).toList();

          // Filters count
          final activeCount = allUsers.where((e) => e["status"].toString().toLowerCase() == "active").length;
          final breakCount = allUsers.where((e) => e["status"].toString().toLowerCase() == "on break").length;
          final idleCount = allUsers.where((e) => e["status"].toString().toLowerCase() == "idle").length;
          final offlineCount = allUsers.where((e) => e["status"].toString().toLowerCase() == "offline").length;

          final Map<String, int> statusCount = {
            "All": allUsers.length,
            "Active": activeCount,
            "On Break": breakCount,
            "Idle": idleCount,
            "Offline": offlineCount,
          };

          // Filter list
          List<Map<String, dynamic>> filteredList = allUsers;
          if (selectedFilter != "All") {
            filteredList = allUsers
                .where((u) => u["status"].toString().toLowerCase() == selectedFilter.toLowerCase())
                .toList();
          }

          if (searchController.text.isNotEmpty) {
            filteredList = filteredList
                .where((u) => u["name"].toString().toLowerCase().contains(searchController.text.toLowerCase()))
                .toList();
          }

          return RefreshIndicator(
            onRefresh: () => ref.read(managerDashboardNotifierProvider.notifier).refresh(),
            child: Column(
              children: [
                const SizedBox(height: 10),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 12),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Team Directory",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                // SEARCH
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: TextField(
                    controller: searchController,
                    onChanged: (_) => setState(() {}),
                    decoration: InputDecoration(
                      hintText: "Search team member...",
                      prefixIcon: const Icon(Icons.search),
                      filled: true,
                      fillColor: isDark ? const Color(0xFF1E1E1E) : Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                // FILTERS
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _buildFilter("All", statusCount, isDark),
                      _buildFilter("Active", statusCount, isDark),
                      _buildFilter("On Break", statusCount, isDark),
                      _buildFilter("Idle", statusCount, isDark),
                      _buildFilter("Offline", statusCount, isDark),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                Expanded(
                  child: filteredList.isEmpty
                      ? const Center(child: Text("No team members found"))
                      : ListView.builder(
                          padding: const EdgeInsets.all(12),
                          itemCount: filteredList.length,
                          itemBuilder: (context, idx) {
                            final u = filteredList[idx];
                            return TeamCard(
                              initials: u["initials"],
                              name: u["name"],
                              role: u["role"],
                              progress: u["progress"],
                              status: u["status"],
                              app: u["app"],
                              time: u["time"],
                              isDark: isDark,
                            );
                          },
                        ),
                ),
              ],
            ),
          );
        },
        error: (err, stack) => Center(child: Text("Error fetching team data: $err")),
        loading: () => const Center(child: CircularProgressIndicator()),
      ),
    );
  }

  Widget _buildFilter(String title, Map<String, int> statusCount, bool isDark) {
    final isSelected = selectedFilter == title;
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedFilter = title;
        });
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 6),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected 
              ? const Color(0xFF4F46E5).withOpacity(0.1)
              : (isDark ? const Color(0xFF1E1E1E) : Colors.white),
          border: Border.all(
            color: isSelected ? const Color(0xFF4F46E5) : Colors.grey.shade300,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Icon(
              Icons.circle,
              size: 10,
              color: title == "All" ? Colors.blue : getStatusColor(title),
            ),
            const SizedBox(width: 6),
            Text(title),
            const SizedBox(width: 6),
            Text("(${statusCount[title] ?? 0})"),
          ],
        ),
      ),
    );
  }
}