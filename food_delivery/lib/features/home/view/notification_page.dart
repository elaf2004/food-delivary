import 'package:flutter/material.dart';

class NotificationPage extends StatelessWidget {
  const NotificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Notification"),
        centerTitle: true,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Today Section
          const Text(
            "Today",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          _buildNotificationTile(
            icon: Icons.local_offer,
            color: Colors.red,
            title: "30% Special Discount!",
            subtitle: "Special promotion only valid today",
            time: "Recently",
          ),
          _buildNotificationTile(
            icon: Icons.delivery_dining,
            color: Colors.green,
            title: "Your Order Has Been Taken by the Driver",
            subtitle: "Recently!",
            time: "10 Jun 2023",
          ),
          _buildNotificationTile(
            icon: Icons.close,
            color: Colors.red,
            title: "Your Order Has Been Canceled",
            subtitle: "",
            time: "10 Jun 2023",
          ),

          const SizedBox(height: 20),

          // Yesterday Section
          const Text(
            "Yesterday",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          _buildNotificationTile(
            icon: Icons.local_offer,
            color: Colors.purple,
            title: "35% Special Discount!",
            subtitle: "Special promotion only valid today",
            time: "",
          ),
          _buildNotificationTile(
            icon: Icons.person,
            color: Colors.blue,
            title: "Account Setup Successful!",
            subtitle: "Special promotion only valid today",
            time: "",
          ),
          _buildNotificationTile(
            icon: Icons.local_offer,
            color: Colors.red,
            title: "Special Offer 60% Off",
            subtitle: "Special offer for new account, valid until 20 Nov 2022",
            time: "",
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationTile({
    required IconData icon,
    required Color color,
    required String title,
    required String subtitle,
    required String time,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color.withOpacity(0.1),
          child: Icon(icon, color: color),
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (subtitle.isNotEmpty)
              Text(
                subtitle,
                style: const TextStyle(fontSize: 12, color: Colors.grey),
              ),
            if (time.isNotEmpty)
              Text(
                time,
                style: const TextStyle(fontSize: 12, color: Colors.grey),
              ),
          ],
        ),
      ),
    );
  }
}
