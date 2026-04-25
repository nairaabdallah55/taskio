import 'package:dio/dio.dart';

class ApiService {
  final Dio dio = Dio(
    BaseOptions(
      baseUrl: "https://api.taskio.digital/v1", // مش مهم دلوقتي
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    ),
  );

  // ================= LOGIN (Mock أو لاحقًا Backend) =================

  Future<Response> login(String email, String password) async {
    return await dio.post(
      "/auth/login",
      data: {
        "email": email,
        "password": password,
      },
    );
  }
  // ================= GET TASKS (MOCK DATA FIX) =================
  Future<Response> getTasks() async {
    await Future.delayed(const Duration(seconds: 1));

    return Response(
      requestOptions: RequestOptions(path: "/tasks"),
      data: [
        {
          "key": "RWPT-1",
          "title": "Design Home Screen UI",
          "status": "To Do",
          "priority": "High"
        },
        {
          "key": "RWPT-2",
          "title": "Fix API connection issue",
          "status": "In Progress",
          "priority": "Medium"
        },
        {
          "key": "RWPT-3",
          "title": "Implement Task Card UI",
          "status": "In Review",
          "priority": "Low"
        }
      ],
    );
  }
}