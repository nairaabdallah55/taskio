import 'package:flutter/material.dart';
import '../../../main.dart';
import '../widgets/notifications_dropdown.dart';

class AppBarWidget extends StatefulWidget implements PreferredSizeWidget {
  final List<NotificationModel> notifications;

  const AppBarWidget({
    super.key,
    required this.notifications,
  });

  @override
  State<AppBarWidget> createState() => _AppBarWidgetState();

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

class _AppBarWidgetState extends State<AppBarWidget> {
  OverlayEntry? _overlayEntry;

  void toggleNotifications() {
    final overlay = Overlay.of(context);

    if (_overlayEntry != null) {
      _overlayEntry!.remove();
      _overlayEntry = null;
      return;
    }

    _overlayEntry = OverlayEntry(
      builder: (context) => GestureDetector(
        onTap: () {
          _overlayEntry?.remove();
          _overlayEntry = null;
        },
        child: Stack(
          children: [
            Positioned(
              top: kToolbarHeight + 10,
              right: 10,
              child: Material(
                color: Colors.transparent,
                child: NotificationsDropdown(
                  notifications: widget.notifications,
                ),
              ),
            ),
          ],
        ),
      ),
    );

    overlay.insert(_overlayEntry!);
  }

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      elevation: 0,

      title: Image.asset("assets/images/logo.png", height: 55),

      actions: [
        // 🔔 notifications
        IconButton(
          onPressed: toggleNotifications,
          icon: const Icon(Icons.notifications_none),
        ),

        // 🌙 dark/light toggle (رجعناه هنا)
        IconButton(
          onPressed: () {
            themeNotifier.value =
            themeNotifier.value == ThemeMode.light
                ? ThemeMode.dark
                : ThemeMode.light;
          },
          icon: Icon(
            themeNotifier.value == ThemeMode.dark
                ? Icons.light_mode
                : Icons.dark_mode,
          ),
        ),
      ],
    );
  }
}