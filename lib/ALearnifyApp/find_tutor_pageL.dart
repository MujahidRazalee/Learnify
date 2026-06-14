import 'package:flutter/material.dart';
import 'tutor_model.dart';
import 'tutor_profile_page.dart';
import 'booking_preview.dart';
import 'interaction_widgets.dart';
import 'notification_page.dart';

class FindTutorPage extends StatefulWidget {
  final User user;
  final VoidCallback? onBack;

  const FindTutorPage({super.key, required this.user, this.onBack});

  @override
  State<FindTutorPage> createState() => _FindTutorPageState();
}

class _FindTutorPageState extends State<FindTutorPage> {
  final TextEditingController _searchController = TextEditingController();
  String _selectedCategory = 'All';
  List<Tutor> _filteredTutors = dummyTutors;
  final Set<String> _expandedTutorNames = {};

  final List<String> _categories = [
    'All',
    'Bahasa Malaysia',
    'English',
    'Mathematics',
    'Science',
    'Sejarah',
    'Geography',
  ];

  @override
  void initState() {
    super.initState();
    _applyFilters();
  }

  void _applyFilters() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      _filteredTutors = dummyTutors.where((tutor) {
        final matchesQuery =
            tutor.name.toLowerCase().contains(query) ||
            tutor.subject.toLowerCase().contains(query);

        bool matchesCategory = _selectedCategory == 'All';
        if (!matchesCategory) {
          final cat = _selectedCategory.toLowerCase();
          if (cat == 'bahasa malaysia') {
            matchesCategory =
                tutor.subject.toLowerCase().contains('malaysia') ||
                tutor.subject == 'Bahasa Malaysia' ||
                tutor.subjectsTaught.contains('Bahasa Malaysia');
          } else if (cat == 'mathematics') {
            matchesCategory =
                tutor.subject.toLowerCase().contains('math') ||
                tutor.subjectsTaught.contains('MATHS') ||
                tutor.subjectsTaught.contains('Mathematics');
          } else if (cat == 'sc' || cat == 'science') {
            matchesCategory =
                tutor.subject.toLowerCase().contains('science') ||
                tutor.subjectsTaught.contains('SCIENCE') ||
                tutor.subjectsTaught.contains('Science');
          } else if (cat == 'his' || cat == 'sejarah') {
            matchesCategory =
                tutor.subject.toLowerCase().contains('history') ||
                tutor.subject.toLowerCase().contains('sejarah') ||
                tutor.subjectsTaught.contains('Sejarah');
          } else if (cat == 'geo' || cat == 'geography') {
            matchesCategory =
                tutor.subject.toLowerCase().contains('geography') ||
                tutor.subjectsTaught.contains('Geography');
          } else {
            matchesCategory =
                tutor.subject.toLowerCase().contains(cat) ||
                tutor.subjectsTaught.any((s) => s.toLowerCase().contains(cat));
          }
        }

        return matchesQuery && matchesCategory;
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FC),
      appBar: AppBar(
        title: const Text('Find Tutors'),
        backgroundColor: Colors.white,
        elevation: 0,
        leading: widget.onBack != null
            ? IconButton(
                icon: const Icon(
                  Icons.arrow_back_ios_new_rounded,
                  color: Colors.black87,
                ),
                onPressed: widget.onBack,
              )
            : (Navigator.canPop(context)
                  ? IconButton(
                      icon: const Icon(
                        Icons.arrow_back_ios_new_rounded,
                        color: Colors.black87,
                      ),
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
                  builder: (context) => const NotificationPage(),
                ),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            color: Colors.white,
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            child: TextField(
              controller: _searchController,
              onChanged: (_) => _applyFilters(),
              decoration: InputDecoration(
                hintText: 'Search tutors or subjects',
                prefixIcon: const Icon(Icons.search, color: Colors.blue),
                filled: true,
                fillColor: const Color(0xFFF7F9FC),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 16,
                ),
              ),
            ),
          ),
          Container(
            color: Colors.white,
            padding: const EdgeInsets.only(bottom: 16),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: _categories.map((cat) {
                  final isSelected = _selectedCategory == cat;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(cat),
                      selected: isSelected,
                      onSelected: (selected) {
                        setState(() {
                          _selectedCategory = cat;
                        });
                        _applyFilters();
                      },
                      selectedColor: Colors.blue.shade700,
                      labelStyle: TextStyle(
                        color: isSelected ? Colors.white : Colors.black87,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: _filteredTutors.isEmpty
                ? _buildEmptyState()
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: _filteredTutors.length,
                    itemBuilder: (context, index) {
                      return _buildTutorCard(_filteredTutors[index]);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildTutorCard(Tutor tutor) {
    final bool isExpanded = _expandedTutorNames.contains(tutor.name);

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 2,
      shadowColor: Colors.black12,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CircleAvatar(
                      radius: 35,
                      backgroundImage: NetworkImage(tutor.imageUrl),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            tutor.name,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                          Text(
                            '${tutor.subject} Specialist',
                            style: TextStyle(
                              color: Colors.blue.shade700,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            tutor.description,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: Colors.grey[700],
                              fontSize: 13,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              const Icon(
                                Icons.star,
                                color: Colors.amber,
                                size: 18,
                              ),
                              Text(
                                ' ${tutor.rating}',
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(width: 12),
                              const Icon(
                                Icons.history,
                                color: Colors.grey,
                                size: 18,
                              ),
                              Text(
                                ' ${tutor.experienceYears}y exp',
                                style: const TextStyle(color: Colors.grey),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: Icon(
                        isExpanded ? Icons.expand_less : Icons.expand_more,
                        color: Colors.blue,
                      ),
                      onPressed: () {
                        setState(() {
                          if (isExpanded) {
                            _expandedTutorNames.remove(tutor.name);
                          } else {
                            _expandedTutorNames.add(tutor.name);
                          }
                        });
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'RM${tutor.price.toInt()}/hr',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue.shade800,
                      ),
                    ),
                    Wrap(
                      spacing: 8,
                      children: [
                        _buildActionIcon(Icons.chat_bubble_outline, () {
                          showDialog(
                            context: context,
                            builder: (context) =>
                                ChatPopup(tutorName: tutor.name),
                          );
                        }),
                        _buildActionIcon(Icons.bookmark_border, () async {
                          final saved = await showDialog<bool>(
                            context: context,
                            builder: (context) => SaveLibraryPopup(
                              title: tutor.name,
                              user: widget.user,
                            ),
                          );
                          if (saved == true && mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Saved to your library!'),
                                backgroundColor: Colors.blue,
                                behavior: SnackBarBehavior.floating,
                              ),
                            );
                          }
                        }),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
          if (isExpanded) _buildExpandedDetails(tutor),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              TutorProfilePage(tutor: tutor, user: widget.user),
                        ),
                      );
                    },
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.blue.shade700,
                      side: BorderSide(color: Colors.blue.shade700),
                    ),
                    child: const Text('View Profile'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              BookingPreview(tutor: tutor, user: widget.user),
                        ),
                      );
                    },
                    child: const Text('Book Session'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildExpandedDetails(Tutor tutor) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      color: Colors.blue.withValues(alpha: 0.02),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildDetailRow('Qualifications', tutor.education),
          _buildDetailRow('Teaching Style', tutor.teachingStyle),
          _buildDetailRow('Languages', tutor.languages.join(', ')),
          _buildDetailRow('Availability', tutor.availability.join(', ')),
          const SizedBox(height: 8),
          const Text(
            'Subjects Taught:',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
          ),
          const SizedBox(height: 4),
          Wrap(
            spacing: 6,
            children: tutor.subjectsTaught
                .map(
                  (s) => Chip(
                    label: Text(s, style: const TextStyle(fontSize: 10)),
                    backgroundColor: Colors.white,
                    side: BorderSide(color: Colors.grey[300]!),
                    padding: EdgeInsets.zero,
                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 12,
              color: Colors.black54,
            ),
          ),
          Text(value, style: const TextStyle(fontSize: 13)),
        ],
      ),
    );
  }

  Widget _buildActionIcon(IconData icon, VoidCallback onTap) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.blue.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(10),
      ),
      child: IconButton(
        icon: Icon(icon, color: Colors.blue.shade700, size: 20),
        onPressed: onTap,
        constraints: const BoxConstraints(),
        padding: const EdgeInsets.all(10),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.person_search_rounded,
            size: 80,
            color: Colors.blue.withValues(alpha: 0.1),
          ),
          const SizedBox(height: 16),
          const Text(
            'No tutors matching your search',
            style: TextStyle(
              color: Colors.grey,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
