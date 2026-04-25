import 'package:flutter/material.dart';

class ChannelChatScreen extends StatefulWidget {
  final String channelName;

  const ChannelChatScreen({super.key, required this.channelName});

  @override
  State<ChannelChatScreen> createState() => _ChannelChatScreenState();
}

class _ChannelChatScreenState extends State<ChannelChatScreen> {
  List<Map> messages = [
    {"sender": "Ahmed", "text": "Hello 👋"},
    {"sender": "Me", "text": "Hi bro"},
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
      appBar: AppBar(title: Text(widget.channelName)),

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
                          ? Colors.blue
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
              Expanded(
                child: TextField(controller: controller),
              ),
              IconButton(
                icon: const Icon(Icons.send),
                onPressed: send,
              )
            ],
          )
        ],
      ),
    );
  }
}