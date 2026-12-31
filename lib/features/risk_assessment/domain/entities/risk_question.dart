import '../../../../core/widgets/security_badge.dart';

class RiskQuestion {
  final String question;
  final List<RiskOption> options;

  const RiskQuestion({
    required this.question,
    required this.options,
  });

  static const List<RiskQuestion> questions = [
    RiskQuestion(
      question: 'Do you reuse the same password across multiple accounts?',
      options: [
        RiskOption(label: 'Never (all unique)', score: 0),
        RiskOption(label: 'For a few low-risk sites', score: 2),
        RiskOption(label: 'Yes, for most accounts', score: 4),
      ],
    ),
    RiskQuestion(
      question: 'Do you use Two-Factor Authentication (2FA) on key accounts?',
      options: [
        RiskOption(label: 'Yes, everywhere', score: 0),
        RiskOption(label: 'Only on email or banking', score: 2),
        RiskOption(label: 'No, nowhere', score: 4),
      ],
    ),
    RiskQuestion(
      question: 'Have you received suspicious emails or SMS phishing links recently?',
      options: [
        RiskOption(label: 'No', score: 0),
        RiskOption(label: 'Yes, ignored them', score: 1),
        RiskOption(label: 'Yes, clicked a link or replied', score: 4),
      ],
    ),
    RiskQuestion(
      question: 'How often do you update your phone OS and apps?',
      options: [
        RiskOption(label: 'Automatically / right away', score: 0),
        RiskOption(label: 'Occasionally', score: 2),
        RiskOption(label: 'Rarely or never', score: 3),
      ],
    ),
    RiskQuestion(
      question: 'Do you use public Wi-Fi for banking or logins without a VPN?',
      options: [
        RiskOption(label: 'Never', score: 0),
        RiskOption(label: 'Sometimes', score: 2),
        RiskOption(label: 'Frequently', score: 3),
      ],
    ),
  ];
}

class RiskOption {
  final String label;
  final int score;

  const RiskOption({
    required this.label,
    required this.score,
  });
}

class RiskResult {
  final String level;
  final String advice;
  final SecurityBadgeType badgeType;
  final int score;
  final int maxScore;

  const RiskResult({
    required this.level,
    required this.advice,
    required this.badgeType,
    required this.score,
    required this.maxScore,
  });

  static RiskResult evaluate(int score, int maxScore) {
    final ratio = maxScore == 0 ? 0.0 : score / maxScore;
    if (ratio <= 0.25) {
      return RiskResult(
        level: 'Low',
        advice:
            'Great security posture. Keep using unique passwords, 2FA, and regular updates.',
        badgeType: SecurityBadgeType.safe,
        score: score,
        maxScore: maxScore,
      );
    } else if (ratio <= 0.5) {
      return RiskResult(
        level: 'Moderate',
        advice:
            'Decent habits, but a few gaps remain. Enable 2FA on remaining accounts and avoid password reuse.',
        badgeType: SecurityBadgeType.info,
        score: score,
        maxScore: maxScore,
      );
    } else if (ratio <= 0.75) {
      return RiskResult(
        level: 'High',
        advice:
            'Your accounts face elevated risk. Change reused passwords, turn on 2FA, and update devices now.',
        badgeType: SecurityBadgeType.warning,
        score: score,
        maxScore: maxScore,
      );
    }
    return RiskResult(
      level: 'Critical',
      advice:
          'Immediate action recommended. Follow the Breach Response checklist and secure your primary email and banking apps.',
      badgeType: SecurityBadgeType.critical,
      score: score,
      maxScore: maxScore,
    );
  }
}
