import 'package:flutter/material.dart';

class NotificationModel {
  final String title;
  final String body;
  final bool isNew;

  NotificationModel({
    required this.title,
    required this.body,
    this.isNew = false,
  });
}

class NotificationsDropdown extends StatelessWidget {
  final List<NotificationModel> notifications;

  const NotificationsDropdown({
    super.key,
    required this.notifications,
  });

  @override
  Widget build(BuildContext context) {
    final newCount = notifications.where((e) => e.isNew).length;

    return Material(
      color: Colors.black.withOpacity(0.25), // خلفية شفافة
      child: Column(
        children: [
          const SizedBox(height: 70),

          // =========================
          // DROPDOWN CARD
          // =========================
          Container(
            width: 320, // ✅ FIX: بدل infinity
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
                // =========================
                // HEADER
                // =========================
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
                  ],
                ),

                const SizedBox(height: 10),

                // =========================
                // LIST (FIXED)
                // =========================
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
                                  Text(n.body),
                                ],
                              ),
                            ),

                            if (n.isNew)
                              const Icon(
                                Icons.circle,
                                size: 8,
                                color: Colors.red,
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