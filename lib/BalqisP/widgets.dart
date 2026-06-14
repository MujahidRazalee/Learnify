import 'package:flutter/material.dart';
import 'attendance_page.dart';
import 'subjects_page.dart';
import 'schedule_page.dart';
import 'chat_forum_page.dart';

class DesignedAvatar extends StatelessWidget {
  final double radius;
  final bool showBadge;
  final String? imageUrl;

  const DesignedAvatar({
    super.key,
    this.radius = 35,
    this.showBadge = false,
    this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primaryColor = theme.colorScheme.primary;
    bool isDark = theme.brightness == Brightness.dark;
    
    return Stack(
      alignment: Alignment.center,
      children: [
        Container(
          height: (radius * 2) + 12,
          width: (radius * 2) + 12,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: primaryColor.withOpacity(0.2),
                blurRadius: 20,
                spreadRadius: 2,
              ),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.all(3.5),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              colors: [
                primaryColor.withOpacity(0.7),
                primaryColor,
                theme.colorScheme.tertiary,
                primaryColor.withOpacity(0.7),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Container(
            padding: const EdgeInsets.all(2.5),
            decoration: BoxDecoration(
              color: isDark ? theme.cardColor : Colors.white,
              shape: BoxShape.circle,
            ),
            child: ClipOval(
              child: imageUrl != null && imageUrl!.isNotEmpty
                ? Image.network(
                    imageUrl!, 
                    fit: BoxFit.cover, 
                    width: radius * 2, 
                    height: radius * 2,
                    errorBuilder: (context, error, stackTrace) => Icon(Icons.person, size: radius),
                  )
                : Icon(Icons.person, size: radius, color: primaryColor),
            ),
          ),
        ),
        if (showBadge)
          Positioned(
            right: 2,
            bottom: 2,
            child: Container(
              height: 18,
              width: 18,
              decoration: BoxDecoration(
                color: Colors.green,
                shape: BoxShape.circle,
                border: Border.all(color: isDark ? theme.cardColor : Colors.white, width: 2.5),
              ),
            ),
          ),
      ],
    );
  }
}

class HomeDashboardContent extends StatelessWidget {
  final String userName;
  final String userLevel;
  const HomeDashboardContent({super.key, required this.userName, required this.userLevel});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primaryColor = theme.colorScheme.primary;

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(25, 10, 25, 55),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [primaryColor, primaryColor.withOpacity(0.7)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
              borderRadius: const BorderRadius.only(bottomLeft: Radius.circular(40), bottomRight: Radius.circular(40)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("Welcome Back,", style: TextStyle(color: Colors.white70, fontSize: 16)),
                    const SizedBox(height: 6),
                    Text(userName, style: const TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold)),
                  ],
                ),
                const DesignedAvatar(radius: 35, showBadge: true),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 25),
            child: Text("Student Toolkit", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          ),
          const SizedBox(height: 15),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Column(
              children: [
                Row(
                  children: [
                    _buildToolkitCard(context, Icons.how_to_reg, "Attendance", primaryColor, onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => const AttendancePage()));
                    }),
                    _buildToolkitCard(context, Icons.book, "Subjects", primaryColor, onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => const SubjectsPage()));
                    }),
                  ],
                ),
                Row(
                  children: [
                    _buildToolkitCard(context, Icons.calendar_today, "Schedule", primaryColor, onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => const SchedulePage()));
                    }),
                    _buildToolkitCard(context, Icons.forum, "Forum", primaryColor, onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => const ChatForumPage()));
                    }),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildToolkitCard(BuildContext context, IconData icon, String label, Color color, {VoidCallback? onTap}) {
    final theme = Theme.of(context);
    bool isDark = theme.brightness == Brightness.dark;
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          height: 120,
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: isDark ? theme.cardColor : Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.04),
                blurRadius: 10,
                offset: const Offset(0, 4),
              )
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: color, size: 40),
              const SizedBox(height: 10),
              Text(label, style: TextStyle(fontWeight: FontWeight.bold, color: isDark ? Colors.white : Colors.black87)),
            ],
          ),
        ),
      ),
    );
  }
}

class DetailPage extends StatelessWidget {
  final String title;
  final String? content;
  final String? type;

  const DetailPage({super.key, required this.title, this.content, this.type});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    bool isDark = theme.brightness == Brightness.dark;
    return Scaffold(
      appBar: AppBar(
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Text(
            content ?? "Details for $title coming soon!",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16, color: isDark ? Colors.white70 : Colors.black87),
          ),
        ),
      ),
    );
  }
}

class PlaceholderPage extends StatelessWidget {
  final String title;
  const PlaceholderPage({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.hourglass_empty_rounded, size: 80, color: Colors.grey[300]),
          const SizedBox(height: 20),
          Text(title, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.grey)),
          const SizedBox(height: 10),
          const Text("Coming Soon to Learnify!", style: TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }
}
