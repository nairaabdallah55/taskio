import 'package:flutter/material.dart';

class NotificationModel {
  final String? id;
  final String title;
  final String body;
  final bool isNew;

  NotificationModel({
    this.id,
    required this.title,
    required this.body,
    this.isNew = false,
  });

  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    return NotificationModel(
      id: json["id"]?.toString(),
      title: json["title"]?.toString() ?? "Notification",
      body: json["body"]?.toString() ?? "",
      isNew: (json["status"]?.toString().toLowerCase() == "unread") || (json["read"] == false) || !(json["read"] ?? false),
    );
  }
}

class NotificationsDropdown extends StatelessWidget {
  final List<NotificationModel> notifications;
  final int unreadCount;
  final Future<void> Function()? onMarkAllRead;
  final Future<void> Function(String id)? onDismissNotification;

  const NotificationsDropdown({
    super.key,
    this.notifications = const [],
    this.unreadCount = 0,
    this.onMarkAllRead,
    this.onDismissNotification,
  });

  @override
  Widget build(BuildContext context) {
    final newCount = unreadCount > 0
        ? unreadCount
        : notifications.where((e) => e.isNew).length;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      width: 320,
      constraints: const BoxConstraints(
        maxHeight: 420,
      ),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E293B) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? const Color(0xFF334155) : const Color(0xFFE2E8F0),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(isDark ? 0.3 : 0.08),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Text(
                    "Notifications",
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: isDark ? Colors.white : const Color(0xFF1E293B),
                    ),
                  ),
                  if (newCount > 0) ...[
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.redAccent.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        "$newCount new",
                        style: const TextStyle(
                          color: Colors.redAccent,
                          fontSize: 9,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
              if (notifications.isNotEmpty && onMarkAllRead != null)
                TextButton(
                  onPressed: () {
                    onMarkAllRead!();
                  },
                  style: TextButton.styleFrom(
                    foregroundColor: const Color(0xFF6366F1),
                    textStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                    padding: EdgeInsets.zero,
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: const Text("Clear all"),
                ),
            ],
          ),
          const SizedBox(height: 12),
          const Divider(height: 1),
          const SizedBox(height: 12),
          if (notifications.isEmpty)
            SizedBox(
              height: 120,
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.notifications_none_outlined, size: 28, color: Colors.grey[400]),
                    const SizedBox(height: 8),
                    Text(
                      "No unread notifications",
                      style: TextStyle(color: Colors.grey[500], fontSize: 12),
                    ),
                  ],
                ),
              ),
            )
          else
            Flexible(
              child: ListView.builder(
                shrinkWrap: true,
                padding: EdgeInsets.zero,
                itemCount: notifications.length,
                itemBuilder: (context, index) {
                  final n = notifications[index];

                  return Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: n.isNew
                          ? const Color(0xFF6366F1).withOpacity(0.06)
                          : (isDark ? const Color(0xFF0F172A) : const Color(0xFFF8FAFC)),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: n.isNew
                            ? const Color(0xFF6366F1).withOpacity(0.15)
                            : Colors.transparent,
                      ),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: n.isNew
                                ? const Color(0xFF6366F1).withOpacity(0.1)
                                : Colors.grey.withOpacity(0.1),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.notifications_outlined,
                            size: 14,
                            color: n.isNew ? const Color(0xFF6366F1) : Colors.grey,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                n.title,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13,
                                  color: isDark ? Colors.white : const Color(0xFF1E293B),
                                ),
                              ),
                              if (n.body.isNotEmpty) ...[
                                const SizedBox(height: 2),
                                Text(
                                  n.body,
                                  style: TextStyle(
                                    fontSize: 11,
                                    color: isDark ? Colors.white70 : Colors.grey[700],
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        if (onDismissNotification != null && (n.id ?? '').isNotEmpty)
                          IconButton(
                            visualDensity: VisualDensity.compact,
                            padding: EdgeInsets.zero,
                            constraints: const BoxConstraints(),
                            onPressed: () => onDismissNotification!(n.id!),
                            icon: const Icon(
                              Icons.close_rounded,
                              size: 14,
                              color: Colors.grey,
                            ),
                          ),
                      ],
                    ),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}