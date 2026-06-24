import 'dart:async';
import 'package:flutter/material.dart';

import 'package:taskio/core/storage/app_storage.dart';
import 'package:taskio/core/api/api_service.dart';

import 'package:taskio/features/home/widgets/work_session_card.dart';
import 'package:taskio/features/home/widgets/stat_card.dart';
import 'package:taskio/features/shared/widgets/offline_banner.dart';
import 'package:taskio/features/tasks/widgets/task_card.dart';
import 'package:taskio/features/home/widgets/activity_title.dart';

import 'package:taskio/features/shared/widgets/app_bar_widget.dart';
import 'package:taskio/features/notifications/widgets/notifications_dropdown.dart';

class HomeScreen extends StatefulWidget {
  final VoidCallback? onToggle;
  const HomeScreen({super.key, this.onToggle});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Timer? timer;

  bool isOffline = false;
  bool isCheckedIn = false;
  bool onBreak = false;

  Duration duration = Duration.zero;

  Map<String, dynamic>? dashboardData;
  Map<String, dynamic>? summaryData;
  Map<String, dynamic>? sessionData;
  Map<String, dynamic>? activityData;

  int unreadNotificationCount = 0;
  List<NotificationModel> notifications = [];
  List<dynamic> todayTasks = [];

  @override
  void initState() {
    super.initState();
    loadDashboard();
    loadTasks();
    loadSession();
    loadTodaySummary();
    loadActivity();
    loadNotifications();

    timer = Timer.periodic(
      const Duration(seconds: 1),
          (_) {
        if (!mounted) return;

        setState(() {
          if (isCheckedIn) {
            duration += const Duration(seconds: 1);
          }
        });
      },
    );
  }

  Future<void> loadDashboard() async {
    final token = await AppStorage.getToken();
    if (token == null) return;

    final response = await ApiService.getDashboard(token);

    debugPrint("============== DASHBOARD ==============");
    debugPrint(response.toString());
    debugPrint("=======================================");

    if (response != null && mounted) {
      setState(() {
        dashboardData = response;
      });
    }
  }

  Future<void> loadTasks() async {
    final token = await AppStorage.getToken();
    if (token == null) return;

    final tasks = await ApiService.getTasks(token);

    if (tasks != null && mounted) {
      setState(() {
        todayTasks = tasks;
      });
    }
  }

  Future<void> loadSession() async {
    final token = await AppStorage.getToken();
    if (token == null) return;

    final response = await ApiService.validateSession(token);

    debugPrint("============== SESSION ==============");
    debugPrint(response.toString());
    debugPrint("=====================================");

    if (response != null && mounted) {
      final data = (response["data"] as Map<String, dynamic>?) ?? {};
      final activeSession = data["active"] == true;

      final checkedInAt = data["checkedInAt"];
      DateTime? inTime;
      if (checkedInAt != null) {
        inTime = DateTime.tryParse(checkedInAt.toString());
      }

      setState(() {
        sessionData = response;
        isCheckedIn = activeSession;

        if (activeSession && inTime != null) {
          final diff = DateTime.now().difference(inTime);
          duration = diff.isNegative ? Duration.zero : diff;
        }

        if (!activeSession) {
          duration = Duration.zero;
        }
      });
    }
  }

  Future<void> loadTodaySummary() async {
    final token = await AppStorage.getToken();
    if (token == null) return;

    final response = await ApiService.getTodaySummary(token);

    debugPrint("============== SUMMARY ==============");
    debugPrint(response.toString());
    debugPrint("=====================================");

    if (response != null && mounted) {
      setState(() {
        summaryData = response;
      });
    }
  }

  Future<void> loadActivity() async {
    final token = await AppStorage.getToken();
    if (token == null) return;

    final response = await ApiService.getTodayActivity(token);

    debugPrint("============== ACTIVITY ==============");
    debugPrint(response.toString());
    debugPrint("======================================");

    if (response != null && mounted) {
      setState(() {
        activityData = response;
      });
    }
  }

