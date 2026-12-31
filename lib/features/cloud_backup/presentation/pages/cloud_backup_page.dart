import 'package:flutter/material.dart';

import '../../../../core/services/cloud_sync_service.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/cyber_card.dart';
import '../../../../core/widgets/security_badge.dart';

class CloudBackupPage extends StatefulWidget {
  const CloudBackupPage({super.key});

  @override
  State<CloudBackupPage> createState() => _CloudBackupPageState();
}

class _CloudBackupPageState extends State<CloudBackupPage> {
  final CloudSyncService _service = CloudSyncService.instance;
  final TextEditingController _emailController = TextEditingController();
  bool _isBusy = false;

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _handleSignIn() async {
    final email = _emailController.text.trim();
    if (email.isEmpty || !email.contains('@')) return;
    setState(() => _isBusy = true);
    await _service.signInWithEmail(email);
    setState(() => _isBusy = false);
  }

  Future<void> _handleBackup() async {
    setState(() => _isBusy = true);
    await _service.backupNow();
    setState(() => _isBusy = false);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Cloud backup synced successfully.'),
          backgroundColor: AppTheme.navyLight,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final status = _service.status;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Optional Cloud Backup'),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            CyberCard(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SecurityBadge(
                    label: status.isSignedIn ? 'CLOUD CONNECTED' : 'GUEST MODE',
                    type: status.isSignedIn
                        ? SecurityBadgeType.safe
                        : SecurityBadgeType.info,
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Firebase Cloud Sync (Optional)',
                    style: TextStyle(
                      color: AppTheme.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Registration is never required. BREACHLY works completely offline, and you can optionally sign in to back up your checklist, quiz scores, and assessment history.',
                    style: TextStyle(
                      color: AppTheme.textMuted,
                      fontSize: 13,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            if (!status.isSignedIn)
              CyberCard(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Sign in for Cloud Backup',
                      style: TextStyle(
                        color: AppTheme.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      decoration: const InputDecoration(
                        hintText: 'Enter your email address',
                        prefixIcon: Icon(
                          Icons.email_outlined,
                          color: AppTheme.lightBlue,
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: _isBusy ? null : _handleSignIn,
                        icon: const Icon(Icons.cloud_outlined, size: 18),
                        label: const Text('Enable Cloud Backup'),
                      ),
                    ),
                  ],
                ),
              )
            else
              CyberCard(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Signed in as ${status.userEmail}',
                      style: const TextStyle(
                        color: AppTheme.white,
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      status.lastBackupAt == null
                          ? 'No backup run yet'
                          : 'Last backup: ${status.lastBackupAt!.toLocal()}',
                      style: const TextStyle(
                        color: AppTheme.textMuted,
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: _isBusy ? null : _handleBackup,
                            icon: const Icon(Icons.backup_rounded, size: 18),
                            label: const Text('Backup Now'),
                          ),
                        ),
                        const SizedBox(width: 10),
                        OutlinedButton(
                          onPressed: _isBusy
                              ? null
                              : () async {
                                  await _service.signOut();
                                  setState(() {});
                                },
                          child: const Text('Sign Out'),
                        ),
                      ],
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
