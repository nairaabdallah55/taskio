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
        return Colors.orange;
      case "idle":
        return Colors.red;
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
      backgroundColor: isDark ? const Color(0xFF0F172A) : const Color(0xFFF8FAFC),
      appBar: const AppBarWidget(),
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
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 16),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Text(
                    "Team Directory",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: isDark ? Colors.white : const Color(0xFF1E293B),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                // SEARCH BAR
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Container(
                    decoration: BoxDecoration(
                      color: isDark ? const Color(0xFF1E293B) : Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(isDark ? 0.2 : 0.04),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: TextField(
                      controller: searchController,
                      onChanged: (_) => setState(() {}),
                      style: TextStyle(color: isDark ? Colors.white : const Color(0xFF1E293B)),
                      decoration: InputDecoration(
                        hintText: "Search team member...",
                        hintStyle: TextStyle(color: isDark ? Colors.white38 : Colors.grey[400], fontSize: 14),
                        prefixIcon: Icon(Icons.search, color: isDark ? Colors.white60 : Colors.grey[500]),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide(
                            color: isDark ? const Color(0xFF334155) : const Color(0xFFE2E8F0),
                            width: 1,
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide(
                            color: isDark ? const Color(0xFF334155) : const Color(0xFFE2E8F0),
                            width: 1,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: const BorderSide(
                            color: Color(0xFF6366F1),
                            width: 1.5,
                          ),
                        ),
                        contentPadding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                // FILTERS HORIZONTAL SCROLL
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 10),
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
                const SizedBox(height: 14),
                Expanded(
                  child: filteredList.isEmpty
                      ? const Center(child: Text("No team members found"))
                      : ListView.builder(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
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
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected 
              ? const Color(0xFF6366F1).withOpacity(0.08)
              : (isDark ? const Color(0xFF1E293B) : Colors.white),
          border: Border.all(
            color: isSelected ? const Color(0xFF6366F1) : (isDark ? const Color(0xFF334155) : const Color(0xFFE2E8F0)),
            width: isSelected ? 1.5 : 1,
          ),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            Icon(
              Icons.circle,
              size: 8,
              color: title == "All" ? const Color(0xFF6366F1) : getStatusColor(title),
            ),
            const SizedBox(width: 8),
            Text(
              title,
              style: TextStyle(
                fontSize: 13,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                color: isSelected 
                    ? const Color(0xFF6366F1) 
                    : (isDark ? Colors.white70 : const Color(0xFF475569)),
              ),
            ),
            const SizedBox(width: 4),
            Text(
              "(${statusCount[title] ?? 0})",
              style: TextStyle(
                fontSize: 11,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                color: isSelected 
                    ? const Color(0xFF6366F1).withOpacity(0.8) 
                    : (isDark ? Colors.white38 : Colors.grey[500]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}