import 'package:flutter/material.dart';

class PrivacyPage extends StatefulWidget {
  const PrivacyPage({super.key});

  @override
  State<PrivacyPage> createState() => _PrivacyPageState();
}

class _PrivacyPageState extends State<PrivacyPage> {
  bool profileVisible = true;
  bool activityStatus = true;
  bool twoFactor = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Privacy & Security")),
      body: Column(
        children: [
          SwitchListTile(
            title: const Text("Profile Visible"),
            value: profileVisible,
            onChanged: (v) => setState(() => profileVisible = v),
          ),
          SwitchListTile(
            title: const Text("Activity Status"),
            value: activityStatus,
            onChanged: (v) => setState(() => activityStatus = v),
          ),
          SwitchListTile(
            title: const Text("Two-Factor Authentication"),
            value: twoFactor,
            onChanged: (v) => setState(() => twoFactor = v),
          ),
        ],
      ),
    );
  }
}