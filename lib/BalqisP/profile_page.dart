import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../MishaPart/login_page.dart';
import 'main.dart';
import 'widgets.dart';
import 'package:intl/intl.dart';

class ProfilePage extends StatefulWidget {
  final String userName;
  final String userEmail;
  final String userPhone;
  final String userDate;

  const ProfilePage({
    super.key,
    this.userName = "Learnify User",
    this.userEmail = "user@learnify.com",
    this.userPhone = "+5999-771-7171",
    this.userDate = "Not Available",
  });

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  String profileImageUrl = 'https://images.unsplash.com/photo-1531123897727-8f129e16fd3c?q=80&w=1000';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primaryColor = theme.colorScheme.primary;
    bool isDark = theme.brightness == Brightness.dark;

    return SingleChildScrollView(
      child: Column(
        children: [
          Stack(
            alignment: Alignment.center,
            clipBehavior: Clip.none,
            children: [
              Container(
                height: 120,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: isDark ? theme.cardColor : theme.colorScheme.secondaryContainer,
                ),
              ),
              Positioned(
                top: 40,
                child: Column(
                  children: [
                    _buildAvatar(false),
                    const SizedBox(height: 10),
                    Text(
                      widget.userName,
                      style: TextStyle(
                        fontSize: 24, 
                        fontWeight: FontWeight.bold,
                        color: isDark ? Colors.white : Colors.black,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 100),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30.0),
            child: Column(
              children: [
                _buildInfoRow("Phone", widget.userPhone),
                const SizedBox(height: 15),
                _buildInfoRow("Mail", widget.userEmail),
                const SizedBox(height: 15),
                _buildInfoRow("Date Registered", widget.userDate),
              ],
            ),
          ),

          const SizedBox(height: 20),
          const Divider(),

          _buildListTile(
            icon: Icons.dark_mode_outlined,
            title: "Dark mode",
            trailing: Switch(
              value: isDark,
              onChanged: (val) {
                MyApp.of(context).toggleTheme(val);
              },
              activeColor: primaryColor,
            ),
          ),
          _buildListTile(
            icon: Icons.person_outline, 
            title: "Profile details",
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => DetailPage(
                title: "Profile Details", 
                content: "Name: ${widget.userName}\nEmail: ${widget.userEmail}\nPhone: ${widget.userPhone}\nRegistered: ${widget.userDate}"
              )));
            },
          ),
          
          _buildListTile(
            icon: Icons.logout,
            title: "Log out",
            color: Colors.red,
            onTap: () => _showLogoutDialog(context),
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _buildAvatar(bool dragging) {
    return DesignedAvatar(
      radius: 60,
      showBadge: true,
      imageUrl: profileImageUrl,
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 16)),
        Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
      ],
    );
  }

  Widget _buildListTile({
    required IconData icon,
    required String title,
    Widget? trailing,
    Color? color,
    VoidCallback? onTap,
  }) {
    final theme = Theme.of(context);
    bool isDark = theme.brightness == Brightness.dark;
    final defaultColor = isDark ? Colors.white70 : Colors.black87;
    
    return ListTile(
      leading: Icon(icon, color: color ?? defaultColor, size: 26),
      title: Text(title, style: TextStyle(fontSize: 16, color: color ?? (isDark ? Colors.white : Colors.black87))),
      trailing: trailing ?? const Icon(Icons.chevron_right, size: 18, color: Colors.grey),
      onTap: onTap,
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Log Out"),
        content: const Text("Are you sure you want to exit?"),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
          TextButton(
            onPressed: () async {
              await FirebaseAuth.instance.signOut();
              if (context.mounted) {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginPage()),
                  (route) => false,
                );
              }
            },
            child: const Text("Log Out", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
