import 'package:flutter/material.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/cyber_card.dart';
import '../../../../core/widgets/security_badge.dart';
import '../../domain/entities/security_scenario.dart';

class ScenariosPage extends StatefulWidget {
  const ScenariosPage({super.key});

  @override
  State<ScenariosPage> createState() => _ScenariosPageState();
}

class _ScenariosPageState extends State<ScenariosPage> {
  final Map<int, int> _selectedAnswers = {};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Real-World Scenarios'),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const SecurityBadge(
              label: 'INTERACTIVE PRACTICE',
              type: SecurityBadgeType.info,
            ),
            const SizedBox(height: 10),
            const Text(
              'Test Your Instincts',
              style: TextStyle(
                color: AppTheme.white,
                fontSize: 22,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Choose how you would respond to each cybersecurity situation to see instant feedback and explanations.',
              style: TextStyle(
                color: AppTheme.textMuted,
                fontSize: 13,
              ),
            ),
            const SizedBox(height: 16),
            ...List.generate(SecurityScenario.scenarios.length, (index) {
              final scenario = SecurityScenario.scenarios[index];
              final selected = _selectedAnswers[index];
              final hasAnswered = selected != null;
              final isCorrect =
                  hasAnswered && selected == scenario.correctIndex;

              return Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: CyberCard(
                  padding: const EdgeInsets.all(16),
                  borderColor: !hasAnswered
                      ? AppTheme.lightBlue.withOpacity(0.2)
                      : isCorrect
                          ? AppTheme.safeGreen.withOpacity(0.55)
                          : AppTheme.criticalRed.withOpacity(0.55),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              'Scenario ${index + 1}: ${scenario.title}',
                              style: const TextStyle(
                                color: AppTheme.white,
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          if (hasAnswered)
                            SecurityBadge(
                              label: isCorrect ? 'Correct' : 'Review',
                              type: isCorrect
                                  ? SecurityBadgeType.safe
                                  : SecurityBadgeType.critical,
                            ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        scenario.situation,
                        style: const TextStyle(
                          color: AppTheme.lightBlueSoft,
                          fontSize: 13,
                          height: 1.4,
                        ),
                      ),
                      const SizedBox(height: 12),
                      ...List.generate(scenario.options.length, (optIndex) {
                        final isChosen = selected == optIndex;
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: SizedBox(
                            width: double.infinity,
                            child: OutlinedButton(
                              style: OutlinedButton.styleFrom(
                                alignment: Alignment.centerLeft,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 12,
                                ),
                                side: BorderSide(
                                  color: isChosen
                                      ? AppTheme.lightBlue
                                      : AppTheme.navyLight,
                                ),
                                backgroundColor: isChosen
                                    ? AppTheme.lightBlue.withOpacity(0.12)
                                    : Colors.transparent,
                              ),
                              onPressed: () {
                                setState(() {
                                  _selectedAnswers[index] = optIndex;
                                });
                              },
                              child: Text(
                                scenario.options[optIndex],
                                style: const TextStyle(
                                  color: AppTheme.white,
                                  fontSize: 13,
                                ),
                              ),
                            ),
                          ),
                        );
                      }),
                      if (hasAnswered) ...[
                        const SizedBox(height: 6),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: AppTheme.navyDark.withOpacity(0.75),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            scenario.explanation,
                            style: const TextStyle(
                              color: AppTheme.textMuted,
                              fontSize: 12,
                              height: 1.4,
                            ),
                          ),
                        ),
                      ],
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
