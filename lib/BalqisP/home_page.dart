import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'profile_page.dart';
import 'widgets.dart';
import 'chat_forum_page.dart';
import 'search_page.dart';
import 'settings_page.dart';
import 'auth_service.dart';
import 'dart:async';
import 'package:intl/intl.dart';

class MainNavigation extends StatefulWidget {
  final String? userName;
  final String? userEmail;
  final String? userPhone;
  final String? userLevel;

  const MainNavigation({
    super.key,
    this.userName,
    this.userEmail,
    this.userPhone,
    this.userLevel,
  });

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _selectedIndex = 0;
  String _name = "Student User";
  String _email = "";
  String _phone = "";
  String _level = "Form 5";
  String _registrationDate = "Unknown";
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    try {
      User? user = FirebaseAuth.instance.currentUser;
      if (user == null) {
        if (mounted) setState(() => _isLoading = false);
        return;
      }

      if (user.metadata.creationTime != null) {
        _registrationDate = DateFormat('dd MMMM yyyy').format(user.metadata.creationTime!);
      }

      if (widget.userName != null) {
        setState(() {
          _name = widget.userName!;
          _email = widget.userEmail ?? user.email ?? "";
          _phone = widget.userPhone ?? "";
          _level = widget.userLevel ?? "Form 5";
          _isLoading = false;
        });
        return;
      }

      DocumentSnapshot doc = await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .get()
          .timeout(const Duration(seconds: 10));
      
      if (mounted) {
        if (doc.exists) {
          Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
          setState(() {
            _name = data['name'] ?? user.displayName ?? "Student User";
            _email = data['email'] ?? user.email ?? "";
            _phone = data['phone'] ?? "";
            _level = data['level'] ?? "Form 5";
            
            if (data['createdAt'] != null && data['createdAt'] is Timestamp) {
              DateTime dt = (data['createdAt'] as Timestamp).toDate();
              _registrationDate = DateFormat('dd MMMM yyyy').format(dt);
            }
            
            _isLoading = false;
          });
        } else {
          setState(() {
            _name = user.displayName ?? "Learnify User";
            _email = user.email ?? "";
            _isLoading = false;
          });
        }
      }
    } catch (e) {
      debugPrint("MainNavigation: Error loading user data: $e");
      if (mounted) {
        setState(() {
          _isLoading = false;
          User? user = FirebaseAuth.instance.currentUser;
          if (user != null) {
            _name = user.displayName ?? "User";
            _email = user.email ?? "";
          }
        });
      }
    }
  }

  void _onItemTapped(int index) {
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primaryColor = theme.colorScheme.primary;
    bool isDark = theme.brightness == Brightness.dark;

    if (_isLoading) {
      return Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircularProgressIndicator(color: primaryColor),
              const SizedBox(height: 16),
              const Text("Loading your workspace..."),
            ],
          ),
        ),
      );
    }

    final List<Widget> pages = [
      HomeDashboardContent(userName: _name, userLevel: _level),
      const SearchPage(),
      const SettingsPage(),
      ProfilePage(
        userName: _name,
        userEmail: _email,
        userPhone: _phone,
        userDate: _registrationDate,
      ),
    ];

    return Scaffold(
      drawer: Drawer(
        child: Column(
          children: [
            UserAccountsDrawerHeader(
              decoration: BoxDecoration(
                color: primaryColor,
                gradient: LinearGradient(
                  colors: [primaryColor, primaryColor.withOpacity(0.8)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              currentAccountPicture: const DesignedAvatar(
                radius: 40, 
                showBadge: true, 
                imageUrl: 'https://images.unsplash.com/photo-1531123897727-8f129e16fd3c?q=80&w=1000',
              ),
              accountName: Text(_name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
              accountEmail: Text(_email, style: const TextStyle(color: Colors.white70)),
            ),
            _buildDrawerTile(context, Icons.payment, "Payment", "Payment History and Invoices"),
            _buildDrawerTile(context, Icons.forum_outlined, "Chat Forum", "Join discussions", onTap: () {
              Navigator.pop(context);
              Navigator.push(context, MaterialPageRoute(builder: (context) => const ChatForumPage()));
            }),
            const Divider(),
            _buildDrawerTile(context, Icons.help_outline, "Help Center", "How can we help you?"),
            const Spacer(),
            _buildDrawerTile(
              context, 
              Icons.logout_rounded, 
              "Logout", 
              "Sign out of your account",
              onTap: () async {
                await AuthService().signOut();
                if (mounted) Navigator.pop(context);
              }
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
      appBar: AppBar(
        backgroundColor: _selectedIndex == 3 ? (isDark ? theme.cardColor : theme.colorScheme.secondaryContainer) : primaryColor,
        elevation: 0,
        centerTitle: true,
        title: Text(
            _selectedIndex == 3 ? "" : (_selectedIndex == 0 ? "HOME" : (_selectedIndex == 1 ? "SEARCH" : "SETTINGS")),
            style: TextStyle(
                color: _selectedIndex == 3 ? (isDark ? Colors.white : Colors.black87) : Colors.white,
                fontWeight: FontWeight.w900,
                letterSpacing: 2.0,
                fontSize: 18
            )
        ),
        leading: Builder(
          builder: (context) => IconButton(
            icon: Icon(Icons.menu_open_rounded, color: _selectedIndex == 3 ? (isDark ? Colors.white : Colors.black87) : Colors.white),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.notifications_active_outlined,
                color: _selectedIndex == 3 ? (isDark ? Colors.white : Colors.black87) : Colors.white),
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => const DetailPage(title: "Notifications", type: "messages")));
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
        backgroundColor: isDark ? theme.cardColor : Colors.white,
        selectedItemColor: primaryColor,
        unselectedItemColor: Colors.grey,
        elevation: 10,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.dashboard_rounded), label: 'Dashboard'),
          BottomNavigationBarItem(icon: Icon(Icons.search_rounded), label: 'Search'),
          BottomNavigationBarItem(icon: Icon(Icons.settings_rounded), label: 'Settings'),
          BottomNavigationBarItem(icon: Icon(Icons.person_rounded), label: 'Profile'),
        ],
      ),
    );
  }

  Widget _buildDrawerTile(BuildContext context, IconData icon, String title, String subtitle, {VoidCallback? onTap}) {
    final theme = Theme.of(context);
    return ListTile(
      leading: Icon(icon, color: theme.colorScheme.primary),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(subtitle, style: const TextStyle(fontSize: 12)),
      onTap: onTap ?? () {
        Navigator.pop(context);
        Navigator.push(context, MaterialPageRoute(builder: (context) => DetailPage(title: title, content: subtitle)));
      },
    );
  }
}
