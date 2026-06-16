import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

// ==========================================
// MODELS
// ==========================================

class Milestone {
  final String title;
  final String date;
  final bool isCompleted;
  Milestone(this.title, this.date, this.isCompleted);
}

class TopicProgress {
  final String title;
  final bool isCompleted;
  final String duration;
  final double score;

  TopicProgress(this.title, this.isCompleted, this.duration, this.score);
}

class SubjectProgress {
  final String name;
  final double progress; 
  final int score;
  final int completedLessons;
  final int totalLessons;
  final Color color;
  final IconData icon;
  final List<TopicProgress> topics;
  final String lastStudied;

  SubjectProgress({
    required this.name,
    required this.progress,
    required this.score,
    required this.completedLessons,
    required this.totalLessons,
    required this.color,
    required this.icon,
    required this.topics,
    required this.lastStudied,
  });
}

class BadgeItem {
  final String name;
  final IconData icon;
  final String description;
  final Color color;
  final String dateEarned;

  BadgeItem({
    required this.name,
    required this.icon,
    required this.description,
    required this.color,
    required this.dateEarned,
  });
}

// ==========================================
// PROGRESS TRACKING PAGE
// ==========================================

class ProgressTrackingPage extends StatefulWidget {
  const ProgressTrackingPage({super.key});

  @override
  State<ProgressTrackingPage> createState() => _ProgressTrackingPageState();
}

class _ProgressTrackingPageState extends State<ProgressTrackingPage> {
  final double overallProgress = 0.72;
  final int userLevel = 12;
  final int xpToNextLevel = 450;
  final String studyHours = "42.5h";
  final String lessonsText = "48/60";
  final String avgScore = "81%";

  final List<SubjectProgress> subjects = [
    SubjectProgress(
      name: 'Mathematics',
      progress: 0.85,
      score: 92,
      completedLessons: 17,
      totalLessons: 20,
      color: Colors.blue,
      icon: Icons.calculate_rounded,
      lastStudied: "2 hours ago",
      topics: [
        TopicProgress("Algebraic Expressions", true, "4h 20m", 95),
        TopicProgress("Linear Equations", true, "3h 45m", 88),
        TopicProgress("Quadratic Functions", true, "5h 10m", 92),
        TopicProgress("Probability Distributions", false, "0m", 0),
      ],
    ),
    SubjectProgress(
      name: 'Science',
      progress: 0.70,
      score: 78,
      completedLessons: 14,
      totalLessons: 20,
      color: Colors.green,
      icon: Icons.biotech_rounded,
      lastStudied: "Yesterday",
      topics: [
        TopicProgress("Cell as Unit of Life", true, "2h 30m", 82),
        TopicProgress("Matter and Substance", true, "3h 15m", 75),
        TopicProgress("Force and Motion", false, "1h 05m", 60),
        TopicProgress("Heat & Temperature", false, "0m", 0),
      ],
    ),
    SubjectProgress(
      name: 'English',
      progress: 0.60,
      score: 85,
      completedLessons: 12,
      totalLessons: 20,
      color: Colors.orange,
      icon: Icons.menu_book_rounded,
      lastStudied: "3 days ago",
      topics: [
        TopicProgress("Tenses & Grammar", true, "6h 00m", 88),
        TopicProgress("Essay Composition", true, "4h 20m", 82),
        TopicProgress("Literature Review", false, "2h 10m", 70),
        TopicProgress("Public Speaking", false, "0m", 0),
      ],
    ),
  ];

  final List<Milestone> milestones = [
    Milestone("Complete Algebra Quiz", "Tomorrow", false),
    Milestone("10-Hour Study Week", "Sun, 27 Oct", true),
    Milestone("Unlock 'Scholar' Badge", "Next Level", false),
  ];

  final List<BadgeItem> badges = [
    BadgeItem(
      name: '7 Days Streak',
      icon: Icons.local_fire_department,
      description: 'You studied for 7 consecutive days! Keep up the momentum.',
      color: Colors.orange,
      dateEarned: "24 Oct",
    ),
    BadgeItem(
      name: 'Fast Learner',
      icon: Icons.bolt,
      description: 'Completed 5 lessons in a single day. Incredible speed!',
      color: Colors.blue,
      dateEarned: "20 Oct",
    ),
    BadgeItem(
      name: 'Perfect Score',
      icon: Icons.star,
      description: 'Achieved 100% in a quiz. Exceptional work!',
      color: Colors.amber,
      dateEarned: "18 Oct",
    ),
  ];

