import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:intl/intl.dart';

class AttendancePage extends StatefulWidget {
  const AttendancePage({super.key});

  @override
  State<AttendancePage> createState() => _AttendancePageState();
}

class _AttendancePageState extends State<AttendancePage> {
  final User? user = FirebaseAuth.instance.currentUser;
  bool _isProcessing = false;

  // Aggregate stats for subjects as requested
  final List<Map<String, dynamic>> _subjectStats = [
    {"name": "Mathematics", "percent": 90, "color": Colors.blue, "icon": Icons.calculate_rounded},
    {"name": "English", "percent": 85, "color": Colors.indigo, "icon": Icons.translate_rounded},
    {"name": "Bahasa Malaysia", "percent": 95, "color": Colors.orange, "icon": Icons.language_rounded},
    {"name": "Geography", "percent": 80, "color": Colors.green, "icon": Icons.public_rounded},
  ];

  Future<void> _markAttendance() async {
    if (user == null) return;
    setState(() => _isProcessing = true);
    
    // Simulate biometric scan
    await Future.delayed(const Duration(seconds: 1));
    
    await FirebaseFirestore.instance.collection('users').doc(user!.uid).collection('attendance').add({
      'date': DateTime.now(),
      'status': 'Verified',
      'time': DateFormat('hh:mm a').format(DateTime.now()),
      'timestamp': FieldValue.serverTimestamp(),
      'method': 'Biometric & GPS',
      'location': 'Main Hub',
    });

    if (mounted) {
      setState(() => _isProcessing = false);
      _showSuccessDialog();
    }
  }

  void _showSuccessDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.verified_user_rounded, color: Colors.blue, size: 80),
            const SizedBox(height: 16),
            const Text("Clock-in Successful!", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text("CONTINUE", style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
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
        title: const Text("ATTENDANCE HUB", 
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, letterSpacing: 1.2, fontSize: 18)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Quick Verification Card
            _buildActionCard(primaryColor, isDark),

            const SizedBox(height: 35),
            
            // Subject Attendance Section
            const Text("Subject Attendance", 
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900)),
            const SizedBox(height: 15),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
                childAspectRatio: 1.3,
              ),
              itemCount: _subjectStats.length,
              itemBuilder: (context, index) => _buildSubjectCard(_subjectStats[index], isDark),
            ),

            const SizedBox(height: 40),
            
            // History Log Section
            const Text("Attendance History", 
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900)),
            const SizedBox(height: 15),
            _buildHistoryList(isDark),
          ],
        ),
      ),
    );
  }

  Widget _buildActionCard(Color color, bool isDark) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E293B) : Colors.white,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.location_on_rounded, color: color, size: 20),
              const SizedBox(width: 8),
              const Text("Tuition Center Hub", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey)),
            ],
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            height: 60,
            child: ElevatedButton.icon(
              onPressed: _isProcessing ? null : _markAttendance,
              icon: _isProcessing 
                ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(color: Colors.blue, strokeWidth: 2))
                : const Icon(Icons.fingerprint_rounded),
              label: Text(_isProcessing ? "VERIFYING..." : "SCAN & VERIFY", 
                style: const TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1.2)),
              style: ElevatedButton.styleFrom(
                backgroundColor: color,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                elevation: 0,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSubjectCard(Map<String, dynamic> subject, bool isDark) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E293B) : Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(subject['icon'], color: subject['color'], size: 24),
              Text("${subject['percent']}%", 
                style: TextStyle(fontWeight: FontWeight.w900, color: subject['color'], fontSize: 16)),
            ],
          ),
          Text(subject['name'], 
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: subject['percent'] / 100,
              backgroundColor: isDark ? Colors.white10 : Colors.grey[100],
              valueColor: AlwaysStoppedAnimation<Color>(subject['color']),
              minHeight: 4,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHistoryList(bool isDark) {
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance.collection('users').doc(user?.uid).collection('attendance').orderBy('timestamp', descending: true).limit(10).snapshots(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) return const Center(child: CircularProgressIndicator());
        final docs = snapshot.data?.docs ?? [];
        
        if (docs.isEmpty) {
          return Container(
            padding: const EdgeInsets.all(40),
            child: Center(child: Text("No records yet", style: TextStyle(color: Colors.grey[400]))),
          );
        }

        return ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: docs.length,
          itemBuilder: (context, index) {
            final data = docs[index].data() as Map<String, dynamic>;
            final DateTime date = (data['date'] as Timestamp).toDate();
            
            return Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF1E293B) : Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.01), blurRadius: 5)],
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(color: Colors.blue.withOpacity(0.1), shape: BoxShape.circle),
                    child: const Icon(Icons.calendar_today_rounded, color: Colors.blue, size: 18),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(DateFormat('EEEE, MMM dd').format(date), 
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                        Text("${data['method']} at ${data['time']}", 
                          style: TextStyle(color: Colors.grey[500], fontSize: 12)),
                      ],
                    ),
                  ),
                  const Icon(Icons.check_circle_rounded, color: Colors.green, size: 20),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
