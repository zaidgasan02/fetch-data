import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

Future<void> logout(BuildContext context) async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.clear();
  Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);
}

class _ProfilePageState extends State<ProfilePage> {
  final user = FirebaseAuth.instance.currentUser;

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

                /// Name from Firebase
                Text(
                  user?.displayName ?? 'No Name',
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF4B0082),
                  ),
                ),

                /// Email from Firebase
                Text(
                  user?.email ?? 'No Email',
                  style: const TextStyle(color: Colors.grey),
                ),

                const SizedBox(height: 24),

                _buildSectionTitle("My Account"),
                _buildTile(Icons.person_outline, "Edit Profile"),
                _buildTile(Icons.lock_outline, "Change Password"),

                const SizedBox(height: 16),

                _buildSectionTitle("Notifications"),
                _buildTile(Icons.notifications_none, "Push Notifications"),
                _buildTile(Icons.email_outlined, "Email Notifications"),

                const SizedBox(height: 16),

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
                    logout(context);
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
