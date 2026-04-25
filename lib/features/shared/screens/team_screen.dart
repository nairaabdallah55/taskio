import 'package:flutter/material.dart';
import 'package:taskio/features/shared/widgets/app_bar_widget.dart';
import 'team_profile_screen.dart';

class TeamScreen extends StatefulWidget {
  const TeamScreen({super.key});

  @override
  State<TeamScreen> createState() => _TeamScreenState();
}

class _TeamScreenState extends State<TeamScreen> {
  String selectedFilter = "All";

  final TextEditingController searchController = TextEditingController();

  List<Map<String, dynamic>> allUsers = const [
    {
      "initials": "AJ",
      "name": "Alex Johnson",
      "role": "Frontend Developer · Engineering",
      "progress": 0.92,
      "status": "Active",
      "app": "VS Code",
      "time": "9:00 AM",
    },
    {
      "initials": "SC",
      "name": "Sara Chen",
      "role": "Backend Developer · Engineering",
      "progress": 0.88,
      "status": "Active",
      "app": "IntelliJ IDEA",
      "time": "8:45 AM",
    },
    {
      "initials": "JW",
      "name": "James Wilson",
      "role": "DevOps Engineer · Infrastructure",
      "progress": 0.95,
      "status": "Active",
      "app": "Terminal",
      "time": "8:30 AM",
    },
    {
      "initials": "RK",
      "name": "Ryan Kim",
      "role": "Full Stack Developer · Engineering",
      "progress": 0.85,
      "status": "Active",
      "app": "VS Code",
      "time": "9:05 AM",
    },
    {
      "initials": "MT",
      "name": "Mike Torres",
      "role": "UI Designer · Design",
      "progress": 0.75,
      "status": "On Break",
      "app": "Figma",
      "time": "9:15 AM",
    },
    {
      "initials": "ED",
      "name": "Emily Davis",
      "role": "QA Engineer · Engineering",
      "progress": 0.60,
      "status": "Idle",
      "app": "Chrome",
      "time": "9:30 AM",
    },
    {
      "initials": "NP",
      "name": "Nina Patel",
      "role": "Data Analyst · Analytics",
      "progress": 0.55,
      "status": "Idle",
      "app": "Jupyter",
      "time": "10:00 AM",
    },
    {
      "initials": "LP",
      "name": "Lisa Park",
      "role": "Product Manager · Product",
      "progress": 0.80,
      "status": "Offline",
      "app": "",
      "time": "",
    },
  ];

  Map<String, int> get statusCount {
    return {
      "All": allUsers.length,
      "Active": allUsers.where((e) => e["status"] == "Active").length,
      "On Break": allUsers.where((e) => e["status"] == "On Break").length,
      "Idle": allUsers.where((e) => e["status"] == "Idle").length,
      "Offline": allUsers.where((e) => e["status"] == "Offline").length,
    };
  }

  List<Map<String, dynamic>> get filteredUsers {
    List<Map<String, dynamic>> list =
    selectedFilter == "All"
        ? allUsers
        : allUsers.where((u) => u["status"] == selectedFilter).toList();

    if (searchController.text.isEmpty) return list;

    return list
        .where((u) =>
        u["name"]
            .toLowerCase()
            .contains(searchController.text.toLowerCase()))
        .toList();
  }

  Color getStatusColor(String status) {
    switch (status) {
      case "Active":
        return Colors.green;
      case "On Break":
        return Colors.blue;
      case "Idle":
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBarWidget(
        notifications: const [],
      ),

      body: Column(
        children: [
          const SizedBox(height: 10),

          // TITLE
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
                fillColor:
                isDark ? const Color(0xFF1E1E1E) : Colors.white,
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
                _buildFilter("All", isDark),
                _buildFilter("Active", isDark),
                _buildFilter("On Break", isDark),
                _buildFilter("Idle", isDark),
                _buildFilter("Offline", isDark),
              ],
            ),
          ),

          const SizedBox(height: 10),

          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(12),
              children: filteredUsers.map((u) {
                return _TeamCard(
                  initials: u["initials"],
                  name: u["name"],
                  role: u["role"],
                  progress: u["progress"],
                  status: u["status"],
                  app: u["app"],
                  time: u["time"],
                  isDark: isDark,
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilter(String title, bool isDark) {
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
          color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Icon(
              Icons.circle,
              size: 10,
              color: title == "All"
                  ? Colors.black
                  : getStatusColor(title),
            ),
            const SizedBox(width: 6),
            Text(title),
            const SizedBox(width: 6),
            Text("(${statusCount[title]})"),
          ],
        ),
      ),
    );
  }
}

//////////////////////////////////////////////////////
/// TEAM CARD + NAVIGATION
//////////////////////////////////////////////////////

class _TeamCard extends StatelessWidget {
  final String initials;
  final String name;
  final String role;
  final double progress;
  final String status;
  final String app;
  final String time;
  final bool isDark;

  const _TeamCard({
    required this.initials,
    required this.name,
    required this.role,
    required this.progress,
    required this.status,
    required this.app,
    required this.time,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => TeamProfileScreen(
              initials: initials,
              name: name,
              role: role,
              status: status,
              app: app,
              time: time,
              progress: progress,
            ),
          ),
        );
      },
      child: Card(
        color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
        elevation: 0.5,
        margin: const EdgeInsets.only(bottom: 10),
        child: ListTile(
          leading: CircleAvatar(
            backgroundColor:
            isDark ? Colors.grey.shade800 : Colors.grey.shade200,
            child: Text(initials),
          ),
          title: Text(name),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(role),
              const SizedBox(height: 6),
              Row(
                children: [
                  const Icon(Icons.computer, size: 14),
                  const SizedBox(width: 4),
                  Text(app),
                  const SizedBox(width: 10),
                  const Icon(Icons.access_time, size: 14),
                  const SizedBox(width: 4),
                  Text(time),
                ],
              ),
            ],
          ),
          trailing: Text(
            "${(progress * 100).toInt()}%",
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}