import 'package:flutter/material.dart';
import 'tutor_model.dart';
import 'tutor_profile_page.dart';
import 'user_profile_page.dart';
import 'resource_detail_page.dart';
import 'assignment_detail_page.dart';
import 'video_player_page.dart';
import 'notification_page.dart';

class DashboardPage extends StatefulWidget {
  final User user;
  final Function(String)? onCategorySelected;
  const DashboardPage({super.key, required this.user, this.onCategorySelected});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  final List<Map<String, dynamic>> categories = [
    {
      'name': 'Bahasa Malaysia',
      'icon': Icons.translate_rounded,
      'color': Colors.pinkAccent,
    },
    {
      'name': 'English',
      'icon': Icons.menu_book_rounded,
      'color': Colors.orangeAccent,
    },
    {
      'name': 'Mathematics',
      'icon': Icons.functions_rounded,
      'color': Colors.blue,
    },
    {'name': 'Science', 'icon': Icons.biotech_rounded, 'color': Colors.teal},
    {
      'name': 'Sejarah',
      'icon': Icons.history_edu_rounded,
      'color': Colors.brown,
    },
    {'name': 'Geography', 'icon': Icons.public_rounded, 'color': Colors.green},
  ];

  // Updated Recent Resources to include Science, Geo, and Bahasa Malaysia
  final List<Map<String, dynamic>> combinedResources = [
    {
      'title': 'Science_Experiment.mp4',
      'type': 'Video',
      'time': '1h ago',
      'thumbnail':
          'https://images.unsplash.com/photo-1532094349884-543bc11b234d?w=400&h=250&fit=crop',
    },
    {
      'title': 'Geo_Bab3_Climate.pdf',
      'type': 'PDF',
      'time': '3h ago',
      'image':
          'https://images.unsplash.com/photo-1521295121783-8a321d551ad2?w=400&h=250&fit=crop',
    },
    {
      'title': 'Bahasa Malaysia_Karangan_Tips.pdf',
      'type': 'PDF',
      'time': '5h ago',
      'image':
          'https://images.unsplash.com/photo-1456513080510-7bf3a84b82f8?w=400&h=250&fit=crop',
    },
    {
      'title': 'Mathematics_Quiz_Set1.pdf',
      'type': 'PDF',
      'time': '1d ago',
      'image':
          'https://images.unsplash.com/photo-1509228468518-180dd4864904?w=400&h=250&fit=crop',
    },
  ];

  final List<Map<String, dynamic>> assignments = [
    {
      'title': 'Bahasa Malaysia Karangan: Sekolah Saya',
      'status': 'Pending',
      'due': 'Tomorrow',
    },
    {'title': 'Science: Cell Structure', 'status': 'Done', 'due': 'Completed'},
    {
      'title': 'Mathematics: Algebra Basics',
      'status': 'Pending',
      'due': 'Friday',
    },
  ];

