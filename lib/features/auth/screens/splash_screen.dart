import 'dart:async';
import 'package:flutter/material.dart';
import 'package:taskio/core/storage/app_storage.dart';
import '../../employee/main/main_screen.dart';
import '../../manager/screens/manager_shell.dart';
import '../../../core/api/api_service.dart';
import 'role_selector_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();
    _goNext();
  }

  Future<void> _goNext() async {
    await Future.delayed(const Duration(milliseconds: 1500));

    if (!mounted) return;

    final token = await AppStorage.getToken();

    if (!mounted) return;

    if (token != null) {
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
            builder: (_) => const RoleSelectorScreen(),
          ),
        );
      }
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => const RoleSelectorScreen(),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF4F46E5),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset("assets/images/logo.png", width: 120),
            const SizedBox(height: 20),
            const CircularProgressIndicator(color: Colors.white),
            const SizedBox(height: 10),
            const Text(
              "Loading...",
              style: TextStyle(color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}