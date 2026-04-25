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

    Color bgColor;

    if (!isCheckedIn) {
      bgColor = isDark ? const Color(0xFF1C1C1C) : Colors.grey.shade200;
    } else if (onBreak) {
      bgColor = isDark
          ? Colors.orange.withOpacity(0.2)
          : Colors.orange;
    } else {
      bgColor = isDark
          ? Colors.green.withOpacity(0.2)
          : Colors.green;
    }

    final textColor = isDark ? Colors.white : Colors.black;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            isCheckedIn
                ? (onBreak ? "On Break" : "Active Session")
                : "Not Checked In",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: textColor,
            ),
          ),

          const SizedBox(height: 12),

          // ⏱ TIMER FIX (IMPORTANT PART)
          Text(
            "Timer: $time",
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: textColor,
            ),
          ),
        ],
      ),
    );
  }
}