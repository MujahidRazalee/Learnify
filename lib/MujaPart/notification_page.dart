import 'package:flutter/material.dart';
import '../MishaPart/tutor_model.dart';
import 'package:intl/intl.dart';

class NotificationPage extends StatelessWidget {
  final User user;

  const NotificationPage({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: theme.colorScheme.surface,
        foregroundColor: theme.colorScheme.onSurface,
        elevation: 0.5,
        title: const Text(
          'Notifications',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListenableBuilder(
        listenable: user,
        builder: (context, _) {
          final notifications = _generateNotifications(user);

          if (notifications.isEmpty) {
            return _buildEmptyState(theme);
          }

          return ListView.builder(
            padding: const EdgeInsets.all(20),
            itemCount: notifications.length,
            itemBuilder: (context, index) {
              return _buildNotificationCard(context, notifications[index]);
            },
          );
        },
      ),
    );
  }

  List<Map<String, dynamic>> _generateNotifications(User user) {
    List<Map<String, dynamic>> list = [];

    // 1. Add some dummy system announcements
    list.add({
      'title': 'New Class Announcement',
      'message': 'A new Additional Mathematics intensive class is now available for booking.',
      'time': 'Yesterday',
      'icon': Icons.campaign,
      'iconColor': Colors.orange,
      'isUnread': false,
    });

    // 2. Generate Real Notifications from user bookings
    for (var booking in user.bookings.reversed) {
      // Notification for Successful Payment
      list.add({
        'title': 'Payment Successful',
        'message': 'Your payment of RM ${booking.amount.toStringAsFixed(2)} for ${booking.subject} has been processed.',
        'time': _getRelativeTime(booking.timestamp),
        'icon': Icons.account_balance_wallet_rounded,
        'iconColor': Colors.blue,
        'isUnread': false,
      });

      // Notification for Booking Confirmation
      list.add({
        'title': 'Booking Confirmed',
        'message': 'Your session for ${booking.subject} with ${booking.tutorName} is confirmed for ${booking.date} at ${booking.time}.',
        'time': _getRelativeTime(booking.timestamp),
        'icon': Icons.check_circle_rounded,
        'iconColor': Colors.green,
        'isUnread': true,
      });

      // Logic for Upcoming Class notification
      if (DateTime.now().difference(booking.timestamp).inHours < 1) {
        list.insert(0, {
          'title': 'Upcoming Class',
          'message': 'Reminder: Your class for ${booking.subject} starts soon at ${booking.time}.',
          'time': 'Just now',
          'icon': Icons.timer_rounded,
          'iconColor': Colors.redAccent,
          'isUnread': true,
        });
      }
    }

    return list;
  }

  String _getRelativeTime(DateTime timestamp) {
    final diff = DateTime.now().difference(timestamp);
    if (diff.inMinutes < 1) return 'Just now';
    if (diff.inMinutes < 60) return '${diff.inMinutes} mins ago';
    if (diff.inHours < 24) return '${diff.inHours} hours ago';
    return DateFormat('dd MMM').format(timestamp);
  }

  Widget _buildNotificationCard(BuildContext context, Map<String, dynamic> data) {
    final theme = Theme.of(context);
    bool isUnread = data['isUnread'] ?? false;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isUnread 
            ? theme.colorScheme.primary.withOpacity(0.08) 
            : theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
        border: isUnread ? Border.all(color: theme.colorScheme.primary.withOpacity(0.1)) : null,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: (data['iconColor'] as Color).withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(data['icon'], color: data['iconColor'], size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      data['title'],
                      style: TextStyle(
                        fontWeight: FontWeight.bold, 
                        fontSize: 15,
                        color: theme.colorScheme.onSurface,
                      ),
                    ),
                    Text(
                      data['time'],
                      style: TextStyle(color: theme.hintColor, fontSize: 12),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  data['message'],
                  style: TextStyle(
                    color: theme.colorScheme.onSurface.withOpacity(0.7), 
                    fontSize: 13, 
                    height: 1.4,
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
          Icon(Icons.notifications_none_rounded, size: 80, color: theme.colorScheme.primary.withOpacity(0.1)),
          const SizedBox(height: 16),
          Text(
            'No notifications yet',
            style: TextStyle(color: theme.hintColor, fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
