import 'package:flutter/material.dart';

class WorkSessionCard extends StatelessWidget {
  final bool isCheckedIn;
  final bool onBreak;
  final String time;

  const WorkSessionCard({
    super.key,
    required this.isCheckedIn,
    required this.onBreak,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    Color themeAccentColor;
    String statusText;

    if (!isCheckedIn) {
      themeAccentColor = Colors.grey;
      statusText = "Not Checked In";
    } else if (onBreak) {
      themeAccentColor = const Color(0xFFF59E0B);
      statusText = "On Break";
    } else {
      themeAccentColor = const Color(0xFF10B981);
      statusText = "Active Session";
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E293B) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? const Color(0xFF334155) : const Color(0xFFE2E8F0),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                statusText,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: isDark ? Colors.white70 : Colors.grey[800],
                ),
              ),
              Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  color: themeAccentColor,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: themeAccentColor.withOpacity(0.4),
                      blurRadius: 6,
                      spreadRadius: 2,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            time,
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: isDark ? Colors.white : const Color(0xFF1E293B),
              letterSpacing: 1.0,
            ),
          ),
        ],
      ),
    );
  }
}