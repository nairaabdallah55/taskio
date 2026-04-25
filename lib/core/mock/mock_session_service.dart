import 'dart:async';

typedef VoidCallback = void Function();

class MockSessionService {
  // =========================
  // STATE (fake backend)
  // =========================

  static bool isCheckedIn = false;
  static bool onBreak = false;

  static DateTime? startTime;
  static Duration totalTime = Duration.zero;

  static String currentApp = "Chrome";

  // =========================
  // LISTENERS (UI update system)
  // =========================

  static final List<VoidCallback> _listeners = [];

  static void addListener(VoidCallback listener) {
    _listeners.add(listener);
  }

  static void removeListener(VoidCallback listener) {
    _listeners.remove(listener);
  }

  static void _notify() {
    for (final l in _listeners) {
      l();
    }
  }

  // =========================
  // ACTIONS (fake API)
  // =========================

  static void checkIn() {
    isCheckedIn = true;
    onBreak = false;
    startTime = DateTime.now();
    totalTime = Duration.zero;

    _notify();
  }

  static void checkOut() {
    isCheckedIn = false;
    onBreak = false;
    startTime = null;
    totalTime = Duration.zero;

    _notify();
  }

  static void startBreak() {
    if (!isCheckedIn) return;
    onBreak = true;

    _notify();
  }

  static void endBreak() {
    onBreak = false;

    _notify();
  }

  // =========================
  // TIMER (live session engine)
  // =========================

  static void tick() {
    if (isCheckedIn && startTime != null && !onBreak) {
      totalTime = DateTime.now().difference(startTime!);
      _notify();
    }
  }

  // =========================
  // Helpers
  // =========================

  static String formatDuration(Duration d) {
    String two(int n) => n.toString().padLeft(2, "0");

    return "${two(d.inHours)}:${two(d.inMinutes % 60)}:${two(d.inSeconds % 60)}";
  }
}