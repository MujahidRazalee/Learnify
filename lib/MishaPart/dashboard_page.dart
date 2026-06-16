import 'package:flutter/material.dart';
import 'tutor_model.dart';
import 'tutor_profile_page.dart';
import 'user_profile_page.dart';
import 'resource_detail_page.dart';
import 'assignment_detail_page.dart';
import 'video_player_page.dart';
import '../MujaPart/notification_page.dart';
import '../BalqisP/chat_forum_page.dart';

class DashboardPage extends StatefulWidget {
  final User user;
  final Function(String)? onCategorySelected;
  const DashboardPage({super.key, required this.user, this.onCategorySelected});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  final ScrollController _resourceController = ScrollController();
  final ScrollController _assignmentController = ScrollController();
  final ScrollController _tutorController = ScrollController();

  final List<Map<String, dynamic>> categories = [
    {'name': 'Forum', 'icon': Icons.forum_rounded, 'color': Colors.blueAccent},
    {'name': 'Bahasa Malaysia', 'icon': Icons.translate_rounded, 'color': Colors.pinkAccent},
    {'name': 'English', 'icon': Icons.menu_book_rounded, 'color': Colors.orangeAccent},
    {'name': 'Mathematics', 'icon': Icons.functions_rounded, 'color': Colors.blue},
    {'name': 'Science', 'icon': Icons.biotech_rounded, 'color': Colors.teal},
    {'name': 'Sejarah', 'icon': Icons.history_edu_rounded, 'color': Colors.brown},
    {'name': 'Geography', 'icon': Icons.public_rounded, 'color': Colors.green},
  ];

  final List<Map<String, dynamic>> combinedResources = [
    {
      'title': 'Science_Experiment.mp4',
      'type': 'Video',
      'time': '1h ago',
      'thumbnail': 'https://images.unsplash.com/photo-1532094349884-543bc11b234d?w=400&h=250&fit=crop',
    },
    {
      'title': 'Geo_Bab3_Climate.pdf',
      'type': 'PDF',
      'time': '3h ago',
      'image': 'https://images.unsplash.com/photo-1521295121783-8a321d551ad2?w=400&h=250&fit=crop',
    },
    {
      'title': 'Bahasa Malaysia_Karangan_Tips.pdf',
      'type': 'PDF',
      'time': '5h ago',
      'image': 'https://images.unsplash.com/photo-1456513080510-7bf3a84b82f8?w=400&h=250&fit=crop',
    },
    {
      'title': 'Mathematics_Quiz_Set1.pdf',
      'type': 'PDF',
      'time': '1d ago',
      'image': 'https://images.unsplash.com/photo-1509228468518-180dd4864904?w=400&h=250&fit=crop',
    },
  ];

  final List<Map<String, dynamic>> assignments = [
    {'title': 'Bahasa Malaysia Karangan: Sekolah Saya', 'status': 'Pending', 'due': 'Tomorrow'},
    {'title': 'Science: Cell Structure', 'status': 'Done', 'due': 'Completed'},
    {'title': 'Mathematics: Algebra Basics', 'status': 'Pending', 'due': 'Friday'},
  ];

  @override
  void dispose() {
    _resourceController.dispose();
    _assignmentController.dispose();
    _tutorController.dispose();
    super.dispose();
  }

