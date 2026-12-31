import 'package:flutter/material.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/cyber_card.dart';
import '../../../../core/widgets/security_badge.dart';
import '../../domain/entities/breach_awareness_section.dart';

class BreachAwarenessPage extends StatelessWidget {
  const BreachAwarenessPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Breach Awareness'),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const SecurityBadge(
              label: 'EDUCATIONAL GUIDE',
              type: SecurityBadgeType.info,
            ),
            const SizedBox(height: 12),
            const Text(
              'Understand, Spot, and Prevent Data Breaches',
              style: TextStyle(
                color: AppTheme.white,
                fontSize: 22,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Learn what causes breaches, how they impact you, and practical steps to stay protected.',
              style: TextStyle(
                color: AppTheme.textMuted,
                fontSize: 14,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 20),
            ...BreachAwarenessSection.sections.map(
              (section) => Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: _AwarenessSectionCard(section: section),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AwarenessSectionCard extends StatelessWidget {
  final BreachAwarenessSection section;

  const _AwarenessSectionCard({required this.section});

  @override
  Widget build(BuildContext context) {
    return CyberCard(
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
                  section.icon,
                  color: AppTheme.lightBlue,
                  size: 22,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  section.title,
                  style: const TextStyle(
                    color: AppTheme.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            section.summary,
            style: const TextStyle(
              color: AppTheme.lightBlueSoft,
              fontSize: 13,
              height: 1.45,
            ),
          ),
          const SizedBox(height: 12),
          ...section.points.map(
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
                      color: AppTheme.lightBlue,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      point,
                      style: const TextStyle(
                        color: AppTheme.textMuted,
                        fontSize: 13,
                        height: 1.35,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
