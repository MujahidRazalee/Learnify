import 'package:flutter/material.dart';
import 'tutor_model.dart';
import '../MujaPart/notification_page.dart';
import 'tutor_profile_page.dart';
import 'resource_detail_page.dart';
import 'video_player_page.dart';

class LibraryPage extends StatelessWidget {
  final User user;
  final VoidCallback? onBack;

  const LibraryPage({super.key, required this.user, this.onBack});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    // For dummy purposes, we'll show a few items as "saved"
    final savedTutors = dummyTutors.take(2).toList();

    final List<Map<String, dynamic>> savedResources = [
      {
        'title': 'Bahasa Malaysia_Karangan_Tips.pdf',
        'type': 'PDF',
        'image':
            'https://images.unsplash.com/photo-1456513080510-7bf3a84b82f8?w=400&h=250&fit=crop',
      },
      {
        'title': 'Science_Experiment.mp4',
        'type': 'Video',
        'thumbnail':
            'https://images.unsplash.com/photo-1532094349884-543bc11b234d?w=400&h=250&fit=crop',
      },
      {
        'title': 'Geo_Bab3_Climate.pdf',
        'type': 'PDF',
        'image':
            'https://images.unsplash.com/photo-1521295121783-8a321d551ad2?w=400&h=250&fit=crop',
      },
      {
        'title': 'Sejarah_Bab2_Nota.pdf',
        'type': 'PDF',
        'image':
            'https://images.unsplash.com/photo-1497633762265-9d179a990aa6?w=400&h=250&fit=crop',
      },
    ];

