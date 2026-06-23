import 'package:flutter/material.dart';

import 'package:taskio/features/shared/widgets/app_bar_widget.dart';
import 'package:taskio/features/notifications/widgets/notifications_dropdown.dart';
import 'package:taskio/features/dashboard/widgets/dashboard_stat_box.dart';
import 'package:taskio/features/team/widgets/team_tile.dart';
import 'package:taskio/features/team/screens/team_reports_screen.dart';

class DashboardScreen extends StatefulWidget {
  final VoidCallback? onToggle;
  const DashboardScreen({super.key, this.onToggle});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  bool showAlerts = false;

  final List<NotificationModel> notifications = [
    NotificationModel(
      title: "David Park idle",
      body: "for 35 minutes",
      isNew: true,
    ),
    NotificationModel(
      title: "Emma Roberts",
      body: "didn't check in today",
      isNew: true,
    ),
  ];

  BoxDecoration buildCardDecoration(BuildContext context) {
    final isLight = Theme.of(context).brightness == Brightness.light;

    return BoxDecoration(
      color: Theme.of(context).cardColor,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(
        color: isLight ? Colors.grey.shade200 : Colors.transparent,
      ),
      boxShadow: [
        if (isLight)
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,

      appBar: AppBarWidget(
        notifications: notifications,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // =========================
            // TITLE CARD
            // =========================
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const TeamReportsScreen(),
                  ),
                );
              },
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                alignment: Alignment.center,
                decoration: buildCardDecoration(context),
                child: const Text(
                  "View Team Reports",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 16),

            // =========================
            // STATS
            // =========================
            Row(
              children:  [
                Expanded(
                  child: DashboardStatBox(
                    title: "Online Now",
                    value: "5",
                    icon: Icons.people,
                    color: Colors.green,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: DashboardStatBox(
                    title: "Checked In",
                    value: "6",
                    icon: Icons.check_circle,
                    color: Colors.lightGreen,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: DashboardStatBox(
                    title: "Avg Score",
                    value: "84%",
                    icon: Icons.trending_up,
                    color: Colors.blue,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // =========================
            // ALERTS
            // =========================
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: buildCardDecoration(context),
              child: Column(
                children: [
                  InkWell(
                    onTap: () {
                      setState(() {
                        showAlerts = !showAlerts;
                      });
                    },
                    child: Row(
                      children: [
                        const Icon(Icons.warning, color: Colors.orange),
                        const SizedBox(width: 8),
                        const Text(
                          "Alerts",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        const Spacer(),
                        Icon(
                          showAlerts
                              ? Icons.keyboard_arrow_up
                              : Icons.keyboard_arrow_down,
                        ),
                      ],
                    ),
                  ),

                  if (showAlerts) ...[
                    const SizedBox(height: 10),
                    const Divider(),
                    const ListTile(
                      title: Text("David Park idle for 35 minutes"),
                    ),
                    const ListTile(
                      title: Text("Emma Roberts hasn't checked in today"),
                    ),
                  ]
                ],
              ),
            ),

            const SizedBox(height: 20),

            // =========================
            // TEAM LIST
            // =========================
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "LIVE TEAM STATUS",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),

            const SizedBox(height: 10),

            Expanded(
              child: ListView(
                children: const [
                  TeamTile(
                    initials: "SC",
                    name: "Sarah Chen",
                    role: "Engineering · VS Code",
                    status: "Active",
                    score: "94%",
                  ),
                  TeamTile(
                    initials: "JW",
                    name: "James Wilson",
                    role: "Design · Figma",
                    status: "Active",
                    score: "88%",
                  ),
                  TeamTile(
                    initials: "AT",
                    name: "Alex Thompson",
                    role: "Product · Notion",
                    status: "Active",
                    score: "91%",
                  ),
                  TeamTile(
                    initials: "CL",
                    name: "Chris Lee",
                    role: "Engineering · Terminal",
                    status: "Active",
                    score: "96%",
                  ),
                  TeamTile(
                    initials: "MG",
                    name: "Maria Garcia",
                    role: "Engineering · —",
                    status: "On Break",
                    score: "82%",
                  ),
                  TeamTile(
                    initials: "DP",
                    name: "David Park",
                    role: "Engineering · Chrome",
                    status: "Idle",
                    score: "65%",
                  ),
                  TeamTile(
                    initials: "ER",
                    name: "Emma Roberts",
                    role: "Marketing",
                    status: "Offline",
                    score: "",
                  ),
                  TeamTile(
                    initials: "OB",
                    name: "Olivia Brown",
                    role: "Design",
                    status: "Offline",
                    score: "",
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}