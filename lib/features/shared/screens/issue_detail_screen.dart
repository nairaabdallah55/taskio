import 'package:flutter/material.dart';

class IssueDetailScreen extends StatefulWidget {
  final String title;

  const IssueDetailScreen({super.key, required this.title});

  @override
  State<IssueDetailScreen> createState() => _IssueDetailScreenState();
}

class _IssueDetailScreenState extends State<IssueDetailScreen> {
  bool isPaused = true;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: const Color(0xFF4F46E5),
      ),

      body: Column(
        children: [

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  // ================= HEADER =================
                  Row(
                    children: const [
                      _Tag(text: "High", color: Colors.red),
                      SizedBox(width: 8),
                      _Tag(text: "In Progress", color: Colors.orange),
                    ],
                  ),

                  const SizedBox(height: 10),

                  const Text(
                    "Fix login API timeout",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 6),

                  const Text(
                    "Auth Service · Due Today",
                    style: TextStyle(color: Colors.grey),
                  ),

                  const SizedBox(height: 20),

                  // ================= TIME TRACKING (UPDATED) =================
                  // ================= TIME TRACKING (FIXED) =================
                  // ================= TIME TRACKING (FIXED) =================
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: _boxDecoration(isDark),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        const Text(
                          "Time Tracking",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 9),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              "2h 36m spent",
                              style: TextStyle(fontWeight: FontWeight.w500),
                            ),


                            GestureDetector(
                              onTap: () {
                                setState(() {
                                  isPaused = !isPaused;
                                });
                              },
                              child: Text(
                                isPaused ? "Pause" : "Resume",
                                style: TextStyle(
                                  color: isPaused ? Colors.red : Colors.blue,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 6),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: const [
                            SizedBox(),
                            Text("4h estimate"),
                          ],
                        ),

                        const SizedBox(height: 6),

                        const LinearProgressIndicator(value: 0.65),

                        const SizedBox(height: 6),

                        const Align(
                          alignment: Alignment.centerRight,
                          child: Text("65% of estimate used"),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

// ================= TAGS (BACK ABOVE DESCRIPTION) =================
                  Wrap(
                    spacing: 8,
                    children: const [
                      _Tag(text: "#backend", color: Colors.blue),
                      _Tag(text: "#performance", color: Colors.green),
                      _Tag(text: "#urgent", color: Colors.red),
                    ],
                  ),

                  const SizedBox(height: 20),

// ================= DESCRIPTION =================
                  _SectionTitle("Description"),

                  // ================= DESCRIPTION (IN CONTAINER) =================
                  _SectionTitle("Description"),

                  const SizedBox(height: 8),

                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: _boxDecoration(isDark),
                    child: const Text(
                      "The login API endpoint is timing out after 30 seconds when there are more than 100 concurrent users.\n\n"
                          "We need to optimize database queries and add connection pooling.\n\n"
                          "Steps to reproduce:\n"
                          "1. Run load test\n"
                          "2. Monitor API response\n"
                          "3. Notice timeout\n\n"
                          "Expected: completes within 3 seconds.",
                    ),
                  ),

                  const SizedBox(height: 20),

                  const _SectionTitle("Comments (4)"),

                  const SizedBox(height: 10),

                  const _Comment(
                    name: "Alex Johnson",
                    time: "2h ago",
                    text: "N+1 query issue in auth middleware.",
                  ),

                  const _Comment(
                    name: "Sara Chen",
                    time: "1h ago",
                    text: "Same issue in session handler.",
                  ),

                ],
              ),
            ),
          ),

          // ================= COMMENT INPUT FIXED =================
          SafeArea(
            child: Container(
              padding: const EdgeInsets.all(10),
              child: Row(
                children: [
                  const Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: "Write a comment...",
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: const BoxDecoration(
                      color: Color(0xFF4F46E5),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.send, color: Colors.white),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  static BoxDecoration _boxDecoration(bool isDark) {
    return BoxDecoration(
      color: isDark ? Colors.grey.shade900 : Colors.grey.shade100,
      borderRadius: BorderRadius.circular(12),
    );
  }
}

// ===== WIDGETS (same as yours) =====

class _SectionTitle extends StatelessWidget {
  final String text;
  const _SectionTitle(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
    );
  }
}

class _Tag extends StatelessWidget {
  final String text;
  final Color color;

  const _Tag({required this.text, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        text,
        style: TextStyle(color: color, fontWeight: FontWeight.w600),
      ),
    );
  }
}

class _Comment extends StatelessWidget {
  final String name;
  final String time;
  final String text;

  const _Comment({
    required this.name,
    required this.time,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
              Text(time, style: const TextStyle(fontSize: 12)),
            ],
          ),
          const SizedBox(height: 6),
          Text(text),
        ],
      ),
    );
  }
}