  void _scrollList(ScrollController controller, bool forward) {
    if (!controller.hasClients) return;
    const double scrollAmount = 300.0;
    double target = forward
        ? controller.offset + scrollAmount
        : controller.offset - scrollAmount;

    controller.animateTo(
      target.clamp(0.0, controller.position.maxScrollExtent),
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          // 1. Modern Sticky Header
          SliverAppBar(
            expandedHeight: 280.0,
            floating: false,
            pinned: true,
            elevation: 0,
            backgroundColor: colorScheme.primary,
            foregroundColor: Colors.white,
            centerTitle: false,
            title: const Text('Learnify', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: -1, fontSize: 24)),
            actions: [
              IconButton(
                icon: const Icon(Icons.notifications_none_rounded, size: 28),
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => NotificationPage(user: widget.user))),
              ),
              const SizedBox(width: 8),
              Padding(
                padding: const EdgeInsets.only(right: 16),
                child: InkWell(
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => UserProfilePage(user: widget.user))),
                  child: CircleAvatar(
                    radius: 18,
                    backgroundColor: Colors.white24,
                    child: CircleAvatar(
                      radius: 16,
                      backgroundImage: NetworkImage(widget.user.profileImage),
                    ),
                  ),
                ),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: _buildHeaderContent(theme),
            ),
          ),

          // 2. Main Dashboard Content
          SliverList(
            delegate: SliverChildListDelegate([
              _buildFloatingNextClassCard(theme),
              const SizedBox(height: 10),
              
              _buildSectionHeader('Quick Access', null, theme),
              _buildCategoryList(theme),
              
              _buildSectionHeader('Recent Resources', _resourceController, theme),
              _buildCombinedResources(theme),
              
              _buildSectionHeader('Assignments', _assignmentController, theme),
              _buildAssignments(theme),
              
              _buildSectionHeader('Top Rated Tutors', _tutorController, theme),
              _buildTutorList(theme),

              const SizedBox(height: 60),
            ]),
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderContent(ThemeData theme) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: [
            theme.colorScheme.primary,
            theme.colorScheme.primary.withBlue(200),
          ],
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            top: -50,
            right: -50,
            child: CircleAvatar(radius: 100, backgroundColor: Colors.white.withOpacity(0.05)),
          ),
          Positioned(
            bottom: 40,
            left: -30,
            child: CircleAvatar(radius: 60, backgroundColor: Colors.white.withOpacity(0.05)),
          ),
          
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 110, 24, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Hi, ${widget.user.name}!',
                  style: const TextStyle(
                    fontSize: 34,
                    fontWeight: FontWeight.w900,
                    color: Colors.white,
                    letterSpacing: -1,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Ready to master a new skill today?',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.85),
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFloatingNextClassCard(ThemeData theme) {
    return Transform.translate(
      offset: const Offset(0, -35),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: theme.colorScheme.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(Icons.calendar_today_rounded, color: theme.colorScheme.primary),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('YOUR NEXT SESSION', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w900, letterSpacing: 1.2, color: Colors.grey)),
                  const SizedBox(height: 4),
                  Text('Mathematics (Form 5)', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: theme.colorScheme.onSurface)),
                  const SizedBox(height: 2),
                  Text('Today, 8:00 PM • Mr. Lee', style: TextStyle(fontSize: 13, color: theme.colorScheme.primary, fontWeight: FontWeight.w600)),
                ],
              ),
            ),
            Icon(Icons.arrow_forward_ios_rounded, size: 16, color: Colors.grey.shade400),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, ScrollController? controller, ThemeData theme) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 16, 16, 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w900,
              color: theme.colorScheme.onSurface,
              letterSpacing: -0.5,
            ),
          ),
          if (controller != null)
            Row(
              children: [
                _buildScrollButton(Icons.chevron_left_rounded, () => _scrollList(controller, false), theme),
                const SizedBox(width: 8),
                _buildScrollButton(Icons.chevron_right_rounded, () => _scrollList(controller, true), theme),
              ],
            ),
        ],
      ),
    );
  }

  Widget _buildScrollButton(IconData icon, VoidCallback onPressed, ThemeData theme) {
    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          color: theme.colorScheme.primary.withOpacity(0.08),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: theme.colorScheme.primary, size: 20),
      ),
    );
  }

  Widget _buildCategoryList(ThemeData theme) {
    return SizedBox(
      height: 125,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 18),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final cat = categories[index];
          return Container(
            width: 100,
            margin: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
            decoration: BoxDecoration(
              color: theme.colorScheme.surface,
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(color: theme.colorScheme.primary.withOpacity(0.04), blurRadius: 10, offset: const Offset(0, 4))
              ],
              border: Border.all(color: theme.dividerColor.withOpacity(0.05)),
            ),
            child: InkWell(
              onTap: () {
                if (cat['name'] == 'Forum') {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const ChatForumPage()));
                } else {
                  widget.onCategorySelected?.call(cat['name']);
                }
              },
              borderRadius: BorderRadius.circular(24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: (cat['color'] as Color).withOpacity(0.12),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(cat['icon'], color: cat['color'], size: 28),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    cat['name'],
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                      color: theme.colorScheme.onSurface.withOpacity(0.8),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildCombinedResources(ThemeData theme) {
    return SizedBox(
      height: 160,
      child: ListView.builder(
        controller: _resourceController,
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: combinedResources.length,
        itemBuilder: (context, index) {
          final resource = combinedResources[index];
          final isVideo = resource['type'] == 'Video';
          final imageUrl = isVideo ? resource['thumbnail'] : (resource['image'] ?? 'https://via.placeholder.com/150');
          return Container(
            width: 280,
            margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
            decoration: BoxDecoration(
              color: theme.colorScheme.surface,
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.04),
                  blurRadius: 15,
                  offset: const Offset(0, 5),
                )
              ],
              border: Border.all(color: theme.dividerColor.withOpacity(0.05)),
            ),
            child: InkWell(
              borderRadius: BorderRadius.circular(24),
              onTap: () {
                if (isVideo) {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => VideoPlayerPage(title: resource['title'], thumbnailUrl: resource['thumbnail'], user: widget.user)));
                } else {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => ResourceDetailPage(title: resource['title'], imageUrl: resource['image'], type: resource['type'], user: widget.user)));
                }
              },
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Row(
                  children: [
                    Stack(
                      children: [
                        Container(
                          width: 85,
                          height: 85,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            image: DecorationImage(image: NetworkImage(imageUrl), fit: BoxFit.cover),
                          ),
                        ),
                        if (isVideo)
                          Positioned.fill(
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.black26,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: const Icon(Icons.play_circle_fill_rounded, color: Colors.white, size: 36),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: theme.colorScheme.primary.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              resource['type'].toUpperCase(),
                              style: TextStyle(fontSize: 9, fontWeight: FontWeight.w900, color: theme.colorScheme.primary),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            resource['title'],
                            style: TextStyle(fontSize: 13, fontWeight: FontWeight.w800, color: theme.colorScheme.onSurface),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            resource['time'],
                            style: TextStyle(fontSize: 11, color: theme.hintColor),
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

  Widget _buildAssignments(ThemeData theme) {
    return Column(
      children: assignments.map((assignment) {
        final bool isDone = assignment['status'] == 'Done';
        return Container(
          margin: const EdgeInsets.fromLTRB(24, 0, 24, 12),
          decoration: BoxDecoration(
            color: theme.colorScheme.surface,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10, offset: const Offset(0, 4))
            ],
            border: Border.all(color: theme.dividerColor.withOpacity(0.05)),
          ),
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            leading: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: (isDone ? Colors.green : Colors.orange).withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                isDone ? Icons.check_circle_rounded : Icons.pending_actions_rounded,
                color: isDone ? Colors.green : Colors.orange,
                size: 24,
              ),
            ),
            title: Text(
              assignment['title'],
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w800,
                decoration: isDone ? TextDecoration.lineThrough : null,
                color: theme.colorScheme.onSurface,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            subtitle: Text(
              '${assignment['due']} • ${assignment['status']}',
              style: TextStyle(fontSize: 11, color: theme.hintColor),
            ),
            trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 14, color: Colors.grey),
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => AssignmentDetailPage(title: assignment['title'], status: assignment['status'], due: assignment['due'], user: widget.user)));
            },
          ),
        );
      }).toList(),
    );
  }

  Widget _buildTutorList(ThemeData theme) {
    return SizedBox(
      height: 290,
      child: ListView.builder(
        controller: _tutorController,
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: dummyTutors.length,
        itemBuilder: (context, index) {
          final tutor = dummyTutors[index];
          return Container(
            width: 200,
            margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
            decoration: BoxDecoration(
              color: theme.colorScheme.surface,
              borderRadius: BorderRadius.circular(30),
              boxShadow: [
                BoxShadow(
                  color: theme.colorScheme.primary.withOpacity(0.12),
                  blurRadius: 15,
                  offset: const Offset(0, 8),
                )
              ],
            ),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => TutorProfilePage(tutor: tutor, user: widget.user))),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Stack(
                      children: [
                        Positioned.fill(child: Image.network(tutor.imageUrl, fit: BoxFit.cover)),
                        Positioned(
                          top: 12, right: 12,
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.95),
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: Row(
                              children: [
                                const Icon(Icons.star_rounded, color: Colors.amber, size: 18),
                                const SizedBox(width: 4),
                                Text(tutor.rating.toString(), style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w900, color: Colors.black87)),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          tutor.name,
                          style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16, color: theme.colorScheme.onSurface, letterSpacing: -0.5),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 6),
                        Text(
                          tutor.subject,
                          style: TextStyle(color: theme.colorScheme.primary, fontSize: 13, fontWeight: FontWeight.w700),
                        ),
                      ],
                    ),
                  ),
                ],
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
  final ThemeData theme;
  const SectionTitle({super.key, required this.title, required this.theme});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 28, 24, 16),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w900,
          color: theme.colorScheme.onSurface,
          letterSpacing: -0.5,
        ),
      ),
    );
  }
}
