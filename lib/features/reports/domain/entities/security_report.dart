import '../../../action_plan/domain/entities/action_plan_item.dart';

class SecurityReport {
  final String riskLevel;
  final int score;
  final int maxScore;
  final DateTime generatedAt;
  final List<ActionPlanItem> recommendations;

  const SecurityReport({
    required this.riskLevel,
    required this.score,
    required this.maxScore,
    required this.generatedAt,
    required this.recommendations,
  });

  factory SecurityReport.fromAssessment({
    required String riskLevel,
    required int score,
    required int maxScore,
  }) {
    return SecurityReport(
      riskLevel: riskLevel,
      score: score,
      maxScore: maxScore,
      generatedAt: DateTime.now(),
      recommendations: ActionPlanItem.forRiskLevel(riskLevel),
    );
  }
}
