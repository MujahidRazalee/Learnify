import 'package:flutter/material.dart';

class HelpSupportPage extends StatelessWidget {
  const HelpSupportPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text('Help & Support', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
        elevation: 0.5,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'How can we help you?',
              style: TextStyle(
                fontSize: 22, 
                fontWeight: FontWeight.bold,
                color: colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: 24),
            _buildSupportItem(
              context,
              'Contact Support',
              'Talk to our team for any technical issues.',
              Icons.headset_mic_outlined,
            ),
            _buildSupportItem(
              context,
              'FAQs',
              'Find answers to common questions about Learnify.',
              Icons.question_answer_outlined,
            ),
            _buildSupportItem(
              context,
              'Tutorials',
              'Learn how to use the app effectively.',
              Icons.play_circle_outline,
            ),
            _buildSupportItem(
              context,
              'Privacy Policy',
              'Read about how we handle your data.',
              Icons.privacy_tip_outlined,
            ),
            const SizedBox(height: 30),
            Text(
              'Common Questions',
              style: TextStyle(
                fontSize: 18, 
                fontWeight: FontWeight.bold,
                color: colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: 16),
            _buildFAQTile(context, 'How do I book a tutor?'),
            _buildFAQTile(context, 'How do I join a live session?'),
            _buildFAQTile(context, 'How can I reset my password?'),
            _buildFAQTile(context, 'Is there a refund policy?'),
          ],
        ),
      ),
    );
  }

  Widget _buildSupportItem(BuildContext context, String title, String subtitle, IconData icon) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 0,
      color: colorScheme.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
        side: BorderSide(color: theme.dividerColor.withOpacity(0.05)),
      ),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: colorScheme.primary.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: colorScheme.primary),
        ),
        title: Text(
          title, 
          style: TextStyle(fontWeight: FontWeight.bold, color: colorScheme.onSurface),
        ),
        subtitle: Text(
          subtitle, 
          style: TextStyle(fontSize: 12, color: theme.hintColor),
        ),
        trailing: Icon(Icons.chevron_right, size: 20, color: theme.hintColor),
        onTap: () {},
      ),
    );
  }

  Widget _buildFAQTile(BuildContext context, String question) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: theme.dividerColor.withOpacity(0.05)),
      ),
      child: Theme(
        data: theme.copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          title: Text(
            question,
            style: TextStyle(
              fontSize: 14, 
              fontWeight: FontWeight.w500,
              color: colorScheme.onSurface,
            ),
          ),
          iconColor: colorScheme.onSurface,
          collapsedIconColor: theme.hintColor,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: Text(
                'You can find detailed information about this in our full documentation on the website or by contacting support.',
                style: TextStyle(color: theme.hintColor, fontSize: 13),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