    final List<Map<String, dynamic>> submittedAssignments = [
      {
        'title': 'Science: Cell Structure',
        'date': '24 Oct 2023',
        'files': ['cell_structure_final.pdf', 'diagram.png'],
        'status': 'Graded',
        'grade': 'A',
      },
      {
        'title': 'Geography: Climate Change',
        'date': '18 Oct 2023',
        'files': ['climate_infographic.pdf'],
        'status': 'Graded',
        'grade': 'B+',
      },
      {
        'title': 'Bahasa Malaysia Karangan: Sekolah Saya',
        'date': '20 Oct 2023',
        'files': ['karangan_v2.pdf'],
        'status': 'Submitted',
        'grade': '-',
      },
    ];

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text('My Library', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
        elevation: 0.5,
        leading: onBack != null
            ? IconButton(
                icon: const Icon(Icons.arrow_back_ios_new_rounded),
                onPressed: onBack,
              )
            : (Navigator.canPop(context)
                  ? IconButton(
                      icon: const Icon(Icons.arrow_back_ios_new_rounded),
                      onPressed: () => Navigator.pop(context),
                    )
                  : null),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none_rounded),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => NotificationPage(user: user),
                ),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (savedTutors.isEmpty &&
                savedResources.isEmpty &&
                submittedAssignments.isEmpty)
              _buildEmptyState(theme)
            else ...[
              _buildSectionTitle('My Submissions', colorScheme),
              _buildSubmissionsList(context, submittedAssignments),
              _buildSectionTitle('Saved Tutors', colorScheme),
              _buildTutorsList(context, savedTutors),
              _buildSectionTitle('Saved Resources', colorScheme),
              _buildResourcesList(context, savedResources),
              const SizedBox(height: 30),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState(ThemeData theme) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(height: 100),
          Icon(
            Icons.local_library_rounded,
            size: 100,
            color: theme.colorScheme.primary.withOpacity(0.5),
          ),
          const SizedBox(height: 24),
          Text(
            'Your Library is empty',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: theme.colorScheme.primary,
            ),
          ),
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40),
            child: Text(
              'Your saved tutors and resources will appear here.',
              textAlign: TextAlign.center,
              style: TextStyle(color: theme.hintColor),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title, ColorScheme colorScheme) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 16),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: colorScheme.onSurface,
        ),
      ),
    );
  }

  Widget _buildSubmissionsList(BuildContext context, List<Map<String, dynamic>> submissions) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 20),
      itemCount: submissions.length,
      itemBuilder: (context, index) {
        final sub = submissions[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          elevation: 0,
          color: colorScheme.surface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(color: theme.dividerColor.withOpacity(0.1)),
          ),
          child: Theme(
            data: theme.copyWith(dividerColor: Colors.transparent),
            child: ExpansionTile(
              tilePadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 8,
              ),
              iconColor: colorScheme.onSurface,
              collapsedIconColor: theme.hintColor,
              leading: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.green.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.task_alt_rounded, color: Colors.green),
              ),
              title: Text(
                sub['title'],
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: colorScheme.onSurface),
              ),
              subtitle: Text(
                'Submitted on ${sub['date']}',
                style: TextStyle(fontSize: 12, color: theme.hintColor),
              ),
              trailing: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: sub['status'] == 'Graded'
                      ? colorScheme.primary.withOpacity(0.1)
                      : theme.dividerColor.withOpacity(0.05),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  sub['status'] == 'Graded'
                      ? 'Grade: ${sub['grade']}'
                      : 'Pending',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: sub['status'] == 'Graded' ? colorScheme.primary : theme.hintColor,
                  ),
                ),
              ),
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Divider(color: theme.dividerColor.withOpacity(0.1)),
                      Text(
                        'Attached Files:',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          color: theme.hintColor,
                        ),
                      ),
                      const SizedBox(height: 8),
                      ...(sub['files'] as List<String>).map((file) {
                        bool isImg =
                            file.endsWith('.png') || file.endsWith('.jpg');
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 6),
                          child: Row(
                            children: [
                              Icon(
                                isImg
                                    ? Icons.image_outlined
                                    : Icons.insert_drive_file_outlined,
                                size: 16,
                                color: colorScheme.primary,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                file,
                                style: TextStyle(
                                  fontSize: 13,
                                  color: colorScheme.primary,
                                  decoration: TextDecoration.underline,
                                ),
                              ),
                            ],
                          ),
                        );
                      }),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildTutorsList(BuildContext context, List<Tutor> tutors) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 20),
      itemCount: tutors.length,
      itemBuilder: (context, index) {
        final tutor = tutors[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          elevation: 1,
          color: colorScheme.surface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: ListTile(
            contentPadding: const EdgeInsets.all(12),
            leading: CircleAvatar(
              radius: 30,
              backgroundImage: NetworkImage(tutor.imageUrl),
            ),
            title: Text(
              tutor.name,
              style: TextStyle(fontWeight: FontWeight.bold, color: colorScheme.onSurface),
            ),
            subtitle: Text(
              tutor.subject,
              style: TextStyle(
                color: colorScheme.primary,
                fontWeight: FontWeight.w500,
              ),
            ),
            trailing: Icon(Icons.chevron_right, color: theme.hintColor),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      TutorProfilePage(tutor: tutor, user: user),
                ),
              );
            },
          ),
        );
      },
    );
  }

  Widget _buildResourcesList(
    BuildContext context,
    List<Map<String, dynamic>> resources,
  ) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 20),
      itemCount: resources.length,
      itemBuilder: (context, index) {
        final resource = resources[index];
        final isVideo = resource['type'] == 'Video';
        final imageUrl = isVideo ? resource['thumbnail'] : resource['image'];

        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          elevation: 1,
          color: colorScheme.surface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: ListTile(
            contentPadding: const EdgeInsets.all(12),
            leading: Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                image: imageUrl != null
                    ? DecorationImage(
                        image: NetworkImage(imageUrl),
                        fit: BoxFit.cover,
                      )
                    : null,
                color: imageUrl == null ? colorScheme.primary.withOpacity(0.1) : null,
              ),
              child: isVideo
                  ? const Icon(
                      Icons.play_arrow_rounded,
                      color: Colors.white,
                      size: 30,
                    )
                  : null,
            ),
            title: Text(
              resource['title']!,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: colorScheme.onSurface),
            ),
            subtitle: Text(
              resource['type']!,
              style: TextStyle(fontSize: 12, color: theme.hintColor),
            ),
            trailing: Icon(Icons.chevron_right, color: theme.hintColor),
            onTap: () {
              if (isVideo) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => VideoPlayerPage(
                      title: resource['title']!,
                      thumbnailUrl: resource['thumbnail'],
                      user: user,
                    ),
                  ),
                );
              } else {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ResourceDetailPage(
                      title: resource['title']!,
                      imageUrl: resource['image'],
                      type: resource['type'],
                      user: user,
                    ),
                  ),
                );
              }
            },
          ),
        );
      },
    );
  }
}
