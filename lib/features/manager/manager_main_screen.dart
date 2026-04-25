import 'package:flutter/material.dart';

class ManagerMainScreen extends StatelessWidget {
  const ManagerMainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Manager Dashboard"),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_none),
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            // ================= TOP CARDS =================
            Row(
              children: [

                _buildCard(
                  context,
                  title: "Team Performance",
                  value: "87%",
                  icon: Icons.trending_up,
                  color: Colors.green,
                ),

                _buildCard(
                  context,
                  title: "Active Employees",
                  value: "6",
                  icon: Icons.people,
                  color: Colors.blue,
                ),
              ],
            ),

            const SizedBox(height: 10),

            Row(
              children: [

                _buildCard(
                  context,
                  title: "Tasks Done",
                  value: "42",
                  icon: Icons.check_circle,
                  color: Colors.orange,
                ),

                _buildCard(
                  context,
                  title: "Alerts",
                  value: "2",
                  icon: Icons.warning,
                  color: Colors.red,
                ),
              ],
            ),

            const SizedBox(height: 20),

            // ================= TEAM OVERVIEW =================
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Team Overview",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 10),

            Expanded(
              child: ListView(
                children: const [

                  _teamTile("Alex Johnson", "Active", Colors.green),
                  _teamTile("Sara Chen", "Active", Colors.green),
                  _teamTile("Mike Torres", "On Break", Colors.orange),
                  _teamTile("Emily Davis", "Idle", Colors.red),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ================= CARD =================
  Widget _buildCard(
      BuildContext context, {
        required String title,
        required String value,
        required IconData icon,
        required Color color,
      }) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.all(6),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Column(
          children: [
            Icon(icon, color: color),
            const SizedBox(height: 10),
            Text(
              value,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(title),
          ],
        ),
      ),
    );
  }
}

// ================= TEAM TILE =================
class _teamTile extends StatelessWidget {
  final String name;
  final String status;
  final Color color;

  const _teamTile(this.name, this.status, this.color);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(name),
          Row(
            children: [
              Icon(Icons.circle, size: 10, color: color),
              const SizedBox(width: 6),
              Text(status),
            ],
          ),
        ],
      ),
    );
  }
}