import 'package:flutter/material.dart';
import 'dashboard_page.dart';
import 'search_page.dart';
import 'find_tutor_page.dart';
import 'user_profile_page.dart';
import 'tutor_model.dart';

class MainNavigation extends StatefulWidget {
  final User user;
  const MainNavigation({super.key, required this.user});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _selectedIndex = 0;
  String? _selectedCategory;

  void _onCategorySelected(String category) {
    setState(() {
      _selectedCategory = category;
      _selectedIndex = 1; // Switch to Search tab
    });
  }

  void _goToDashboard() {
    setState(() {
      _selectedIndex = 0;
      _selectedCategory = null;
    });
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
      if (index != 1) {
        _selectedCategory = null;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final List<Widget> pages = [
      DashboardPage(
        user: widget.user,
        onCategorySelected: _onCategorySelected,
      ),
      SearchPage(
        user: widget.user,
        initialSubject: _selectedCategory,
        onBack: _goToDashboard,
        key: ValueKey(_selectedCategory ?? 'default'),
      ),
      FindTutorPage(user: widget.user, onBack: _goToDashboard),
      UserProfilePage(user: widget.user, onBack: _goToDashboard),
    ];

    return Scaffold(
      body: IndexedStack(index: _selectedIndex, children: pages),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
        backgroundColor: colorScheme.surface,
        selectedItemColor: colorScheme.primary,
        unselectedItemColor: theme.hintColor,
        elevation: 8,
        selectedLabelStyle: const TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
        unselectedLabelStyle: const TextStyle(
          fontWeight: FontWeight.w500,
          fontSize: 12,
        ),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.grid_view_rounded),
            label: 'Dashboard',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_search_rounded),
            label: 'Find Tutor',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline_rounded),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
