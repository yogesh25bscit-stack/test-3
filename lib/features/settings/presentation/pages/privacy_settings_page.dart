import 'package:flutter/material.dart';

import '../../../../core/services/secure_storage_service.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/cyber_card.dart';
import '../../../../core/widgets/security_badge.dart';
import '../../../quiz/data/quiz_results_store.dart';
import '../../../response/data/response_checklist_store.dart';

class PrivacySettingsPage extends StatefulWidget {
  const PrivacySettingsPage({super.key});

  @override
  State<PrivacySettingsPage> createState() => _PrivacySettingsPageState();
}

class _PrivacySettingsPageState extends State<PrivacySettingsPage> {
  bool _analyticsOptIn = false;
  bool _offlineOnlyMode = true;

  Future<void> _confirmAndDeleteAllData() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.navySurface,
        title: const Text(
          'Delete All Local Data?',
          style: TextStyle(color: AppTheme.white),
        ),
        content: const Text(
          'This will permanently clear your saved quiz scores, checklist progress, custom tasks, and secure local storage.',
          style: TextStyle(color: AppTheme.textMuted),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.criticalRed,
              foregroundColor: AppTheme.white,
            ),
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Delete Everything'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await SecureStorageService.instance.deleteAll();
      ResponseChecklistStore.instance.resetAll();
      ResponseChecklistStore.instance.customTasks.clear();
      QuizResultsStore.instance.history.clear();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('All local user data has been deleted.'),
            backgroundColor: AppTheme.navyLight,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Security & Privacy'),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const SecurityBadge(
              label: 'PRIVACY CONTROLS',
              type: SecurityBadgeType.safe,
            ),
            const SizedBox(height: 12),
            CyberCard(
              padding: const EdgeInsets.all(12),
              child: Column(
                children: [
                  SwitchListTile(
                    activeColor: AppTheme.lightBlue,
                    title: const Text('Offline-Only Mode'),
                    subtitle: const Text(
                      'Keep all records strictly on this device',
                    ),
                    value: _offlineOnlyMode,
                    onChanged: (v) => setState(() => _offlineOnlyMode = v),
                  ),
                  SwitchListTile(
                    activeColor: AppTheme.lightBlue,
                    title: const Text('Anonymous Usage Analytics'),
                    subtitle: const Text(
                      'Optional — never includes personal or breach data',
                    ),
                    value: _analyticsOptIn,
                    onChanged: (v) => setState(() => _analyticsOptIn = v),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            CyberCard(
              borderColor: AppTheme.criticalRed.withOpacity(0.45),
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Data Deletion',
                    style: TextStyle(
                      color: AppTheme.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'You can erase all locally stored data at any time with one tap.',
                    style: TextStyle(
                      color: AppTheme.textMuted,
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 14),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.criticalRed,
                        foregroundColor: AppTheme.white,
                      ),
                      onPressed: _confirmAndDeleteAllData,
                      icon: const Icon(Icons.delete_forever_rounded, size: 18),
                      label: const Text('Delete All Local Data'),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
