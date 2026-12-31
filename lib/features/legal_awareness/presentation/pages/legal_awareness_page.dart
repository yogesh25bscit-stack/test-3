import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/cyber_card.dart';
import '../../../../core/widgets/security_badge.dart';
import '../../domain/entities/legal_resource.dart';

class LegalAwarenessPage extends StatelessWidget {
  const LegalAwarenessPage({super.key});

  void _copyOfficialLink(BuildContext context, String url) {
    Clipboard.setData(ClipboardData(text: url));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Official link copied: $url'),
        backgroundColor: AppTheme.navyLight,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Legal Awareness'),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const SecurityBadge(
              label: 'INDIAN DATA PROTECTION',
              type: SecurityBadgeType.info,
            ),
            const SizedBox(height: 12),
            const Text(
              'Know Your Privacy Rights & Laws',
              style: TextStyle(
                color: AppTheme.white,
                fontSize: 22,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Overview of Indian cybersecurity legislation, citizen privacy rights, and official government portals.',
              style: TextStyle(
                color: AppTheme.textMuted,
                fontSize: 14,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 20),
            ...LegalResource.resources.map(
              (resource) => Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: CyberCard(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: AppTheme.navyLight,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(
                              resource.icon,
                              color: AppTheme.lightBlue,
                              size: 22,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  resource.category,
                                  style: const TextStyle(
                                    color: AppTheme.lightBlue,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: 0.8,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  resource.title,
                                  style: const TextStyle(
                                    color: AppTheme.white,
                                    fontSize: 15,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(
                        resource.summary,
                        style: const TextStyle(
                          color: AppTheme.textMuted,
                          fontSize: 13,
                          height: 1.4,
                        ),
                      ),
                      const SizedBox(height: 10),
                      ...resource.highlights.map(
                        (point) => Padding(
                          padding: const EdgeInsets.only(bottom: 6),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Padding(
                                padding: EdgeInsets.only(top: 6),
                                child: Icon(
                                  Icons.circle,
                                  size: 6,
                                  color: AppTheme.lightBlueSoft,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  point,
                                  style: const TextStyle(
                                    color: AppTheme.lightBlueSoft,
                                    fontSize: 12,
                                    height: 1.35,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: TextButton.icon(
                          onPressed: () => _copyOfficialLink(
                            context,
                            resource.officialUrl,
                          ),
                          icon: const Icon(
                            Icons.open_in_new_rounded,
                            size: 16,
                            color: AppTheme.lightBlue,
                          ),
                          label: Text(
                            resource.officialLabel,
                            style: const TextStyle(
                              color: AppTheme.lightBlue,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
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