  void _showBadgeDetail(BadgeItem badge) {
    final theme = Theme.of(context);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: theme.colorScheme.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        title: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(color: badge.color.withValues(alpha: 0.1), shape: BoxShape.circle),
              child: Icon(badge.icon, size: 64, color: badge.color),
            ),
            const SizedBox(height: 20),
            Text(badge.name, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 24)),
            Text('Earned on ${badge.dateEarned}', style: TextStyle(color: theme.hintColor, fontSize: 13, fontWeight: FontWeight.bold)),
          ],
        ),
        content: Text(badge.description, textAlign: TextAlign.center, style: TextStyle(fontSize: 16, color: theme.colorScheme.onSurface.withValues(alpha: 0.7), height: 1.5)),
        actions: [
          Center(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: theme.colorScheme.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                  shape: const StadiumBorder(),
                ),
                child: const Text('AWESOME!', style: TextStyle(fontWeight: FontWeight.w900)),
              ),
            ),
          )
        ],
      ),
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
          SliverAppBar(
            expandedHeight: 260.0,
            floating: false,
            pinned: true,
            elevation: 0,
            backgroundColor: colorScheme.primary,
            foregroundColor: Colors.white,
            centerTitle: true,
            title: const Text('MY PROGRESS', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1, fontSize: 16)),
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topRight,
                    end: Alignment.bottomLeft,
                    colors: [colorScheme.primary, colorScheme.primary.withBlue(220)],
                  ),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      top: -40, right: -40,
                      child: Icon(Icons.analytics_rounded, size: 240, color: Colors.white.withValues(alpha: 0.05)),
                    ),
                    Positioned(
                      bottom: 80, left: 24, right: 24,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(12)),
                                child: Text("LEVEL $userLevel", style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w900, letterSpacing: 1)),
                              ),
                              const SizedBox(width: 8),
                              Text("$xpToNextLevel XP TO LEVEL ${userLevel + 1}", style: TextStyle(color: Colors.white70, fontSize: 10, fontWeight: FontWeight.bold)),
                            ],
                          ),
                          const SizedBox(height: 8),
                          const Text("Elite Scholar", style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.w900, letterSpacing: -1)),
                          const SizedBox(height: 8),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: LinearProgressIndicator(
                              value: 0.65,
                              minHeight: 6,
                              backgroundColor: Colors.white.withValues(alpha: 0.2),
                              valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          SliverList(
            delegate: SliverChildListDelegate([
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildOverallProgressCard(theme),
                    const SizedBox(height: 25),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _buildStatItem('STREAK', "7 Days", Icons.local_fire_department_rounded, Colors.orange, theme),
                        _buildStatItem('LESSONS', lessonsText, Icons.auto_stories_rounded, Colors.blue, theme),
                        _buildStatItem('ACCURACY', avgScore, Icons.stars_rounded, Colors.green, theme),
                      ],
                    ),
                    
                    const SizedBox(height: 35),
                    _buildSectionHeader('Subject Performance', theme),
                    const SizedBox(height: 15),
                    ...subjects.map((s) => _buildSubjectCard(s, theme)).toList(),
                    
                    const SizedBox(height: 35),
                    _buildSectionHeader('Upcoming Milestones', theme),
                    const SizedBox(height: 15),
                    _buildMilestonesList(theme),
                    
                    const SizedBox(height: 35),
                    _buildSectionHeader('Earned Badges', theme),
                    const SizedBox(height: 15),
                    _buildBadgesRow(theme),
                    
                    const SizedBox(height: 35),
                    _buildSectionHeader('Weekly Activity', theme),
                    const SizedBox(height: 15),
                    _buildActivityChart(theme),
                    
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ]),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title, ThemeData theme) {
    return Text(title, style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: theme.colorScheme.onSurface, letterSpacing: -0.5));
  }

  Widget _buildOverallProgressCard(ThemeData theme) {
    final color = theme.colorScheme.primary;
    return Container(
      transform: Matrix4.translationValues(0, -35, 0),
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(32),
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 30, offset: const Offset(0, 15))],
        ),
        child: Row(
          children: [
            SizedBox(
              height: 80, width: 80,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  CircularProgressIndicator(
                    value: overallProgress,
                    strokeWidth: 8,
                    backgroundColor: color.withValues(alpha: 0.1),
                    valueColor: AlwaysStoppedAnimation<Color>(color),
                    strokeCap: StrokeCap.round,
                  ),
                  Text('${(overallProgress * 100).toInt()}%', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: color)),
                ],
              ),
            ),
            const SizedBox(width: 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Almost at your goal!', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w900, color: color, letterSpacing: 1.2)),
                  const SizedBox(height: 4),
                  const Text('Weekly Mastery', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900)),
                  const SizedBox(height: 4),
                  Text('Finish your pending Mathematics quiz to reach 80% this week.', style: TextStyle(color: theme.hintColor, fontSize: 12, fontWeight: FontWeight.w500)),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(String label, String value, IconData icon, Color color, ThemeData theme) {
    return Container(
      width: (MediaQuery.of(context).size.width - 60) / 3,
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 8),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 15, offset: const Offset(0, 8))],
        border: Border.all(color: theme.dividerColor.withValues(alpha: 0.05)),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(height: 12),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 17)),
          const SizedBox(height: 4),
          Text(label, style: TextStyle(fontSize: 9, color: theme.hintColor, fontWeight: FontWeight.w900, letterSpacing: 0.5)),
        ],
      ),
    );
  }

  Widget _buildSubjectCard(SubjectProgress s, ThemeData theme) {
    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => SubjectDetailPage(subject: s))),
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(28),
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.02), blurRadius: 10, offset: const Offset(0, 4))],
          border: Border.all(color: theme.dividerColor.withValues(alpha: 0.05)),
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Hero(
                      tag: 'icon_${s.name}',
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(color: s.color.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(16)),
                        child: Icon(s.icon, color: s.color, size: 24),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(s.name, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 17)),
                        Text(s.lastStudied, style: TextStyle(color: theme.hintColor, fontSize: 12, fontWeight: FontWeight.w600)),
                      ],
                    ),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  decoration: BoxDecoration(color: s.color.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(12)),
                  child: Text('${(s.progress * 100).toInt()}%', style: TextStyle(color: s.color, fontWeight: FontWeight.w900, fontSize: 13)),
                ),
              ],
            ),
            const SizedBox(height: 24),
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: LinearProgressIndicator(
                value: s.progress,
                minHeight: 12,
                backgroundColor: s.color.withValues(alpha: 0.05),
                valueColor: AlwaysStoppedAnimation<Color>(s.color),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMilestonesList(ThemeData theme) {
    return Column(
      children: milestones.map((m) => Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: m.isCompleted ? Colors.green.withValues(alpha: 0.2) : theme.dividerColor.withValues(alpha: 0.05)),
        ),
        child: Row(
          children: [
            Icon(m.isCompleted ? Icons.check_circle_rounded : Icons.pending_actions_rounded, 
                 color: m.isCompleted ? Colors.green : theme.colorScheme.primary),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(m.title, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, decoration: m.isCompleted ? TextDecoration.lineThrough : null)),
                  Text(m.date, style: TextStyle(color: theme.hintColor, fontSize: 12)),
                ],
              ),
            ),
          ],
        ),
      )).toList(),
    );
  }

  Widget _buildBadgesRow(ThemeData theme) {
    return SizedBox(
      height: 130,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: badges.length,
        itemBuilder: (context, index) {
          final b = badges[index];
          return GestureDetector(
            onTap: () => _showBadgeDetail(b),
            child: Container(
              width: 110,
              margin: const EdgeInsets.only(right: 16, bottom: 10),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: theme.colorScheme.surface,
                borderRadius: BorderRadius.circular(28),
                boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 10, offset: const Offset(0, 5))],
                border: Border.all(color: b.color.withValues(alpha: 0.1)),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(b.icon, color: b.color, size: 34),
                  const SizedBox(height: 12),
                  Text(b.name, textAlign: TextAlign.center, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w900, height: 1.2)),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildActivityChart(ThemeData theme) {
    final heights = [0.4, 0.7, 0.5, 0.9, 0.6, 0.3, 0.8];
    final days = ['MON', 'TUE', 'WED', 'THU', 'FRI', 'SAT', 'SUN'];
    
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(32),
        border: Border.all(color: theme.dividerColor.withValues(alpha: 0.05)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: List.generate(7, (i) => Column(
          children: [
            Container(
              width: 16,
              height: 120 * heights[i],
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: i == 3 
                    ? [theme.colorScheme.primary, theme.colorScheme.primary.withBlue(250)]
                    : [theme.colorScheme.primary.withValues(alpha: 0.3), theme.colorScheme.primary.withValues(alpha: 0.1)],
                ),
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            const SizedBox(height: 12),
            Text(days[i], style: TextStyle(fontSize: 10, fontWeight: FontWeight.w900, color: theme.hintColor)),
          ],
        )),
      ),
    );
  }
}

