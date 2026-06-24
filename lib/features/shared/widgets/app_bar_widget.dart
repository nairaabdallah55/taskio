import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:taskio/core/theme/theme_provider.dart';
import 'package:taskio/features/notifications/widgets/notifications_dropdown.dart';

class AppBarWidget extends ConsumerStatefulWidget implements PreferredSizeWidget {
  final List<NotificationModel> notifications;
  final int unreadCount;
  final Future<void> Function()? onMarkAllRead;
  final Future<void> Function(String id)? onDismissNotification;

  const AppBarWidget({
    super.key,
    this.notifications = const [],
    this.unreadCount = 0,
    this.onMarkAllRead,
    this.onDismissNotification,
  });

  @override
  ConsumerState<AppBarWidget> createState() => _AppBarWidgetState();

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

class _AppBarWidgetState extends ConsumerState<AppBarWidget> {
  OverlayEntry? _overlayEntry;

  int get _badgeCount {
    final countFromNotifications =
        widget.notifications.where((n) => n.isNew).length;
    if (widget.unreadCount > 0) return widget.unreadCount;
    return countFromNotifications;
  }

  void toggleNotifications() {
    final overlay = Overlay.of(context);

    if (_overlayEntry != null) {
      _overlayEntry!.remove();
      _overlayEntry = null;
      return;
    }

    _overlayEntry = OverlayEntry(
      builder: (context) => SizedBox.expand(
        child: Stack(
          children: [
            Positioned.fill(
              child: GestureDetector(
                behavior: HitTestBehavior.translucent,
                onTap: () {
                  _overlayEntry?.remove();
                  _overlayEntry = null;
                },
              ),
            ),
            Positioned(
              top: kToolbarHeight + 10,
              right: 10,
              child: Material(
                color: Colors.transparent,
                child: NotificationsDropdown(
                  notifications: widget.notifications,
                  unreadCount: _badgeCount,
                  onMarkAllRead: widget.onMarkAllRead,
                  onDismissNotification: widget.onDismissNotification,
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
        Stack(
          children: [
            IconButton(
              onPressed: toggleNotifications,
              icon: const Icon(Icons.notifications_none),
            ),
            if (_badgeCount > 0)
              Positioned(
                right: 8,
                top: 8,
                child: Container(
                  width: 18,
                  height: 18,
                  decoration: const BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    _badgeCount > 9 ? "9+" : "$_badgeCount",
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
          ],
        ),
        IconButton(
          onPressed: () {
            ref.read(themeModeNotifierProvider.notifier).toggleTheme();
          },
          icon: Icon(
            ref.watch(themeModeNotifierProvider) == ThemeMode.dark
                ? Icons.light_mode
                : Icons.dark_mode,
          ),
        ),
      ],
    );
  }
}