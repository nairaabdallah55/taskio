import 'package:flutter/material.dart';

class AppSettingsPage extends StatefulWidget {
  const AppSettingsPage({super.key});

  @override
  State<AppSettingsPage> createState() => _AppSettingsPageState();
}

class _AppSettingsPageState extends State<AppSettingsPage> {
  String language = "English";
  bool push = true;
  bool email = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("App Settings")),
      body: ListView(
        children: [
          ListTile(
            title: const Text("Language"),
            subtitle: Text(language),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () {
              setState(() {
                language = language == "English" ? "Arabic" : "English";
              });
            },
          ),

          SwitchListTile(
            title: const Text("Push Notifications"),
            value: push,
            onChanged: (v) => setState(() => push = v),
          ),

          SwitchListTile(
            title: const Text("Email Notifications"),
            value: email,
            onChanged: (v) => setState(() => email = v),
          ),

          const ListTile(
            title: Text("Clear Cache"),
            trailing: Icon(Icons.delete),
          ),

          const ListTile(
            title: Text("Taskio v1.0.0"),
          ),
        ],
      ),
    );
  }
}