// ==========================================
// SUBJECT DETAIL PAGE
// ==========================================

class SubjectDetailPage extends StatelessWidget {
  final SubjectProgress subject;
  const SubjectDetailPage({super.key, required this.subject});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text('${subject.name.toUpperCase()} INSIGHTS', style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 14, letterSpacing: 1.2)),
        centerTitle: true, elevation: 0,
        backgroundColor: colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 18), onPressed: () => Navigator.pop(context)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                padding: const EdgeInsets.all(32),
                decoration: BoxDecoration(
                  color: colorScheme.surface,
                  shape: BoxShape.circle,
                  boxShadow: [BoxShadow(color: subject.color.withValues(alpha: 0.1), blurRadius: 40)],
                ),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    SizedBox(height: 180, width: 180, child: CircularProgressIndicator(value: subject.progress, strokeWidth: 12, backgroundColor: subject.color.withValues(alpha: 0.1), valueColor: AlwaysStoppedAnimation<Color>(subject.color), strokeCap: StrokeCap.round)),
                    Column(mainAxisSize: MainAxisSize.min, children: [
                      Text('${(subject.progress * 100).toInt()}%', style: TextStyle(fontSize: 48, fontWeight: FontWeight.w900, color: subject.color, letterSpacing: -2)),
                      Text('MASTERED', style: TextStyle(color: theme.hintColor, fontWeight: FontWeight.w900, fontSize: 12, letterSpacing: 1)),
                    ]),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 48),
            _buildStatCard(context, 'Exam Readiness', '${subject.score}%', Icons.analytics_rounded, subject.color),
            const SizedBox(height: 32),
            Text('TOPIC PROGRESS', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w900, color: theme.hintColor, letterSpacing: 1.5)),
            const SizedBox(height: 16),
            ...subject.topics.map((t) => _buildTopicTile(context, t, subject.color, theme)).toList(),
            const SizedBox(height: 30),
            _buildAdviceCard(theme, subject.color),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(BuildContext context, String label, String value, IconData icon, Color color) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface, 
        borderRadius: BorderRadius.circular(32),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 20, offset: const Offset(0, 10))],
      ),
      child: Row(children: [
        Hero(
          tag: 'icon_${subject.name}',
          child: Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: color.withValues(alpha: 0.1), shape: BoxShape.circle), child: Icon(icon, color: color, size: 28)),
        ),
        const SizedBox(width: 20),
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(label, style: TextStyle(color: theme.hintColor, fontSize: 11, fontWeight: FontWeight.w900, letterSpacing: 0.5)),
          Text(value, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w900)),
        ]),
      ]),
    );
  }

  Widget _buildTopicTile(BuildContext context, TopicProgress t, Color color, ThemeData theme) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface, 
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: t.isCompleted ? color.withValues(alpha: 0.1) : theme.dividerColor.withValues(alpha: 0.05)),
      ),
      child: Row(children: [
        Icon(t.isCompleted ? Icons.check_circle_rounded : Icons.radio_button_unchecked_rounded, color: t.isCompleted ? color : theme.hintColor, size: 24),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(t.title, style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: t.isCompleted ? theme.colorScheme.onSurface : theme.hintColor)),
              if (t.isCompleted) Row(
                children: [
                  Text('Score: ${t.score.toInt()}%', style: TextStyle(fontSize: 11, color: color, fontWeight: FontWeight.bold)),
                  const SizedBox(width: 10),
                  Text('Time: ${t.duration}', style: TextStyle(fontSize: 11, color: theme.hintColor)),
                ],
              ),
            ],
          ),
        ),
      ]),
    );
  }

  Widget _buildAdviceCard(ThemeData theme, Color color) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: color.withValues(alpha: 0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.lightbulb_rounded, color: color, size: 20),
              const SizedBox(width: 10),
              Text('STUDY ADVICE', style: TextStyle(color: color, fontWeight: FontWeight.w900, fontSize: 12, letterSpacing: 1)),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            'Keep up the great work in Mathematics! You\'re almost ready for the next level. Focus on Probability to boost your score.',
            style: TextStyle(color: theme.colorScheme.onSurface.withValues(alpha: 0.8), fontSize: 14, height: 1.5, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}
