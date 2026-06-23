import 'package:taskio/core/api/api_service.dart';

class AttendanceService {

  static Future<bool> checkIn(String token) async {
    final res = await ApiService.checkIn(token);
    return res != null;
  }

  static Future<bool> checkOut(String token) async {
    final res = await ApiService.checkOut(token);
    return res != null;
  }
}