import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '/features/auth/splash_screen.dart';
import '/features/auth/role_selector_screen.dart';

import '/features/employee/employee_shell.dart';
import '/features/manager/manager_main_screen.dart';

final router = GoRouter(
  initialLocation: '/splash',

  routes: [

    // ================= SPLASH =================
    GoRoute(
      path: '/splash',
      builder: (context, state) => const SplashScreen(),
    ),

    // ================= ROLE SELECTOR =================
    GoRoute(
      path: '/role',
      builder: (context, state) => const RoleSelectorScreen(),
    ),

    // ================= EMPLOYEE =================
    GoRoute(
      path: '/employee',
      builder: (context, state) => const EmployeeShell(),
    ),

    // ================= MANAGER =================
    GoRoute(
      path: '/manager',
      builder: (context, state) => const ManagerMainScreen(),
    ),
  ],
);