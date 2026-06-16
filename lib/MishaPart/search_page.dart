import 'package:flutter/material.dart';
import 'tutor_model.dart';
import 'find_tutor_page.dart';
import '../MujaPart/notification_page.dart';

class SearchPage extends StatefulWidget {
  final User user;
  final String? initialSubject;
  final VoidCallback? onBack;

  const SearchPage({
    super.key,
    required this.user,
    this.initialSubject,
    this.onBack,
  });

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final TextEditingController _searchController = TextEditingController();
  List<Tutor> _filteredTutors = [];
  String _selectedCategory = 'All';

  final List<String> _categories = [
    'All',
    'Bahasa Malaysia',
    'English',
    'Mathematics',
    'Sejarah',
    'Science',
    'Geography',
  ];

  @override
  void initState() {
    super.initState();
    _selectedCategory = widget.initialSubject ?? 'All';
    _filteredTutors = dummyTutors;
    _applyFilters();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _applyFilters() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      _filteredTutors = dummyTutors.where((tutor) {
        final matchesQuery =
            tutor.subject.toLowerCase().contains(query) ||
            tutor.description.toLowerCase().contains(query);

        bool matchesCategory = _selectedCategory == 'All';
        if (!matchesCategory) {
          final cat = _selectedCategory.toLowerCase();
          if (cat == 'bahasa malaysia') {
            matchesCategory =
                tutor.subject.toLowerCase().contains('malaysia') ||
                tutor.subject == 'Bahasa Malaysia';
          } else if (cat == 'mathematics') {
            matchesCategory = tutor.subject.toLowerCase().contains('math');
          } else {
            matchesCategory = tutor.subject.toLowerCase() == cat;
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
        title: const Text('Search Subjects'),
        backgroundColor: colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
        elevation: 0.5,
        centerTitle: false,
        leading: widget.onBack != null
            ? IconButton(
                icon: const Icon(
                  Icons.arrow_back_ios_new_rounded,
                ),
                onPressed: widget.onBack,
              )
            : null,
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
          // Search Bar Header
          Container(
            color: colorScheme.surface,
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: _searchController,
              onChanged: (_) => _applyFilters(),
              style: TextStyle(color: colorScheme.onSurface),
              decoration: InputDecoration(
                hintText: 'What do you want to learn?',
                hintStyle: TextStyle(color: theme.hintColor),
                prefixIcon: Icon(Icons.search, color: colorScheme.primary),
                filled: true,
                fillColor: theme.scaffoldBackgroundColor,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(vertical: 12),
              ),
            ),
          ),

          // Categories horizontal scroll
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
                        setState(() => _selectedCategory = cat);
                        _applyFilters();
                      },
                      selectedColor: colorScheme.primary,
                      labelStyle: TextStyle(
                        color: isSelected ? colorScheme.onPrimary : colorScheme.onSurface,
                        fontWeight: FontWeight.w500,
                      ),
                      backgroundColor: theme.scaffoldBackgroundColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                        side: BorderSide(
                          color: isSelected
                              ? Colors.transparent
                              : theme.dividerColor,
                        ),
                      ),
                      showCheckmark: isSelected,
                      checkmarkColor: colorScheme.onPrimary,
                    ),
                  );
                }).toList(),
              ),
            ),
          ),

          // Subject List
          Expanded(
            child: _filteredTutors.isEmpty
                ? _buildEmptyState(theme)
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: _filteredTutors.length,
                    itemBuilder: (context, index) =>
                        _buildSubjectCard(context, _filteredTutors[index]),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildSubjectCard(BuildContext context, Tutor tutor) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 2,
      color: colorScheme.surface,
      shadowColor: Colors.black12,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header: Flat light blue (In dark mode, adjusted primary container color)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: colorScheme.primaryContainer.withOpacity(0.3),
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(12),
              ),
            ),
            child: Text(
              tutor.subject.toUpperCase(),
              style: TextStyle(
                color: colorScheme.primary,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
            child: Column(
              children: [
                Center(
                  child: Text(
                    tutor.description,
                    textAlign: TextAlign.center,
                    style: TextStyle(color: theme.hintColor, fontSize: 14),
                  ),
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              FindTutorPage(user: widget.user),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: colorScheme.primary,
                      foregroundColor: colorScheme.onPrimary,
                      elevation: 4,
                      shadowColor: colorScheme.primary.withOpacity(0.4),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(24),
                      ),
                    ),
                    child: const Text(
                      'BROWSE TUTORS',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(ThemeData theme) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.search_off_rounded,
            size: 64,
            color: theme.colorScheme.primary.withOpacity(0.2),
          ),
          const SizedBox(height: 16),
          Text(
            'No subjects found',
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
