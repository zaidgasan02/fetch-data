import 'package:flutter/material.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F5FA),
      appBar: AppBar(
        backgroundColor: const Color(0xFF4B0082),
        title: const Text(
          "My Profile",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: SingleChildScrollView(
            child: Column(
              children: [
                CircleAvatar(
                  radius: 50,
                  backgroundColor: const Color(0xFF4B0082),
                  child: const CircleAvatar(
                    radius: 47,
                    backgroundImage: AssetImage("assets/images/profile.png"),
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  "Zaid Abu Alhija",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF4B0082),
                  ),
                ),
                const Text(
                  "zaidabualhija@gmail.com",
                  style: TextStyle(color: Colors.grey),
                ),
                const SizedBox(height: 24),

                _buildSectionTitle("My Account"),
                _buildTile(Icons.person_outline, "Edit Profile"),
                _buildTile(Icons.lock_outline, "Change Password"),

                const SizedBox(height: 16),

                // قسم الإشعارات
                _buildSectionTitle("Notifications"),
                _buildTile(Icons.notifications_none, "Push Notifications"),
                _buildTile(Icons.email_outlined, "Email Notifications"),

                const SizedBox(height: 16),

                // قسم المزيد
                _buildSectionTitle("More"),
                _buildTile(Icons.help_outline, "Help Center"),
                _buildTile(Icons.info_outline, "About App"),
                ListTile(
                  leading: const Icon(Icons.logout, color: Colors.red),
                  title: const Text(
                    "Log Out",
                    style: TextStyle(color: Colors.red, fontSize: 16),
                  ),
                  onTap: () {
                  
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Text(
        title,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 16,
          color: Color(0xFF4B0082),
        ),
      ),
    );
  }

  Widget _buildTile(IconData icon, String title) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 4),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: Icon(icon, color: const Color(0xFF4B0082)),
        title: Text(
          title,
          style: const TextStyle(color: Colors.black87, fontSize: 15),
        ),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 16,
          color: Colors.grey,
        ),
        onTap: () {},
      ),
    );
  }
}
