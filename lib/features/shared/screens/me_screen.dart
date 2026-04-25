import 'package:flutter/material.dart';
import '/features/shared/widgets/app_bar_widget.dart';
import '/features/shared/widgets/notifications_dropdown.dart';
import '/features/shared/screens/app_settings_screen.dart';
import '/features/shared/screens/notifications_screen.dart';
import '/features/shared/screens/help&support_screen.dart';
import '/features/shared/screens/privacy&security_screen.dart';
class MeScreen extends StatelessWidget {
  const MeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<NotificationModel> notifications = [
      NotificationModel(title: "Welcome", body: "Profile Screen"),
    ];

    return Scaffold(
      appBar: AppBarWidget(notifications: notifications),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // ================= PROFILE CARD =================
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                  ),
                ],
              ),
              child: Column(
                children: const [
                  CircleAvatar(
                    radius: 40,
                    child: Text("NR"),
                  ),
                  SizedBox(height: 10),

                  Text(
                    "Naira",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 4),

                  Text(
                    "Software Engineer",
                    style: TextStyle(color: Colors.grey),
                  ),

                  SizedBox(height: 12),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.email, size: 16, color: Colors.grey),
                          SizedBox(width: 4),
                          Text("john@taskio.com"),
                        ],
                      ),
                      SizedBox(width: 12),
                      Row(
                        children: [
                          Icon(Icons.apartment,
                              size: 16, color: Colors.grey),
                          SizedBox(width: 4),
                          Text("Engineering"),
                        ],
                      ),
                    ],
                  ),

                  SizedBox(height: 10),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.calendar_month,
                          size: 16, color: Colors.grey),
                      SizedBox(width: 6),
                      Text(
                        "Joined Mar 2024",
                        style: TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // ================= THIS WEEK =================
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "THIS WEEK",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 17,
                  color: Colors.grey,
                ),
              ),
            ),

            const SizedBox(height: 10),

            Row(
              children: [
                Expanded(
                  child: _iconStat(Icons.access_time, "7.5h", "Avg Hours", Colors.green),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: _iconStat(Icons.task_alt, "23", "Completed", Colors.blue),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: _iconStat(Icons.trending_up, "84%", "Score", Colors.orange),
                ),
              ],
            ),

            const SizedBox(height: 25),

            // ================= DAILY HOURS =================
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "DAILY HOURS",
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey,
                ),
              ),
            ),

            const SizedBox(height: 10),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                  ),
                ],
              ),
              child: Column(
                children:  [
                  Row(
                    children: [
                      Expanded(child: _dayHour("Mon", "8.2h")),
                      SizedBox(width: 10),
                      Expanded(child: _dayHour("Tue", "6.8h")),
                    ],
                  ),
                  SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(child: _dayHour("Wed", "8h")),
                      SizedBox(width: 10),
                      Expanded(child: _dayHour("Thu", "7.2h")),
                    ],
                  ),
                  SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(child: _dayHour("Fri", "-")),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // ================= SETTINGS =================
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "SETTINGS",
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey,
                ),
              ),
            ),

            const SizedBox(height: 10),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                  ),
                ],
              ),
              child: Column(
                children: [
                  _settingItem(
                    context,
                    Icons.notifications,
                    "Notifications",
                    const NotificationsPage(),
                  ),
                  const Divider(),

                  _settingItem(
                    context,
                    Icons.lock,
                    "Privacy & Security",
                    const PrivacyPage(),
                  ),
                  const Divider(),

                  _settingItem(
                    context,
                    Icons.help_outline,
                    "Help & Support",
                    const HelpPage(),
                  ),
                  const Divider(),

                  _settingItem(
                    context,
                    Icons.settings,
                    "App Settings",
                    const AppSettingsPage(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ================= ICON STAT =================
  static Widget _iconStat(
      IconData icon,
      String value,
      String label,
      Color color,
      ) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Icon(icon, color: color),
          const SizedBox(height: 6),
          Text(
            value,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: color,
              fontSize: 16,
            ),
          ),
          Text(
            label,
            style: const TextStyle(fontSize: 11, color: Colors.grey),
          ),
        ],
      ),
    );
  }

  // ================= DAY HOUR =================
  static Widget _dayHour(String day, String hours) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey.withOpacity(0.08),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Text(
            hours,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            day,
            style: const TextStyle(
              fontSize: 12,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }

  // ================= SETTINGS ITEM =================
  static Widget _settingItem(
      BuildContext context,
      IconData icon,
      String title,
      Widget page,
      ) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => page),
        );
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          children: [
            Icon(icon, size: 20),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(fontSize: 14),
              ),
            ),
            const Icon(Icons.arrow_forward_ios, size: 14),
          ],
        ),
      ),
    );
  }
}