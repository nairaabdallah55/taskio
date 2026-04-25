import 'dart:async';
import 'package:flutter/material.dart';

import '../../../core/mock/mock_session_service.dart';
import 'package:taskio/features/shared/widgets/work_session_card.dart';
import 'package:taskio/features/shared/widgets/stat_card.dart';
import 'package:taskio/features/shared/widgets/offline_banner.dart';
import 'package:taskio/features/shared/widgets/task_card.dart';
import 'package:taskio/features/shared/widgets/activity_title.dart';

import 'package:taskio/features/shared/widgets/app_bar_widget.dart';
import 'package:taskio/features/shared/widgets/notifications_dropdown.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Timer? timer;

  bool isOffline = false;

  final List<NotificationModel> notifications = [
    NotificationModel(
      title: "@Ahmed mentioned you",
      body: "Check this issue",
      isNew: true,
    ),
    NotificationModel(
      title: "New Task Assigned",
      body: "Fix login bug",
      isNew: true,
    ),
    NotificationModel(
      title: "Sprint Started",
      body: "Sprint 12 is live",
    ),
    NotificationModel(
      title: "Task Updated",
      body: "UI updated",
    ),
  ];

  @override
  void initState() {
    super.initState();

    MockSessionService.addListener(() {
      setState(() {});
    });

    timer = Timer.periodic(const Duration(seconds: 1), (_) {
      MockSessionService.tick();
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isCheckedIn = MockSessionService.isCheckedIn;
    final onBreak = MockSessionService.onBreak;
    final duration = MockSessionService.totalTime;

    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,

      // ✅ AppBar بدون داشبورد نهائيًا
      appBar: AppBarWidget(
        notifications: notifications,
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              OfflineBanner(isOffline: isOffline),

              const SizedBox(height: 16),

              WorkSessionCard(
                isCheckedIn: isCheckedIn,
                onBreak: onBreak,
                time: MockSessionService.formatDuration(duration),
              ),

              const SizedBox(height: 20),

              if (!isCheckedIn)
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => MockSessionService.checkIn(),
                    child: const Text("Check In"),
                  ),
                )
              else
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          onBreak
                              ? MockSessionService.endBreak()
                              : MockSessionService.startBreak();
                        },
                        child: Text(onBreak ? "End Break" : "Start Break"),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () => MockSessionService.checkOut(),
                        child: const Text("Check Out"),
                      ),
                    ),
                  ],
                ),

              const SizedBox(height: 25),

              Text(
                "TODAY'S SUMMARY",
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                  color: isDark ? Colors.white70 : Colors.grey,
                ),
              ),

              const SizedBox(height: 10),

              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  StatCard(
                    title: "Active",
                    value: "6h",
                    icon: Icons.flash_on,
                    color: Colors.green,
                  ),
                  StatCard(
                    title: "Idle",
                    value: "25m",
                    icon: Icons.pause_circle,
                    color: Colors.amber,
                  ),
                  StatCard(
                    title: "Tasks",
                    value: "4",
                    icon: Icons.check_circle,
                    color: Colors.blue,
                  ),
                  StatCard(
                    title: "Score",
                    value: "82%",
                    icon: Icons.trending_up,
                    color: Colors.green,
                  ),
                ],
              ),

              const SizedBox(height: 25),

              Text(
                "MY TASKS TODAY",
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                  color: isDark ? Colors.white70 : Colors.grey,
                ),
              ),

              const SizedBox(height: 10),

              SizedBox(
                height: 140,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: const [
                    SizedBox(
                      width: 260,
                      child: TaskCard(
                        title: "Fix login bug",
                        status: "In Progress",
                        priority: "High",
                      ),
                    ),
                    SizedBox(width: 10),
                    SizedBox(
                      width: 260,
                      child: TaskCard(
                        title: "Update dashboard UI",
                        status: "Done",
                        priority: "Medium",
                      ),
                    ),
                    SizedBox(width: 10),
                    SizedBox(
                      width: 260,
                      child: TaskCard(
                        title: "Prepare sprint report",
                        status: "In Progress",
                        priority: "Low",
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              Text(
                "RECENT ACTIVITY",
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                  color: isDark ? Colors.white70 : Colors.grey,
                ),
              ),

              const SizedBox(height: 10),

              const Column(
                children: [
                  ActivityTile(
                    title: 'Checked in at 9:02 AM',
                    time: '2h ago',
                  ),
                  ActivityTile(
                    title: 'Completed "Fix header layout"',
                    time: '1h ago',
                  ),
                  ActivityTile(
                    title: 'Alex commented on PR #138',
                    time: '45m ago',
                  ),
                  ActivityTile(
                    title: 'Took a break (15 min)',
                    time: '30m ago',
                  ),
                  ActivityTile(
                    title: 'Started "Fix login API timeout"',
                    time: '10m ago',
                  ),
                ],
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}