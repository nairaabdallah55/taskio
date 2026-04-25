import 'package:flutter/material.dart';

class HelpPage extends StatelessWidget {
  const HelpPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Help & Support")),
      body: ListView(
        children: const [
          ListTile(
            leading: Icon(Icons.question_answer),
            title: Text("FAQ"),
          ),
          ListTile(
            leading: Icon(Icons.email),
            title: Text("Contact Support"),
          ),
          ListTile(
            leading: Icon(Icons.menu_book),
            title: Text("Documentation"),
          ),
        ],
      ),
    );
  }
}