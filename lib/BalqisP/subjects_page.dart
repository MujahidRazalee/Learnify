import 'package:flutter/material.dart';

class SubjectsPage extends StatefulWidget {
  const SubjectsPage({super.key});

  @override
  State<SubjectsPage> createState() => _SubjectsPageState();
}

class _SubjectsPageState extends State<SubjectsPage> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final List<String> _levels = ["Form 3", "Form 4", "Form 5"];

  late Map<String, List<Map<String, dynamic>>> _subjectsData;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _levels.length, vsync: this);
    
    _subjectsData = {
      "Form 3": [
        {
          "name": "Mathematics",
          "icon": Icons.calculate_rounded,
          "color": Colors.blue,
          "description": "Comprehensive coverage of algebraic expressions, geometric principles, and statistical analysis for Form 3 students.",
        },
        {
          "name": "English",
          "icon": Icons.translate_rounded,
          "color": Colors.indigo,
          "description": "Developing advanced communication skills through literature study, creative composition, and linguistic precision.",
        },
        {
          "name": "Bahasa Malaysia",
          "icon": Icons.language_rounded,
          "color": Colors.orange,
          "description": "Fokus kepada pemantapan tatabahasa, kemahiran mengarang, dan penghayatan komponen sastera dalam Bahasa Melayu.",
        },
        {
          "name": "Science",
          "icon": Icons.science_rounded,
          "color": Colors.green,
          "description": "Exploration of the physical and biological world, including energy, matter, and ecosystems at the lower secondary level.",
        },
        {
          "name": "Sejarah",
          "icon": Icons.history_edu_rounded,
          "color": Colors.brown,
          "description": "Understanding local and world history developments, fostering nationalism and cultural awareness.",
        },
        {
          "name": "Geography",
          "icon": Icons.public_rounded,
          "color": Colors.teal,
          "description": "Study of physical landforms, climate patterns, and human-environment interactions.",
        },
      ],
      "Form 4": [
        {
          "name": "Mathematics",
          "icon": Icons.calculate_rounded,
          "color": Colors.blue,
          "description": "Transitioning to higher-level secondary mathematics, including functions, quadratic equations, and statistics.",
        },
        {
          "name": "Additional Mathematics",
          "icon": Icons.functions_rounded,
          "color": Colors.red,
          "description": "In-depth study of complex mathematical theories including calculus, trigonometry, and coordinate geometry.",
        },
        {
          "name": "English",
          "icon": Icons.translate_rounded,
          "color": Colors.indigo,
          "description": "Focusing on analytical reading and professional writing standards for secondary assessments.",
        },
        {
          "name": "Bahasa Malaysia",
          "icon": Icons.language_rounded,
          "color": Colors.orange,
          "description": "Pemantapan kemahiran berbahasa dan sastera tinggi untuk persediaan peperiksaan menengah atas.",
        },
        {
          "name": "Physics",
          "icon": Icons.bolt_rounded,
          "color": Colors.deepPurple,
          "description": "Exploring the fundamental laws of nature, from linear motion and force to heat and wave properties.",
        },
        {
          "name": "Chemistry",
          "icon": Icons.biotech_rounded,
          "color": Colors.amber,
          "description": "Introduction to atomic structures, chemical bonds, and the properties of elements in the periodic table.",
        },
        {
          "name": "Biology",
          "icon": Icons.eco_rounded,
          "color": Colors.lightGreen,
          "description": "Exploring cellular biology, physiology, and the intricate life cycles of various organisms.",
        },
        {
          "name": "Sejarah",
          "icon": Icons.history_edu_rounded,
          "color": Colors.brown,
          "description": "Detailed analysis of modern nations, the rise of nationalism, and the historical development of Malaysia.",
        },
      ],
      "Form 5": [
        {
          "name": "Mathematics",
          "icon": Icons.calculate_rounded,
          "color": Colors.blue,
          "description": "Final secondary math preparation covering complex probability models, matrix operations, and mathematical logic.",
        },
        {
          "name": "Additional Mathematics",
          "icon": Icons.functions_rounded,
          "color": Colors.red,
          "description": "Mastering advanced integration, probability distributions, vectors, and circular measures for SPM level.",
        },
        {
          "name": "English",
          "icon": Icons.translate_rounded,
          "color": Colors.indigo,
          "description": "Refining global communication skills, debating techniques, and advanced literature analysis for final secondary assessments.",
        },
        {
          "name": "Bahasa Malaysia",
          "icon": Icons.language_rounded,
          "color": Colors.orange,
          "description": "Pendalaman dalam prosa moden dan puisi tradisional bagi persediaan peperiksaan akhir SPM.",
        },
        {
          "name": "Physics",
          "icon": Icons.bolt_rounded,
          "color": Colors.deepPurple,
          "description": "In-depth study of electricity, magnetism, electronics, and the principles of nuclear physics.",
        },
        {
          "name": "Chemistry",
          "icon": Icons.biotech_rounded,
          "color": Colors.amber,
          "description": "Mastering carbon compounds, redox reactions, and thermochemistry modules for final assessments.",
        },
        {
          "name": "Biology",
          "icon": Icons.eco_rounded,
          "color": Colors.lightGreen,
          "description": "Understanding inheritance, variation, and the sustainability of biodiversity and ecosystems.",
        },
        {
          "name": "Sejarah",
          "icon": Icons.history_edu_rounded,
          "color": Colors.brown,
          "description": "Analyzing international relations in the 20th century, global diplomacy, and Malaysia's role in the world.",
        },
      ],
    };
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primaryColor = theme.colorScheme.primary;
    bool isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF0F172A) : const Color(0xFFF8FAFC),
      appBar: AppBar(
        backgroundColor: primaryColor,
        elevation: 0,
        centerTitle: true,
        title: const Text("AVAILABLE SUBJECTS", 
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, letterSpacing: 1.5, fontSize: 16)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.white,
          indicatorWeight: 4,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white60,
          labelStyle: const TextStyle(fontWeight: FontWeight.bold),
          tabs: _levels.map((level) => Tab(text: level)).toList(),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: _levels.map((level) => _buildSubjectList(level, isDark)).toList(),
      ),
    );
  }

  Widget _buildSubjectList(String level, bool isDark) {
    final subjects = _subjectsData[level] ?? [];
    return ListView.builder(
      padding: const EdgeInsets.all(20),
      itemCount: subjects.length,
      itemBuilder: (context, index) {
        final subject = subjects[index];
        return _buildSubjectCard(subject, isDark);
      },
    );
  }

  Widget _buildSubjectCard(Map<String, dynamic> subject, bool isDark) {
    final Color color = subject['color'];
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E293B) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.08),
            blurRadius: 15,
            offset: const Offset(0, 5),
          )
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => _showSubjectDetails(subject, isDark),
          borderRadius: BorderRadius.circular(20),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Icon(subject['icon'], color: color, size: 24),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(subject['name'], 
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
                      const SizedBox(height: 4),
                      Text(
                        subject['description'],
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(color: Colors.grey[600], fontSize: 13),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Icon(Icons.arrow_forward_ios_rounded, size: 16, color: Colors.grey[400]),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showSubjectDetails(Map<String, dynamic> subject, bool isDark) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.5,
        maxChildSize: 0.8,
        minChildSize: 0.3,
        builder: (_, controller) => Container(
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF1E293B) : Colors.white,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 25),
          child: ListView(
            controller: controller,
            children: [
              const SizedBox(height: 15),
              Center(
                child: Container(
                  width: 40,
                  height: 5,
                  decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(10)),
                ),
              ),
              const SizedBox(height: 25),
              
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: subject['color'].withOpacity(0.1),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Icon(subject['icon'], color: subject['color'], size: 28),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(subject['name'], 
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 22)),
                        Text("Subject Details",
                          style: TextStyle(color: subject['color'], fontWeight: FontWeight.w600, fontSize: 14)),
                      ],
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 30),
              
              _buildDetailItem("Description", subject['description'], Icons.description_rounded, subject['color'], isDark),

              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: subject['color'],
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                    elevation: 0,
                  ),
                  child: const Text("CLOSE", style: TextStyle(fontWeight: FontWeight.bold)),
                ),
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailItem(String label, String value, IconData icon, Color color, bool isDark) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 18, color: color),
              const SizedBox(width: 8),
              Text(label.toUpperCase(), style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: color, letterSpacing: 1)),
            ],
          ),
          const SizedBox(height: 12),
          Text(value, 
            style: TextStyle(
              fontSize: 16, 
              height: 1.6, 
              color: isDark ? Colors.white.withOpacity(0.9) : Colors.black87
            )),
        ],
      ),
    );
  }
}