  void _onCategoryTapped(String name) {
    if (widget.onCategorySelected != null) {
      widget.onCategorySelected!(name);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FC),
      appBar: AppBar(
        title: const Text('Learnify'),
        centerTitle: false,
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none_rounded),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const NotificationPage(),
                ),
              );
            },
          ),
          Padding(
            padding: const EdgeInsets.only(right: 16, left: 8),
            child: InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => UserProfilePage(user: widget.user),
                  ),
                );
              },
              child: CircleAvatar(
                radius: 18,
                backgroundImage: NetworkImage(widget.user.profileImage),
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildWelcomeHeader(),
            const SectionTitle(title: 'Quick Access'),
            _buildCategoryList(),
            const SectionTitle(title: 'Recent Resources'),
            _buildCombinedResources(),
            const SectionTitle(title: 'Pending Assignments'),
            _buildAssignments(),
            const SectionTitle(title: 'Top Rated Tutors'),
            _buildTutorList(),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildWelcomeHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Hi, ${widget.user.name}!',
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w900,
              color: Colors.black87,
            ),
          ),
          Text(
            'Ready to master a new skill today?',
            style: TextStyle(
              color: Colors.blue.shade700,
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryList() {
    return SizedBox(
      height: 110,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final cat = categories[index];
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.blue.withValues(alpha: 0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Material(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                child: InkWell(
                  onTap: () => _onCategoryTapped(cat['name']),
                  borderRadius: BorderRadius.circular(20),
                  child: Container(
                    width: 90,
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: Colors.blue.withValues(alpha: 0.1),
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(cat['icon'], color: cat['color'], size: 28),
                        const SizedBox(height: 6),
                        Text(
                          cat['name'],
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildCombinedResources() {
    return SizedBox(
      height: 120,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        itemCount: combinedResources.length,
        itemBuilder: (context, index) {
          final resource = combinedResources[index];
          return _buildStandardResourceCard(resource);
        },
      ),
    );
  }

  Widget _buildStandardResourceCard(Map<String, dynamic> upload) {
    final isVideo = upload['type'] == 'Video';
    final imageUrl = isVideo ? upload['thumbnail'] : upload['image'];

    return Container(
      width: 240,
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 10,
          ),
        ],
        border: Border.all(color: Colors.blue.withValues(alpha: 0.05)),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () {
            if (isVideo) {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => VideoPlayerPage(
                    title: upload['title']!,
                    thumbnailUrl: upload['thumbnail'],
                  ),
                ),
              );
            } else {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ResourceDetailPage(
                    title: upload['title']!,
                    imageUrl: upload['image'],
                    type: upload['type'],
                    user: widget.user,
                  ),
                ),
              );
            }
          },
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                if (imageUrl != null)
                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      image: DecorationImage(
                        image: NetworkImage(imageUrl),
                        fit: BoxFit.cover,
                      ),
                    ),
                    child: isVideo
                        ? Container(
                            decoration: BoxDecoration(
                              color: Colors.black.withValues(alpha: 0.3),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(
                              Icons.play_arrow_rounded,
                              color: Colors.white,
                              size: 30,
                            ),
                          )
                        : null,
                  )
                else
                  CircleAvatar(
                    radius: 25,
                    backgroundColor: Colors.blue.shade50,
                    child: Icon(
                      upload['type'] == 'PDF'
                          ? Icons.description_rounded
                          : Icons.play_arrow_rounded,
                      color: Colors.blue.shade700,
                      size: 20,
                    ),
                  ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        upload['title']!,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        upload['time'] ?? 'Recently',
                        style: const TextStyle(fontSize: 10),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAssignments() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Column(
        children: assignments.map((assignment) {
          final bool isDone = assignment['status'] == 'Done';
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            elevation: 1,
            shadowColor: Colors.blue.withValues(alpha: 0.05),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: BorderSide(color: Colors.blue.withValues(alpha: 0.05)),
            ),
            child: ListTile(
              leading: Icon(
                isDone
                    ? Icons.check_circle_rounded
                    : Icons.pending_actions_rounded,
                color: isDone ? Colors.green : Colors.orange,
                size: 28,
              ),
              title: Text(
                assignment['title'],
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  decoration: isDone ? TextDecoration.lineThrough : null,
                ),
              ),
              subtitle: Text(
                '${assignment['due']} • ${assignment['status']}',
                style: const TextStyle(fontSize: 12),
              ),
              trailing: const Icon(
                Icons.chevron_right_rounded,
                color: Colors.grey,
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => AssignmentDetailPage(
                      title: assignment['title'],
                      status: assignment['status'],
                      due: assignment['due'],
                    ),
                  ),
                );
              },
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildTutorList() {
    return SizedBox(
      height: 250,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        itemCount: dummyTutors.length,
        itemBuilder: (context, index) {
          final tutor = dummyTutors[index];
          return Container(
            width: 180,
            margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
            child: Card(
              clipBehavior: Clip.antiAlias,
              elevation: 3,
              shadowColor: Colors.black12,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          TutorProfilePage(tutor: tutor, user: widget.user),
                    ),
                  );
                },
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Image.network(
                        tutor.imageUrl,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            tutor.name,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                            maxLines: 1,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            tutor.subject,
                            style: TextStyle(
                              color: Colors.blue.shade700,
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class SectionTitle extends StatelessWidget {
  final String title;
  const SectionTitle({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 28, 20, 16),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 19,
          fontWeight: FontWeight.w900,
          color: Colors.black87,
          letterSpacing: -0.5,
        ),
      ),
    );
  }
}
