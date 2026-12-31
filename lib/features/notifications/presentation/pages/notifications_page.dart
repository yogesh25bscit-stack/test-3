import 'package:flutter/material.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/cyber_card.dart';
import '../../../../core/widgets/security_badge.dart';
import '../../domain/entities/security_notification.dart';

class NotificationsPage extends StatefulWidget {
  const NotificationsPage({super.key});

  @override
  State<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<NotificationsPage> {
  late final List<SecurityNotification> _items =
      SecurityNotification.defaults();
  bool _dailyTipsEnabled = true;
  bool _remindersEnabled = true;
  bool _checklistAlertsEnabled = true;

  void _markAllRead() {
    setState(() {
      for (final item in _items) {
        item.isRead = true;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final unreadCount = _items.where((i) => !i.isRead).length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        actions: [
          if (unreadCount > 0)
            TextButton(
              onPressed: _markAllRead,
              child: const Text(
                'Mark all read',
                style: TextStyle(color: AppTheme.lightBlue),
              ),
            ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            CyberCard(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.fromLTRB(4, 4, 4, 8),
                    child: Text(
                      'Alert Preferences',
                      style: TextStyle(
                        color: AppTheme.white,
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  SwitchListTile(
                    dense: true,
                    activeColor: AppTheme.lightBlue,
                    title: const Text('Daily Security Tips'),
                    value: _dailyTipsEnabled,
                    onChanged: (v) => setState(() => _dailyTipsEnabled = v),
                  ),
                  SwitchListTile(
                    dense: true,
                    activeColor: AppTheme.lightBlue,
                    title: const Text('Password & Scan Reminders'),
                    value: _remindersEnabled,
                    onChanged: (v) => setState(() => _remindersEnabled = v),
                  ),
                  SwitchListTile(
                    dense: true,
                    activeColor: AppTheme.lightBlue,
                    title: const Text('Checklist Notifications'),
                    value: _checklistAlertsEnabled,
                    onChanged: (v) =>
                        setState(() => _checklistAlertsEnabled = v),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Recent Alerts',
                  style: TextStyle(
                    color: AppTheme.white,
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SecurityBadge(
                  label: '$unreadCount unread',
                  type: unreadCount > 0
                      ? SecurityBadgeType.warning
                      : SecurityBadgeType.safe,
                ),
              ],
            ),
            const SizedBox(height: 12),
            ..._items.map(
              (item) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: CyberCard(
                  onTap: () => setState(() => item.isRead = true),
                  borderColor: item.isRead
                      ? AppTheme.lightBlue.withOpacity(0.15)
                      : AppTheme.lightBlue.withOpacity(0.5),
                  padding: const EdgeInsets.all(14),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: AppTheme.navyLight,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          item.icon,
                          color: AppTheme.lightBlue,
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    item.title,
                                    style: TextStyle(
                                      color: AppTheme.white,
                                      fontSize: 14,
                                      fontWeight: item.isRead
                                          ? FontWeight.w600
                                          : FontWeight.w800,
                                    ),
                                  ),
                                ),
                                SecurityBadge(
                                  label: item.categoryLabel,
                                  type: item.badgeType,
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Text(
                              item.message,
                              style: const TextStyle(
                                color: AppTheme.textMuted,
                                fontSize: 12,
                                height: 1.4,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              item.timeLabel,
                              style: const TextStyle(
                                color: AppTheme.lightBlueSoft,
                                fontSize: 11,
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
          ],
        ),
      ),
    );
  }
}
