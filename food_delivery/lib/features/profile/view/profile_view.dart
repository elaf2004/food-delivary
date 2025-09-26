import 'package:flutter/material.dart';
import 'package:food_delivery/core/shared/auth.dart';
import 'package:food_delivery/features/profile/view/settings_page.dart';

class ProfileSettingsPage extends StatelessWidget {
  const ProfileSettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 20),
            const Column(
              children: [
                CircleAvatar(
                  radius: 45,
                  backgroundImage: NetworkImage(
                    "https://i.pravatar.cc/300", // صورة مؤقتة
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  "Albert Stevano Bajefski",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Text(
                  "Albertstevano@gmail.com",
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),
            const Divider(),

            // Profile Section
            _buildSectionTitle("Profile"),
            _buildListTile(context, Icons.person, "Personal Data"),
            _buildListTile(context, Icons.settings, "Settings",
                page: const SettingsPage()),
            _buildListTile(context, Icons.credit_card, "Extra Card"),

            const Divider(),

            // Support Section
            _buildSectionTitle("Support"),
            _buildListTile(context, Icons.help_outline, "Help Center"),
            _buildListTile(context, Icons.delete_outline, "Request Account Deletion"),
            _buildListTile(context, Icons.person_add_alt_1, "Add another account"),

            const Spacer(),

            // Sign Out Button
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: ElevatedButton.icon(
                onPressed: () {
                  removeToken().then((_) {
                    Navigator.pushReplacementNamed(context, '/login');
                  });
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.redAccent,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                icon: const Icon(Icons.logout),
                label: const Text("Sign Out"),
              ),
            )
          ],
        ),
      ),
    );
  }

  // Helper widget for list tiles
  static Widget _buildListTile(BuildContext context, IconData icon, String title,
      {Widget? page}) {
    return ListTile(
      leading: Icon(icon, color: Colors.black),
      title: Text(title),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: () {
        if (page != null) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => page),
          );
        }
      },
    );
  }

  // Section title
  static Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: Colors.grey,
        ),
      ),
    );
  }
}
