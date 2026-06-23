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

    return Material(
      color: Colors.black.withOpacity(0.25),
      child: Column(
        children: [
          const SizedBox(height: 70),
          Container(
            width: 320,
            constraints: const BoxConstraints(
              maxHeight: 400,
            ),
            margin: const EdgeInsets.only(right: 12, left: 12),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Theme.of(context).cardColor,
              borderRadius: BorderRadius.circular(16),
              boxShadow: const [
                BoxShadow(
                  blurRadius: 10,
                  color: Colors.black26,
                )
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Notifications",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Row(
                      children: [
                        if (newCount > 0)
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.red,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              "$newCount new",
                              style: const TextStyle(color: Colors.white),
                            ),
                          ),
                        if (notifications.isNotEmpty &&
                            onMarkAllRead != null)
                          TextButton(
                            onPressed: onMarkAllRead,
                            child: const Text("Mark all read"),
                          ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                if (notifications.isEmpty)
                  Expanded(
                    child: Center(
                      child: Text(
                        unreadCount == 0
                            ? "No unread notifications"
                            : "You have $unreadCount unread notification(s).",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Theme.of(context).brightness == Brightness.dark
                              ? Colors.white70
                              : Colors.grey,
                        ),
                      ),
                    ),
                  )
                else
                  Flexible(
                    child: ListView.builder(
                      shrinkWrap: true,
                      itemCount: notifications.length,
                      itemBuilder: (context, index) {
                        final n = notifications[index];

                        return Container(
                          margin: const EdgeInsets.only(bottom: 8),
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: n.isNew
                                ? Colors.amber.withOpacity(0.2)
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Icon(Icons.notifications, size: 20),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      n.title,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    if (n.body.isNotEmpty) Text(n.body),
                                  ],
                                ),
                              ),
                              if (n.isNew)
                                const Icon(
                                  Icons.circle,
                                  size: 8,
                                  color: Colors.red,
                                ),
                              if (onDismissNotification != null &&
                                  (n.id ?? '').isNotEmpty)
                                IconButton(
                                  visualDensity: VisualDensity.compact,
                                  padding: EdgeInsets.zero,
                                  constraints: const BoxConstraints(),
                                  onPressed: () =>
                                      onDismissNotification!(n.id!),
                                  icon: const Icon(
                                    Icons.close,
                                    size: 16,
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
          ),
        ],
      ),
    );
  }
}