  Future<void> loadNotifications() async {
    final token = await AppStorage.getToken();
    if (token == null) return;

    final response = await ApiService.getNotifications(token);

    debugPrint("============== NOTIFICATIONS ==============");
    debugPrint(response.toString());
    debugPrint("===========================================");

    if (response != null && mounted) {
      final items = response
          .map((item) => NotificationModel.fromJson(item as Map<String, dynamic>))
          .toList();

      setState(() {
        notifications = items;
        unreadNotificationCount = items.where((n) => n.isNew).length;
      });
    } else {
      final fallbackCount = await ApiService.getUnreadNotificationsCount(token);

      if (mounted) {
        setState(() {
          unreadNotificationCount = fallbackCount;
        });
      }
    }
  }

  Future<void> markAllNotificationsRead() async {
    final token = await AppStorage.getToken();
    if (token == null) return;

    final res = await ApiService.markAllNotificationsRead(token);
    debugPrint("MARK ALL READ RESPONSE: $res");

    await loadNotifications();
  }

  Future<void> dismissNotification(String id) async {
    final token = await AppStorage.getToken();
    if (token == null) return;

    final res = await ApiService.dismissNotification(token, id);
    debugPrint("DISMISS NOTIFICATION RESPONSE: $res");

    await loadNotifications();
  }

  String formatSeconds(int seconds) {
    final hours = seconds ~/ 3600;
    final minutes = (seconds % 3600) ~/ 60;
    return "${hours}h ${minutes}m";
  }

  int _toInt(dynamic value) {
    if (value == null) return 0;
    if (value is int) return value;
    if (value is double) return value.toInt();
    return int.tryParse(value.toString()) ?? 0;
  }

  DateTime? _parseDateTime(dynamic value) {
    if (value == null) return null;
    return DateTime.tryParse(value.toString());
  }

  String _relativeTime(dynamic value) {
    final dt = _parseDateTime(value);
    if (dt == null) return "just now";

    final diff = DateTime.now().difference(dt);
    if (diff.inMinutes < 1) return "just now";
    if (diff.inHours < 1) return "${diff.inMinutes}m ago";
    if (diff.inDays < 1) return "${diff.inHours}h ago";
    return "${diff.inDays}d ago";
  }

  List<Map<String, dynamic>> _flattenActivityItems(
      Map<String, dynamic>? response,
      ) {
    final items = <Map<String, dynamic>>[];
    final data = response?["data"];

    if (data is Map<String, dynamic>) {
      final byHour = data["byHour"];

      if (byHour is Map) {
        for (final entry in byHour.entries) {
          final hourBucket = entry.value;

          if (hourBucket is List) {
            for (final raw in hourBucket) {
              if (raw is Map) {
                items.add(Map<String, dynamic>.from(raw));
              }
            }
          }
        }
      }
    } else if (data is List) {
      for (final raw in data) {
        if (raw is Map) {
          items.add(Map<String, dynamic>.from(raw));
        }
      }
    }

    items.sort((a, b) {
      final aDate = _parseDateTime(a["startedAt"] ?? a["endedAt"]) ??
          DateTime.fromMillisecondsSinceEpoch(0);
      final bDate = _parseDateTime(b["startedAt"] ?? b["endedAt"]) ??
          DateTime.fromMillisecondsSinceEpoch(0);
      return bDate.compareTo(aDate);
    });

    return items;
  }

