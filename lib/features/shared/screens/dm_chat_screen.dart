import 'package:flutter/material.dart';

class DMChatScreen extends StatefulWidget {
  final String userName;

  const DMChatScreen({super.key, required this.userName});

  @override
  State<DMChatScreen> createState() => _DMChatScreenState();
}

class _DMChatScreenState extends State<DMChatScreen> {
  List<Map> messages = [
    {"sender": "Sara", "text": "Hey 👀"},
  ];

  final controller = TextEditingController();

  void send() {
    if (controller.text.isEmpty) return;

    setState(() {
      messages.add({"sender": "Me", "text": controller.text});
      controller.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.userName)),

      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: messages.length,
              itemBuilder: (_, i) {
                final msg = messages[i];

                return Align(
                  alignment: msg["sender"] == "Me"
                      ? Alignment.centerRight
                      : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.all(8),
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: msg["sender"] == "Me"
                          ? Colors.green
                          : Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(msg["text"]),
                  ),
                );
              },
            ),
          ),

          Row(
            children: [
              Expanded(child: TextField(controller: controller)),
              IconButton(onPressed: send, icon: Icon(Icons.send))
            ],
          )
        ],
      ),
    );
  }
}