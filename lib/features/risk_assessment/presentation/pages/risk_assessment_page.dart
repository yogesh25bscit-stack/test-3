import 'package:flutter/material.dart';

import '../../../../core/routes/app_routes.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/cyber_card.dart';
import '../../../../core/widgets/security_badge.dart';
import '../../domain/entities/risk_question.dart';

class RiskAssessmentPage extends StatefulWidget {
  const RiskAssessmentPage({super.key});

  @override
  State<RiskAssessmentPage> createState() => _RiskAssessmentPageState();
}

class _RiskAssessmentPageState extends State<RiskAssessmentPage> {
  final Map<int, int> _selectedScores = {};
  RiskResult? _result;

  int get _maxScore => RiskQuestion.questions.fold(
        0,
        (sum, q) =>
            sum +
            q.options.map((o) => o.score).reduce((a, b) => a > b ? a : b),
      );

  bool get _allAnswered =>
      _selectedScores.length == RiskQuestion.questions.length;

  void _calculateRisk() {
    final total = _selectedScores.values.fold(0, (sum, value) => sum + value);
    setState(() {
      _result = RiskResult.evaluate(total, _maxScore);
    });
  }

  void _resetQuiz() {
    setState(() {
      _selectedScores.clear();
      _result = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Risk Assessment'),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            if (_result != null) ...[
              CyberCard(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Assessment Result',
                          style: TextStyle(
                            color: AppTheme.textMuted,
                            fontSize: 13,
                          ),
                        ),
                        SecurityBadge(
                          label: _result!.level.toUpperCase(),
                          type: _result!.badgeType,
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      '${_result!.level} Risk (${_result!.score}/${_result!.maxScore})',
                      style: const TextStyle(
                        color: AppTheme.white,
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _result!.advice,
                      style: const TextStyle(
                        color: AppTheme.lightBlueSoft,
                        fontSize: 13,
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 14),
                    Wrap(
                      spacing: 10,
                      runSpacing: 8,
                      children: [
                        ElevatedButton.icon(
                          onPressed: () {
                            Navigator.of(context).pushNamed(
                              AppRoutes.actionPlan,
                              arguments: _result!.level,
                            );
                          },
                          icon: const Icon(Icons.playlist_add_check_rounded,
                              size: 18),
                          label: const Text('View Action Plan'),
                        ),
                        OutlinedButton.icon(
                          onPressed: _resetQuiz,
                          icon: const Icon(Icons.refresh_rounded, size: 18),
                          label: const Text('Retake'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
            ],
            ...List.generate(RiskQuestion.questions.length, (qIndex) {
              final question = RiskQuestion.questions[qIndex];
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: CyberCard(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${qIndex + 1}. ${question.question}',
                        style: const TextStyle(
                          color: AppTheme.white,
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 8),
                      ...question.options.map(
                        (option) => RadioListTile<int>(
                          contentPadding: EdgeInsets.zero,
                          activeColor: AppTheme.lightBlue,
                          value: option.score,
                          groupValue: _selectedScores[qIndex],
                          title: Text(
                            option.label,
                            style: const TextStyle(
                              color: AppTheme.textMuted,
                              fontSize: 14,
                            ),
                          ),
                          onChanged: (value) {
                            if (value != null) {
                              setState(() {
                                _selectedScores[qIndex] = value;
                              });
                            }
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _allAnswered ? _calculateRisk : null,
                child: const Text('Calculate Risk Level'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
