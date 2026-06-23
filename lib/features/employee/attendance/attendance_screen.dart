import 'package:flutter/material.dart';
import 'package:taskio/core/api/api_service.dart';
import 'package:taskio/core/storage/app_storage.dart';

class AttendanceScreen extends StatefulWidget {
  const AttendanceScreen({super.key});

  @override
  State<AttendanceScreen> createState() => _AttendanceScreenState();
}

class _AttendanceScreenState extends State<AttendanceScreen> {
  bool loadingIn = false;
  bool loadingOut = false;

  String status = "Not checked in";

  String? token;

  @override
  void initState() {
    super.initState();
    _loadToken();
  }

  Future<void> _loadToken() async {
    final t = await AppStorage.getToken();
    setState(() {
      token = t;
    });
  }

  // ================= CHECK IN =================
  Future<void> checkIn() async {
    setState(() => loadingIn = true);

    final res = await ApiService.checkIn(token ?? "");

    setState(() => loadingIn = false);

    if (res != null) {
      setState(() {
        status = "Checked In ✅";
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Checked in successfully")),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Check-in failed")),
      );
    }
  }

  // ================= CHECK OUT =================
  Future<void> checkOut() async {
    setState(() => loadingOut = true);

    final res = await ApiService.checkOut(token ?? "");

    setState(() => loadingOut = false);

    if (res != null) {
      setState(() {
        status = "Checked Out ⛔";
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Checked out successfully")),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Check-out failed")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Attendance"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Text(
              "Status: $status",
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 40),

            // ================= CHECK IN =================
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: loadingIn ? null : checkIn,
                child: loadingIn
                    ? const CircularProgressIndicator()
                    : const Text("Check In"),
              ),
            ),

            const SizedBox(height: 20),

            // ================= CHECK OUT =================
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: loadingOut ? null : checkOut,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                ),
                child: loadingOut
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text("Check Out"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}