import 'package:flutter/material.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/cyber_card.dart';
import '../../../../core/widgets/security_badge.dart';
import '../../domain/entities/response_step.dart';

class BreachResponsePage extends StatefulWidget {
  const BreachResponsePage({super.key});

  @override
  State<BreachResponsePage> createState() => _BreachResponsePageState();
}

class _BreachResponsePageState extends State<BreachResponsePage> {
  final Set<int> _completedSteps = {};

  double get _progress =>
      ResponseStep.steps.isEmpty
          ? 0
          : _completedSteps.length / ResponseStep.steps.length;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Breach Response'),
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
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const SecurityBadge(
                        label: 'ACTION CHECKLIST',
                        type: SecurityBadgeType.info,
                      ),
                      Text(
                        '${_completedSteps.length} / ${ResponseStep.steps.length} done',
                        style: const TextStyle(
                          color: AppTheme.lightBlueSoft,
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Respond to a Personal Breach',
                    style: TextStyle(
                      color: AppTheme.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Follow these steps in order to contain damage and secure your accounts.',
                    style: TextStyle(
                      color: AppTheme.textMuted,
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 14),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: LinearProgressIndicator(
                      value: _progress,
                      minHeight: 8,
                      backgroundColor: AppTheme.navyDark,
                      valueColor: const AlwaysStoppedAnimation<Color>(
                        AppTheme.lightBlue,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            ...ResponseStep.steps.map((step) {
              final isDone = _completedSteps.contains(step.stepNumber);
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: CyberCard(
                  onTap: () {
                    setState(() {
                      if (isDone) {
                        _completedSteps.remove(step.stepNumber);
                      } else {
                        _completedSteps.add(step.stepNumber);
                      }
                    });
                  },
                  borderColor: isDone
                      ? AppTheme.safeGreen.withOpacity(0.5)
                      : AppTheme.lightBlue.withOpacity(0.2),
                  padding: const EdgeInsets.all(14),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Checkbox(
                        value: isDone,
                        activeColor: AppTheme.safeGreen,
                        onChanged: (value) {
                          setState(() {
                            if (value == true) {
                              _completedSteps.add(step.stepNumber);
                            } else {
                              _completedSteps.remove(step.stepNumber);
                            }
                          });
                        },
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    '${step.stepNumber}. ${step.title}',
                                    style: TextStyle(
                                      color: AppTheme.white,
                                      fontSize: 15,
                                      fontWeight: FontWeight.w700,
                                      decoration: isDone
                                          ? TextDecoration.lineThrough
                                          : null,
                                    ),
                                  ),
                                ),
                                SecurityBadge(
                                  label: step.timeframe,
                                  type: isDone
                                      ? SecurityBadgeType.safe
                                      : SecurityBadgeType.warning,
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Text(
                              step.description,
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
              );
            }),
          ],
        ),
      ),
    );
  }
}
