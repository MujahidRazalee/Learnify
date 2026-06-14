import 'package:flutter/material.dart';
import 'notification_page.dart';

class AssignmentDetailPage extends StatefulWidget {
  final String title;
  final String status;
  final String due;

  const AssignmentDetailPage({
    super.key,
    required this.title,
    required this.status,
    required this.due,
  });

  @override
  State<AssignmentDetailPage> createState() => _AssignmentDetailPageState();
}

class _AssignmentDetailPageState extends State<AssignmentDetailPage> {
  // List of attached files
  late List<String> _attachedFiles;

  @override
  void initState() {
    super.initState();
    // If the assignment is already done, show dummy submitted files
    if (widget.status == 'Done') {
      _attachedFiles = [
        '${widget.title.replaceAll(':', '_')}_final.pdf',
        'supporting_notes.png',
      ];
    } else {
      _attachedFiles = [];
    }
  }

  void _simulatePickFile() {
    setState(() {
      _attachedFiles.add(
        'assignment_solution_${_attachedFiles.length + 1}.pdf',
      );
    });
  }

  void _removeFile(int index) {
    setState(() {
      _attachedFiles.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    bool isDone = widget.status == 'Done';

    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FC),
      appBar: AppBar(
        title: const Text('Assignment Detail'),
        backgroundColor: Colors.white,
        elevation: 0.5,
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
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(30),
              decoration: BoxDecoration(
                color: (isDone ? Colors.green : Colors.orange).withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Icon(
                isDone
                    ? Icons.check_circle_rounded
                    : Icons.pending_actions_rounded,
                size: 80,
                color: isDone ? Colors.green : Colors.orange,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              widget.title,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: isDone ? Colors.green : Colors.orange,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    widget.status,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  isDone ? 'Submitted' : 'Due: ${widget.due}',
                  style: const TextStyle(color: Colors.grey),
                ),
              ],
            ),
            const SizedBox(height: 24),
            const Text(
              'Instructions',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'Please complete all the tasks listed in the assignment document. Ensure your work is original and submitted before the deadline. If you have questions, please contact your tutor.',
              style: TextStyle(color: Colors.black87, height: 1.5),
            ),
            const SizedBox(height: 32),

            // --- Attachment Portal Section ---
            Text(
              isDone ? 'Submitted Files' : 'Your Submission',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            if (!isDone && _attachedFiles.isEmpty)
              GestureDetector(
                onTap: _simulatePickFile,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 30),
                  decoration: BoxDecoration(
                    color: Colors.blue.withOpacity(0.05),
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(
                      color: Colors.blue.withOpacity(0.3),
                      width: 1.5,
                      style: BorderStyle.solid,
                    ),
                  ),
                  child: const Column(
                    children: [
                      Icon(
                        Icons.cloud_upload_outlined,
                        color: Colors.blue,
                        size: 40,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Click to upload files',
                        style: TextStyle(
                          color: Colors.blue,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'PDF, PNG, JPG up to 10MB',
                        style: TextStyle(color: Colors.grey, fontSize: 12),
                      ),
                    ],
                  ),
                ),
              )
            else
              Column(
                children: [
                  ..._attachedFiles.asMap().entries.map((entry) {
                    int idx = entry.key;
                    String fileName = entry.value;
                    bool isImg =
                        fileName.endsWith('.png') || fileName.endsWith('.jpg');
                    return Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: isDone
                              ? Colors.green.withOpacity(0.3)
                              : Colors.grey.shade200,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.02),
                            blurRadius: 5,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          Icon(
                            isImg ? Icons.image_outlined : Icons.picture_as_pdf,
                            color: isImg ? Colors.blue : Colors.redAccent,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              fileName,
                              style: const TextStyle(
                                fontWeight: FontWeight.w500,
                                fontSize: 14,
                              ),
                            ),
                          ),
                          if (isDone)
                            const Icon(
                              Icons.check_circle,
                              color: Colors.green,
                              size: 20,
                            )
                          else
                            IconButton(
                              icon: const Icon(Icons.close, size: 20),
                              onPressed: () => _removeFile(idx),
                              padding: EdgeInsets.zero,
                              constraints: const BoxConstraints(),
                            ),
                        ],
                      ),
                    );
                  }).toList(),
                  if (!isDone)
                    TextButton.icon(
                      onPressed: _simulatePickFile,
                      icon: const Icon(Icons.add, size: 20),
                      label: const Text('Add more files'),
                    ),
                ],
              ),

            // --- End of Attachment Portal Section ---
            const SizedBox(height: 40),
            if (!isDone)
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _attachedFiles.isEmpty
                        ? Colors.grey
                        : null,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  onPressed: _attachedFiles.isEmpty
                      ? null
                      : () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Submission successful!'),
                              backgroundColor: Colors.green,
                            ),
                          );
                          Navigator.pop(context);
                        },
                  child: const Text(
                    'SUBMIT ASSIGNMENT',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              )
            else
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.green.withOpacity(0.05),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.green.withOpacity(0.2)),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.info_outline, color: Colors.green, size: 20),
                    SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'This assignment was successfully submitted and is under review.',
                        style: TextStyle(color: Colors.green, fontSize: 13),
                      ),
                    ),
                  ],
                ),
              ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
