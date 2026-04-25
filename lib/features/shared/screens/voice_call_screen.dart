import 'package:flutter/material.dart';

class VoiceCallScreen extends StatefulWidget {
  final String roomName;

  const VoiceCallScreen({super.key, required this.roomName});

  @override
  State<VoiceCallScreen> createState() => _VoiceCallScreenState();
}

class _VoiceCallScreenState extends State<VoiceCallScreen> {
  List<String> members = ["Ahmed", "Sara", "Mike", "You"];

  String activeSpeaker = "Sara";

  bool isMuted = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      // ================= APP BAR =================
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        title: Text(widget.roomName),
        centerTitle: true,
      ),

      // ================= BODY =================
      body: Column(
        children: [
          const SizedBox(height: 10),

          // ================= PARTICIPANTS =================
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: members.length,
              gridDelegate:
              const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
              ),
              itemBuilder: (context, i) {
                final member = members[i];
                final isSpeaking = member == activeSpeaker;

                return Container(
                  decoration: BoxDecoration(
                    color: Colors.grey.shade900,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color:
                      isSpeaking ? Colors.green : Colors.transparent,
                      width: 3,
                    ),
                  ),
                  child: Stack(
                    children: [
                      // AVATAR
                      Center(
                        child: CircleAvatar(
                          radius: 30,
                          child: Text(member[0]),
                        ),
                      ),

                      // NAME
                      Positioned(
                        bottom: 10,
                        left: 10,
                        child: Text(
                          member,
                          style:
                          const TextStyle(color: Colors.white),
                        ),
                      ),

                      // SPEAKING ICON
                      if (isSpeaking)
                        const Positioned(
                          top: 10,
                          right: 10,
                          child: Icon(
                            Icons.graphic_eq,
                            color: Colors.green,
                          ),
                        ),
                    ],
                  ),
                );
              },
            ),
          ),

          // ================= CONTROLS (NEW UI) =================
          Container(
            margin: const EdgeInsets.only(bottom: 20),
            padding: const EdgeInsets.symmetric(
                horizontal: 20, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.grey.shade900,
              borderRadius: BorderRadius.circular(40),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                // MIC
                _controlButton(
                  icon: isMuted ? Icons.mic_off : Icons.mic,
                  color: isMuted ? Colors.red : Colors.white,
                  onTap: () {
                    setState(() {
                      isMuted = !isMuted;
                    });
                  },
                ),

                const SizedBox(width: 20),

                // LEAVE
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    padding: const EdgeInsets.all(14),
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.call_end,
                        color: Colors.white),
                  ),
                ),

                const SizedBox(width: 20),

                // SPEAKER
                _controlButton(
                  icon: Icons.volume_up,
                  color: Colors.white,
                  onTap: () {},
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ================= CONTROL BUTTON =================
  Widget _controlButton({
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: const BoxDecoration(
          color: Colors.black,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: color),
      ),
    );
  }
}