  // ================= CHECK IN =================
  Future<void> checkIn() async {
    final token = await AppStorage.getToken();

    if (token == null) {
      debugPrint("TOKEN IS NULL");
      return;
    }

    final res = await ApiService.checkIn(token);

    debugPrint("CHECKIN RESPONSE: $res");

    if (res != null) {
      setState(() {
        isCheckedIn = true;
        onBreak = false;
        duration = Duration.zero;
      });

      await loadSession();
      await loadDashboard();
      await loadTodaySummary();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Checked in successfully")),
      );
    }
  }

  // ================= CHECK OUT =================
  Future<void> checkOut() async {
    final token = await AppStorage.getToken();

    if (token == null) {
      debugPrint("TOKEN IS NULL");
      return;
    }

    final res = await ApiService.checkOut(token);

    debugPrint("CHECKOUT RESPONSE: $res");

    if (res != null) {
      setState(() {
        isCheckedIn = false;
        onBreak = false;
        duration = Duration.zero;
      });

      await loadSession();
      await loadDashboard();
      await loadTodaySummary();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Checked out successfully")),
      );
    }
  }

  Future<void> toggleBreak() async {
    final token = await AppStorage.getToken();

    if (token == null) {
      debugPrint("TOKEN IS NULL");
      return;
    }

    if (!onBreak) {
      final res = await ApiService.startBreak(token);
      debugPrint("BREAK START RESPONSE: $res");

      if (res != null && mounted) {
        setState(() {
          onBreak = true;
        });
      }
    } else {
      final res = await ApiService.endBreak(token);
      debugPrint("BREAK END RESPONSE: $res");

      if (res != null && mounted) {
        setState(() {
          onBreak = false;
        });
      }
    }

    await loadSession();
    await loadTodaySummary();
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final summary =
        (summaryData?["data"] as Map<String, dynamic>?) ??
            (dashboardData?["data"] as Map<String, dynamic>?) ??
            {};

    final activeSeconds = _toInt(
      summary["activeSecs"] ?? summary["activeSecondsToday"],
    );
    final idleSeconds = _toInt(
      summary["idleSecs"] ?? summary["idleSecondsToday"],
    );
    final productivity = _toInt(
      summary["productivityPct"] ?? summary["productivityPercentToday"],
    );
    final tasksDone = _toInt(
      summary["tasksDoneToday"] ?? dashboardData?["data"]?["tasksDoneToday"],
    );
    final attendanceStatus =
        (summary["attendanceStatus"] ??
            summary["attendanceStatusToday"] ??
            dashboardData?["data"]?["attendanceStatusToday"] ??
            "unknown").toString();

    final visibleTasks =
    todayTasks.length > 5 ? todayTasks.sublist(0, 5) : todayTasks;

    final activityItems = _flattenActivityItems(activityData);
    final visibleActivity =
    activityItems.length > 5 ? activityItems.sublist(0, 5) : activityItems;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF0F172A) : const Color(0xFFF8FAFC),
      appBar: AppBarWidget(
        notifications: notifications,
        unreadCount: unreadNotificationCount,
        onMarkAllRead: markAllNotificationsRead,
        onDismissNotification: dismissNotification,
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              OfflineBanner(isOffline: isOffline),

              // Welcome Back Section
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Welcome Back 👋",
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: isDark ? Colors.white : const Color(0xFF1E293B),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "Here's your productivity overview for today",
                        style: TextStyle(
                          fontSize: 13,
                          color: isDark ? Colors.white70 : Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Active Tracker Card
              WorkSessionCard(
                isCheckedIn: isCheckedIn,
                onBreak: onBreak,
                time:
                "${duration.inHours.toString().padLeft(2, '0')}:"
                    "${(duration.inMinutes % 60).toString().padLeft(2, '0')}:"
                    "${(duration.inSeconds % 60).toString().padLeft(2, '0')}",
              ),
              const SizedBox(height: 16),

              // Action Buttons
              if (!isCheckedIn)
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton.icon(
                    onPressed: checkIn,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF6366F1),
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    icon: const Icon(Icons.login_rounded, size: 18),
                    label: const Text(
                      "Check In Now",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                )
              else
                Row(
                  children: [
                    Expanded(
                      child: SizedBox(
                        height: 46,
                        child: OutlinedButton.icon(
                          onPressed: toggleBreak,
                          style: OutlinedButton.styleFrom(
                            side: BorderSide(
                              color: onBreak ? const Color(0xFFF59E0B) : const Color(0xFF6366F1),
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            foregroundColor: onBreak ? const Color(0xFFF59E0B) : const Color(0xFF6366F1),
                          ),
                          icon: Icon(onBreak ? Icons.play_arrow_rounded : Icons.pause_rounded, size: 18),
                          label: Text(
                            onBreak ? "Resume Work" : "Take Break",
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: SizedBox(
                        height: 46,
                        child: ElevatedButton.icon(
                          onPressed: checkOut,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFEF4444),
                            foregroundColor: Colors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          icon: const Icon(Icons.logout_rounded, size: 18),
                          label: const Text(
                            "Check Out",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

              const SizedBox(height: 32),

              // Today's summary label
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "TODAY'S SUMMARY",
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.0,
                      color: isDark ? Colors.white70 : Colors.grey[600],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color(0xFF6366F1).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      "Status: ${attendanceStatus.toUpperCase()}",
                      style: const TextStyle(
                        fontSize: 9,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF6366F1),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // KPI Row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  StatCard(
                    title: "Active",
                    value: formatSeconds(activeSeconds),
                    icon: Icons.flash_on_outlined,
                    color: const Color(0xFF10B981),
                  ),
                  StatCard(
                    title: "Idle",
                    value: formatSeconds(idleSeconds),
                    icon: Icons.pause_circle_outline,
                    color: const Color(0xFFF59E0B),
                  ),
                  StatCard(
                    title: "Tasks",
                    value: tasksDone.toString(),
                    icon: Icons.check_circle_outline,
                    color: const Color(0xFF3B82F6),
                  ),
                  StatCard(
                    title: "Score",
                    value: "$productivity%",
                    icon: Icons.trending_up_outlined,
                    color: const Color(0xFF8B5CF6),
                  ),
                ],
              ),

              const SizedBox(height: 32),

              // My tasks today section
              Text(
                "MY TASKS TODAY",
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.0,
                  color: isDark ? Colors.white70 : Colors.grey[600],
                ),
              ),
              const SizedBox(height: 12),

              SizedBox(
                height: 120,
                child: visibleTasks.isEmpty
                    ? Container(
                        width: double.infinity,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: isDark ? const Color(0xFF1E293B) : Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: isDark ? const Color(0xFF334155) : const Color(0xFFE2E8F0),
                          ),
                        ),
                        child: Text(
                          "No tasks assigned for today",
                          style: TextStyle(color: Colors.grey[500], fontSize: 13),
                        ),
                      )
                    : ListView.builder(
                        scrollDirection: Axis.horizontal,
                        physics: const BouncingScrollPhysics(),
                        itemCount: visibleTasks.length,
                        itemBuilder: (context, index) {
                          final task =
                          visibleTasks[index] as Map<String, dynamic>;

                          return Container(
                            width: 250,
                            margin: const EdgeInsets.only(right: 12),
                            child: TaskCard(
                              title: (task["title"] ?? "No Title").toString(),
                              status: (task["status"] ?? "").toString(),
                              priority: (task["priority"] ?? "").toString(),
                            ),
                          );
                        },
                      ),
              ),

              const SizedBox(height: 32),

              // Recent Activity Section
              Text(
                "RECENT ACTIVITY",
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.0,
                  color: isDark ? Colors.white70 : Colors.grey[600],
                ),
              ),
              const SizedBox(height: 12),

              if (visibleActivity.isEmpty)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 24),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: isDark ? const Color(0xFF1E293B) : Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: isDark ? const Color(0xFF334155) : const Color(0xFFE2E8F0),
                    ),
                  ),
                  child: Text(
                    "No system activities logged yet today",
                    style: TextStyle(color: Colors.grey[500], fontSize: 13),
                  ),
                )
              else
                ListView.builder(
                  itemCount: visibleActivity.length,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    final item = visibleActivity[index];
                    final appName = (item["appName"] ?? "").toString();
                    final windowTitle =
                    (item["windowTitle"] ?? "").toString();
                    final activityType =
                    (item["activityType"] ?? "").toString();
                    final category = (item["appCategory"] ?? "").toString();

                    final title = windowTitle.isNotEmpty
                        ? windowTitle
                        : (appName.isNotEmpty ? appName : activityType);

                    final subtitleParts = <String>[];
                    if (appName.isNotEmpty) subtitleParts.add(appName);
                    if (category.isNotEmpty) subtitleParts.add(category);
                    if (activityType.isNotEmpty) {
                      subtitleParts.add(activityType);
                    }

                    final subtitle = subtitleParts.join(" • ");
                    final timeLabel = _relativeTime(item["startedAt"]);

                    return ActivityTile(
                      title: subtitle.isEmpty ? title : "$title • $subtitle",
                      time: timeLabel,
                    );
                  },
                ),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}