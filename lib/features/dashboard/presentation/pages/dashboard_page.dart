import 'package:flutter/material.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/cyber_card.dart';
import '../../../../core/widgets/security_badge.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: AppTheme.lightBlue.withOpacity(0.15),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: AppTheme.lightBlue.withOpacity(0.4)),
              ),
              child: const Icon(
                Icons.shield_rounded,
                color: AppTheme.lightBlue,
                size: 20,
              ),
            ),
            const SizedBox(width: 10),
            const Text(AppConstants.appName),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_none_rounded),
            tooltip: 'Alerts',
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isWide = constraints.maxWidth >= 600;
            final crossAxisCount = isWide ? 4 : 2;

            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1000),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildHeroBanner(),
                      const SizedBox(height: 20),
                      GridView.count(
                        crossAxisCount: crossAxisCount,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        childAspectRatio: isWide ? 1.4 : 1.5,
                        children: const [
                          _StatTile(
                            label: 'Protected Accounts',
                            value: '12',
                            icon: Icons.verified_user_outlined,
                            accent: AppTheme.lightBlue,
                          ),
                          _StatTile(
                            label: 'Breaches Found',
                            value: '2',
                            icon: Icons.warning_amber_rounded,
                            accent: AppTheme.warningAmber,
                          ),
                          _StatTile(
                            label: 'Password Health',
                            value: '84%',
                            icon: Icons.lock_outline_rounded,
                            accent: AppTheme.safeGreen,
                          ),
                          _StatTile(
                            label: 'Last Scan',
                            value: '2m ago',
                            icon: Icons.radar_rounded,
                            accent: AppTheme.lightBlueSoft,
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      const Text(
                        'Recent Security Alerts',
                        style: TextStyle(
                          color: AppTheme.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 12),
                      const _AlertTile(
                        title: 'Email Exposure Detected',
                        subtitle: 'user@example.com found in a 2024 data dump',
                        badge: 'High Risk',
                        type: SecurityBadgeType.critical,
                        icon: Icons.mail_outline_rounded,
                      ),
                      const SizedBox(height: 10),
                      const _AlertTile(
                        title: 'Weak Password Flagged',
                        subtitle: 'Reused password across 3 connected services',
                        badge: 'Warning',
                        type: SecurityBadgeType.warning,
                        icon: Icons.key_off_outlined,
                      ),
                      const SizedBox(height: 10),
                      const _AlertTile(
                        title: 'Real-Time Monitor Active',
                        subtitle: 'All monitored domains are up to date',
                        badge: 'Protected',
                        type: SecurityBadgeType.safe,
                        icon: Icons.check_circle_outline_rounded,
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildHeroBanner() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppTheme.navyLight, AppTheme.navySurface],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppTheme.lightBlue.withOpacity(0.35)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SecurityBadge(
            label: 'SHIELD ACTIVE',
            type: SecurityBadgeType.info,
          ),
          const SizedBox(height: 12),
          const Text(
            'Security Score: 86 / 100',
            style: TextStyle(
              color: AppTheme.white,
              fontSize: 24,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            AppConstants.tagline,
            style: TextStyle(
              color: AppTheme.lightBlueSoft,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 16),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: 0.86,
              minHeight: 8,
              backgroundColor: AppTheme.navyDark.withOpacity(0.7),
              valueColor: const AlwaysStoppedAnimation<Color>(
                AppTheme.lightBlue,
              ),
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.radar_rounded, size: 18),
            label: const Text('Run Quick Scan'),
          ),
        ],
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color accent;

  const _StatTile({
    required this.label,
    required this.value,
    required this.icon,
    required this.accent,
  });

  @override
  Widget build(BuildContext context) {
    return CyberCard(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Icon(icon, color: accent, size: 22),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                style: const TextStyle(
                  color: AppTheme.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: AppTheme.textMuted,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _AlertTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final String badge;
  final SecurityBadgeType type;
  final IconData icon;

  const _AlertTile({
    required this.title,
    required this.subtitle,
    required this.badge,
    required this.type,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return CyberCard(
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppTheme.navyLight,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: AppTheme.lightBlue, size: 22),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: AppTheme.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: AppTheme.textMuted,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          SecurityBadge(label: badge, type: type),
        ],
      ),
    );
  }
}
