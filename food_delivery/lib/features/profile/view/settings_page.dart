import 'package:flutter/material.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool pushNotification = false;
  bool location = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Settings",
          style: TextStyle(color: Colors.black),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      body: ListView(
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Text(
              "PROFILE",
              style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold),
            ),
          ),

          // Push Notification
          SwitchListTile(
            title: const Text("Push Notification"),
            value: pushNotification,
            onChanged: (val) {
              setState(() => pushNotification = val);
            },
            activeColor: Colors.orange,
          ),

          // Location
          SwitchListTile(
            title: const Text("Location"),
            value: location,
            onChanged: (val) {
              setState(() => location = val);
            },
            activeColor: Colors.orange,
          ),

          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Text(
              "OTHER",
              style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold),
            ),
          ),

          // Language
          ListTile(
            title: const Text("Language"),
            trailing: const Text(
              "English",
              style: TextStyle(color: Colors.black54),
            ),
            onTap: () {
              // TODO: Navigate to Language Page
            },
          ),

          // About Ticketis
          ListTile(
            title: const Text("About Ticketis"),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              // TODO: Navigate to About Page
            },
          ),

          // Privacy Policy
          ListTile(
            title: const Text("Privacy Policy"),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              // TODO: Navigate to Privacy Policy Page
            },
          ),

          // Terms and Conditions
          ListTile(
            title: const Text("Terms and Conditions"),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              // TODO: Navigate to Terms Page
            },
          ),
        ],
      ),
    );
  }
}
