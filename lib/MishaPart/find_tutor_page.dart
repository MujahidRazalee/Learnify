import 'package:flutter/material.dart';
import 'tutor_model.dart';
import 'tutor_profile_page.dart';
import '../MujaPart/booking_page.dart';
import 'interaction_widgets.dart';
import '../MujaPart/notification_page.dart';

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
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text('Find Tutors', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
        elevation: 0,
        leading: widget.onBack != null
            ? IconButton(
                icon: const Icon(
                  Icons.arrow_back_ios_new_rounded,
                ),
                onPressed: widget.onBack,
              )
            : (Navigator.canPop(context)
                  ? IconButton(
                      icon: const Icon(
                        Icons.arrow_back_ios_new_rounded,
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
                  builder: (context) => NotificationPage(user: widget.user),
                ),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            color: colorScheme.surface,
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            child: TextField(
              controller: _searchController,
              onChanged: (_) => _applyFilters(),
              style: TextStyle(color: colorScheme.onSurface),
              decoration: InputDecoration(
                hintText: 'Search tutors or subjects',
                hintStyle: TextStyle(color: theme.hintColor),
                prefixIcon: Icon(Icons.search, color: colorScheme.primary),
                filled: true,
                fillColor: theme.scaffoldBackgroundColor,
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
            color: colorScheme.surface,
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
                      selectedColor: colorScheme.primary,
                      backgroundColor: theme.scaffoldBackgroundColor,
                      labelStyle: TextStyle(
                        color: isSelected ? colorScheme.onPrimary : colorScheme.onSurface,
                        fontWeight: FontWeight.bold,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                        side: BorderSide(
                          color: isSelected ? Colors.transparent : theme.dividerColor.withOpacity(0.1),
                        ),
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
                ? _buildEmptyState(theme)
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: _filteredTutors.length,
                    itemBuilder: (context, index) {
                      return _buildTutorCard(context, _filteredTutors[index]);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildTutorCard(BuildContext context, Tutor tutor) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final bool isExpanded = _expandedTutorNames.contains(tutor.name);

    return Card(
      color: colorScheme.surface,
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
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                              color: colorScheme.onSurface,
                            ),
                          ),
                          Text(
                            '${tutor.subject} Specialist',
                            style: TextStyle(
                              color: colorScheme.primary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            tutor.description,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: colorScheme.onSurface.withOpacity(0.7),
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
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: colorScheme.onSurface,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Icon(
                                Icons.history,
                                color: theme.hintColor,
                                size: 18,
                              ),
                              Text(
                                ' ${tutor.experienceYears}y exp',
                                style: TextStyle(color: theme.hintColor),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: Icon(
                        isExpanded ? Icons.expand_less : Icons.expand_more,
                        color: colorScheme.primary,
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
                      'RM${tutor.price.toInt()}/month',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: colorScheme.primary,
                      ),
                    ),
                    Wrap(
                      spacing: 8,
                      children: [
                        _buildActionIcon(context, Icons.chat_bubble_outline, () {
                          showDialog(
                            context: context,
                            builder: (context) =>
                                ChatPopup(tutorName: tutor.name),
                          );
                        }),
                        _buildActionIcon(context, Icons.bookmark_border, () async {
                          final saved = await showDialog<bool>(
                            context: context,
                            builder: (context) => SaveLibraryPopup(
                              title: tutor.name,
                              user: widget.user,
                            ),
                          );
                          if (saved == true && mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: const Text('Saved to your library!'),
                                backgroundColor: colorScheme.primary,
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
          if (isExpanded) _buildExpandedDetails(context, tutor),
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
                      foregroundColor: colorScheme.primary,
                      side: BorderSide(color: colorScheme.primary),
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
                              BookingPage(tutor: tutor, user: widget.user),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: colorScheme.primary,
                      foregroundColor: colorScheme.onPrimary,
                    ),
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

  Widget _buildExpandedDetails(BuildContext context, Tutor tutor) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      color: colorScheme.primary.withOpacity(0.05),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildDetailRow(context, 'Qualifications', tutor.education),
          _buildDetailRow(context, 'Teaching Style', tutor.teachingStyle),
          _buildDetailRow(context, 'Languages', tutor.languages.join(', ')),
          _buildDetailRow(context, 'Availability', tutor.availability.join(', ')),
          const SizedBox(height: 8),
          Text(
            'Subjects Taught:',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: colorScheme.onSurface),
          ),
          const SizedBox(height: 4),
          Wrap(
            spacing: 6,
            children: tutor.subjectsTaught
                .map(
                  (s) => Chip(
                    label: Text(s, style: const TextStyle(fontSize: 10)),
                    backgroundColor: colorScheme.surface,
                    labelStyle: TextStyle(color: colorScheme.onSurface),
                    side: BorderSide(color: theme.dividerColor.withOpacity(0.1)),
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

  Widget _buildDetailRow(BuildContext context, String label, String value) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 12,
              color: theme.hintColor,
            ),
          ),
          Text(value, style: TextStyle(fontSize: 13, color: theme.colorScheme.onSurface)),
        ],
      ),
    );
  }

  Widget _buildActionIcon(BuildContext context, IconData icon, VoidCallback onTap) {
    final colorScheme = Theme.of(context).colorScheme;
    return Container(
      decoration: BoxDecoration(
        color: colorScheme.primary.withOpacity(0.05),
        borderRadius: BorderRadius.circular(10),
      ),
      child: IconButton(
        icon: Icon(icon, color: colorScheme.primary, size: 20),
        onPressed: onTap,
        constraints: const BoxConstraints(),
        padding: const EdgeInsets.all(10),
      ),
    );
  }

  Widget _buildEmptyState(ThemeData theme) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.person_search_rounded,
            size: 80,
            color: theme.colorScheme.primary.withOpacity(0.1),
          ),
          const SizedBox(height: 16),
          Text(
            'No tutors matching your search',
            style: TextStyle(
              color: theme.hintColor,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
