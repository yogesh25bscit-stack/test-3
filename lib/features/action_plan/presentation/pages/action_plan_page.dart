import 'package:flutter/material.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/cyber_card.dart';
import '../../../../core/widgets/security_badge.dart';
import '../../domain/entities/action_plan_item.dart';

class ActionPlanPage extends StatelessWidget {
  final String riskLevel;

  const ActionPlanPage({
    super.key,
    this.riskLevel = 'Moderate',
  });

  SecurityBadgeType _badgeForPriority(String priority) {
    switch (priority.toLowerCase()) {
      case 'urgent':
        return SecurityBadgeType.critical;
      case 'high':
        return SecurityBadgeType.warning;
      case 'medium':
        return SecurityBadgeType.info;
      default:
        return SecurityBadgeType.safe;
    }
  }

  @override
  Widget build(BuildContext context) {
    final levelArg = ModalRoute.of(context)?.settings.arguments;
    final effectiveLevel = levelArg is String ? levelArg : riskLevel;
    final items = ActionPlanItem.forRiskLevel(effectiveLevel);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Personalized Action Plan'),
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
                    label: '${effectiveLevel.toUpperCase()} RISK PLAN',
                    type: effectiveLevel.toLowerCase() == 'critical'
                        ? SecurityBadgeType.critical
                        : effectiveLevel.toLowerCase() == 'high'
                            ? SecurityBadgeType.warning
                            : effectiveLevel.toLowerCase() == 'moderate'
                                ? SecurityBadgeType.info
                                : SecurityBadgeType.safe,
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Recommended Next Actions',
                    style: TextStyle(
                      color: AppTheme.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Tailored security steps based on your $effectiveLevel risk assessment.',
                    style: const TextStyle(
                      color: AppTheme.textMuted,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            ...items.map(
              (item) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: CyberCard(
                  padding: const EdgeInsets.all(16),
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
                          size: 22,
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
                                    style: const TextStyle(
                                      color: AppTheme.white,
                                      fontSize: 15,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                SecurityBadge(
                                  label: item.priority,
                                  type: _badgeForPriority(item.priority),
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Text(
                              item.description,
                              style: const TextStyle(
                                color: AppTheme.textMuted,
                                fontSize: 13,
                                height: 1.4,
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
