import 'package:flutter/material.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  // Toggle states
  bool _enableNotifications = true;
  bool _classReminders = true;
  bool _paymentReminders = false;
  bool _isDarkMode = false;

  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: const Text(
            'Log Out',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          content: const Text('Are you sure you want to log out?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
            ),
            TextButton(
              onPressed: () {
                // Add your logout logic here
                Navigator.pop(context);
              },
              child: const Text(
                'Log Out',
                style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primaryBlue = Colors.blue.shade700;

    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FC),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          children: [
            // --- 1. Header ---
            const Text(
              'Settings',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1A1D1E),
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Manage your account and preferences',
              style: TextStyle(fontSize: 14, color: Colors.grey),
            ),
            const SizedBox(height: 30),

            // --- 2. Profile Section ---
            _buildProfileCard(primaryBlue),
            const SizedBox(height: 25),

            // --- 3. Account Section ---
            _buildSectionHeader('Account'),
            _buildCardGroup([
              _buildListTile(Icons.person_outline, 'Personal Information', primaryBlue),
              _buildListTile(Icons.lock_outline, 'Change Password', primaryBlue),
            ]),
            const SizedBox(height: 25),

            // --- 4. Notification Section ---
            _buildSectionHeader('Notifications'),
            _buildCardGroup([
              _buildToggleTile('Enable Notifications', _enableNotifications, (val) {
                setState(() => _enableNotifications = val);
              }, primaryBlue),
              _buildToggleTile('Class Reminders', _classReminders, (val) {
                setState(() => _classReminders = val);
              }, primaryBlue),
              _buildToggleTile('Payment Reminders', _paymentReminders, (val) {
                setState(() => _paymentReminders = val);
              }, primaryBlue),
            ]),
            const SizedBox(height: 25),

            // --- 5. Appearance Section ---
            _buildSectionHeader('Appearance'),
            _buildCardGroup([
              _buildToggleTile('Dark Mode', _isDarkMode, (val) {
                setState(() => _isDarkMode = val);
              }, primaryBlue),
              _buildListTile(Icons.language_rounded, 'Language', primaryBlue, trailingText: 'English'),
            ]),
            const SizedBox(height: 25),

            // --- 6. Help & Support Section ---
            _buildSectionHeader('Help & Support'),
            _buildCardGroup([
              _buildListTile(Icons.help_outline_rounded, 'Help Center', primaryBlue),
              _buildListTile(Icons.info_outline_rounded, 'About App', primaryBlue),
              _buildListTile(Icons.headset_mic_outlined, 'Contact Support', primaryBlue),
            ]),
            const SizedBox(height: 35),

            // --- 7. Logout Section ---
            SizedBox(
              width: double.infinity,
              height: 56,
              child: OutlinedButton(
                onPressed: _showLogoutDialog,
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Colors.redAccent, width: 1.5),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
                child: const Text(
                  'Log Out',
                  style: TextStyle(
                    color: Colors.redAccent,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 12),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Color(0xFF1A1D1E),
        ),
      ),
    );
  }

  Widget _buildProfileCard(Color primaryBlue) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 15,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(2),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: primaryBlue.withOpacity(0.1), width: 2),
            ),
            child: CircleAvatar(
              radius: 30,
              backgroundColor: Colors.blue.shade50,
              child: Icon(Icons.person, size: 35, color: primaryBlue),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  'Mujahid',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Text(
                  'Student',
                  style: TextStyle(color: Colors.grey, fontSize: 14),
                ),
              ],
            ),
          ),
          Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey.shade400),
        ],
      ),
    );
  }

  Widget _buildCardGroup(List<Widget> children) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(children: children),
    );
  }

  Widget _buildListTile(IconData icon, String title, Color primaryColor, {String? trailingText}) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: primaryColor.withOpacity(0.08),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: primaryColor, size: 20),
      ),
      title: Text(
        title,
        style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (trailingText != null)
            Text(
              trailingText,
              style: const TextStyle(color: Colors.grey, fontSize: 14),
            ),
          const SizedBox(width: 8),
          Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey.shade400),
        ],
      ),
      onTap: () {},
    );
  }

  Widget _buildToggleTile(String title, bool value, Function(bool) onChanged, Color primaryColor) {
    return ListTile(
      contentPadding: const EdgeInsets.only(left: 16, right: 8),
      title: Text(
        title,
        style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
      ),
      trailing: Switch.adaptive(
        value: value,
        activeColor: primaryColor,
        onChanged: onChanged,
      ),
    );
  }
}
