import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:taskio/core/providers/storage_provider.dart';
import 'features/auth/screens/login_screen.dart';
import 'features/employee/main/main_screen.dart';
import 'features/manager/screens/manager_shell.dart';
import 'core/api/api_service.dart';

class AppEntry extends ConsumerStatefulWidget {
  const AppEntry({super.key});

  @override
  ConsumerState<AppEntry> createState() => _AppEntryState();
}

class _AppEntryState extends ConsumerState<AppEntry> {

  @override
  void initState() {
    super.initState();
    _checkFlow();
  }

  Future<void> _checkFlow() async {
    final storage = ref.read(secureStorageProvider);
    final token = await storage.read(key: "refresh_token");

    await Future.delayed(const Duration(milliseconds: 1200));

    if (!mounted) return;

    // 👇 لو مفيش توكن → يروح للوجين
    if (token == null || token.isEmpty) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => const LoginScreen(role: "Employee"),
        ),
      );
    } else {
      try {
        final profile = await ApiService.getMe(token);
        final data = profile?["data"] as Map<String, dynamic>?;
        final role = data?["user"]?["role"] ?? data?["role"] ?? "employee";
        final isManager = role == "manager" || role == "org_admin";

        if (!mounted) return;

        if (isManager) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (_) => const ManagerShell(),
            ),
          );
        } else {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (_) => const MainScreen(isManager: false),
            ),
          );
        }
      } catch (e) {
        if (!mounted) return;
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => const LoginScreen(role: "Employee"),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: CircularProgressIndicator()),
    );
  }
}