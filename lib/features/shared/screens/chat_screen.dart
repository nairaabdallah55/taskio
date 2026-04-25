import 'package:flutter/material.dart';
import 'package:taskio/features/shared/widgets/app_bar_widget.dart';
import 'package:taskio/features/shared/widgets/notifications_dropdown.dart';

import 'channel_chat_screen.dart';
import 'dm_chat_screen.dart';
import 'voice_call_screen.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  String selectedTab = "Channels";

  final List<NotificationModel> notifications = [
    NotificationModel(title: "New message", body: "Ahmed", isNew: true),
  ];

  final channels = [
    {"name": "General", "last": "Ahmed: Hello 👋", "unread": 2},
    {"name": "Development", "last": "Fix API issue", "unread": 0},
    {"name": "Design", "last": "New UI ready", "unread": 1},
  ];

  final dms = [
    {"name": "Ahmed", "msg": "Are you free?", "online": true},
    {"name": "Sara", "msg": "Check this", "online": false},
  ];

  final calls = [
    {"name": "Team Meeting", "members": 3},
    {"name": "Design Call", "members": 2},
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBarWidget(notifications: notifications),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // TITLE
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Chat",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: isDark ? Colors.white : Colors.black,
                ),
              ),
            ),

            const SizedBox(height: 15),

            // ================= SEARCH =================
            TextField(
              decoration: InputDecoration(
                hintText: "Search...",
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor:
                isDark ? Colors.grey.shade800 : Colors.grey.shade100,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 15),

            // ================= TABS =================
            Row(
              children: [
                _tab("Channels"),
                _tab("DMs"),
                _tab("Voice"),
              ],
            ),

            const SizedBox(height: 15),

            // ================= CONTENT =================
            Expanded(
              child: selectedTab == "Channels"
                  ? _channelsUI()
                  : selectedTab == "DMs"
                  ? _dmUI()
                  : _voiceUI(),
            ),
          ],
        ),
      ),
    );
  }

  // ================= TAB =================
  Widget _tab(String title) {
    final isSelected = selectedTab == title;

    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => selectedTab = title),
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 4),
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: isSelected
                ? const Color(0xFF4F46E5)
                : Colors.grey.withOpacity(0.2),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Center(
            child: Text(
              title,
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.grey,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ================= CHANNEL UI =================
  Widget _channelsUI() {
    return ListView(
      children: channels.map((c) {
        return GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) =>
                    ChannelChatScreen(channelName: c["name"] as String),
              ),
            );
          },
          child: Container(
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.grey.withOpacity(0.08),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              children: [
                const CircleAvatar(child: Icon(Icons.tag)),

                const SizedBox(width: 10),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(c["name"] as String,
                          style:
                          const TextStyle(fontWeight: FontWeight.bold)),
                      Text(c["last"] as String,
                          style: const TextStyle(color: Colors.grey)),
                    ],
                  ),
                ),

                if ((c["unread"] as int) > 0)
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      "${c["unread"]}",
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  // ================= DM UI =================
  Widget _dmUI() {
    return ListView(
      children: dms.map((d) {
        return ListTile(
          leading: Stack(
            children: [
              const CircleAvatar(child: Icon(Icons.person)),
              if (d["online"] == true)
                const Positioned(
                  bottom: 0,
                  right: 0,
                  child: CircleAvatar(
                    radius: 5,
                    backgroundColor: Colors.green,
                  ),
                ),
            ],
          ),
          title: Text(d["name"] as String),
          subtitle: Text(d["msg"] as String),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) =>
                    DMChatScreen(userName: d["name"] as String),
              ),
            );
          },
        );
      }).toList(),
    );
  }

  // ================= VOICE UI =================
  Widget _voiceUI() {
    return ListView(
      children: calls.map((c) {
        return Container(
          margin: const EdgeInsets.only(bottom: 10),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.grey.withOpacity(0.08),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Row(
            children: [
              const Icon(Icons.mic),

              const SizedBox(width: 10),

              Expanded(
                child: Text(c["name"] as String),
              ),

              Text("${c["members"]} online"),

              const SizedBox(width: 10),

              ElevatedButton(
                child: const Text("Join"),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          VoiceCallScreen(roomName: c["name"] as String),
                    ),
                  );
                },
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}