import 'package:flutter/material.dart';

import '../../../../core/widgets/security_badge.dart';

enum NotificationCategory { dailyTip, reminder, checklist }

class SecurityNotification {
  final String id;
  final String title;
  final String message;
  final String timeLabel;
  final NotificationCategory category;
  bool isRead;

  SecurityNotification({
    required this.id,
    required this.title,
    required this.message,
    required this.timeLabel,
    required this.category,
    this.isRead = false,
  });

  String get categoryLabel {
    switch (category) {
      case NotificationCategory.dailyTip:
        return 'Daily Tip';
      case NotificationCategory.reminder:
        return 'Reminder';
      case NotificationCategory.checklist:
        return 'Checklist';
    }
  }

  SecurityBadgeType get badgeType {
    switch (category) {
      case NotificationCategory.dailyTip:
        return SecurityBadgeType.info;
      case NotificationCategory.reminder:
        return SecurityBadgeType.warning;
      case NotificationCategory.checklist:
        return SecurityBadgeType.safe;
    }
  }

  IconData get icon {
    switch (category) {
      case NotificationCategory.dailyTip:
        return Icons.lightbulb_outline_rounded;
      case NotificationCategory.reminder:
        return Icons.alarm_rounded;
      case NotificationCategory.checklist:
        return Icons.checklist_rounded;
    }
  }

  static List<SecurityNotification> defaults() => [
        SecurityNotification(
          id: 'n1',
          title: 'Daily Security Tip',
          message:
              'Never approve a UPI collect request unless you are actually paying someone.',
          timeLabel: 'Today • 9:00 AM',
          category: NotificationCategory.dailyTip,
        ),
        SecurityNotification(
          id: 'n2',
          title: 'Password Checkup Reminder',
          message:
              'It has been 30 days since your last password audit. Review reused credentials.',
          timeLabel: 'Today • 8:00 AM',
          category: NotificationCategory.reminder,
        ),
        SecurityNotification(
          id: 'n3',
          title: 'Breach Response Checklist',
          message:
              'Complete your pending recovery steps to raise your protection score.',
          timeLabel: 'Yesterday',
          category: NotificationCategory.checklist,
        ),
        SecurityNotification(
          id: 'n4',
          title: 'Enable 2FA on Primary Email',
          message:
              'Adding an authenticator app blocks most unauthorized login attempts.',
          timeLabel: '2 days ago',
          category: NotificationCategory.dailyTip,
          isRead: true,
        ),
      ];
}
