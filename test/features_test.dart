import 'package:breachly/core/localization/app_localizations.dart';
import 'package:breachly/core/utils/input_validator.dart';
import 'package:breachly/features/action_plan/domain/entities/action_plan_item.dart';
import 'package:breachly/features/quiz/domain/entities/quiz_question.dart';
import 'package:breachly/features/risk_assessment/domain/entities/risk_question.dart';
import 'package:breachly/features/search/domain/entities/search_entry.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('InputValidator', () {
    test('accepts valid email and rejects invalid email', () {
      expect(InputValidator.validateEmail('user@breachly.app'), isNull);
      expect(InputValidator.validateEmail('not-an-email'), isNotNull);
    });

    test('validates strong password rules', () {
      expect(InputValidator.validatePasswordStrength('R#9kL!2pQ7mZ@4'), isNull);
      expect(InputValidator.validatePasswordStrength('weak'), isNotNull);
    });

    test('checks HTTPS URL validity', () {
      expect(InputValidator.isValidHttpsUrl('https://cybercrime.gov.in/'), isTrue);
      expect(InputValidator.isValidHttpsUrl('http://insecure.example'), isFalse);
    });
  });

  group('RiskResult & ActionPlan', () {
    test('maps scores to Low, Moderate, High, and Critical', () {
      expect(RiskResult.evaluate(2, 18).level, 'Low');
      expect(RiskResult.evaluate(8, 18).level, 'Moderate');
      expect(RiskResult.evaluate(12, 18).level, 'High');
      expect(RiskResult.evaluate(17, 18).level, 'Critical');
    });

    test('returns recommendations for every risk level', () {
      for (final level in ['Low', 'Moderate', 'High', 'Critical']) {
        expect(ActionPlanItem.forRiskLevel(level), isNotEmpty);
      }
    });
  });

  group('Quiz & Localization & Search', () {
    test('quiz bank contains 50+ questions', () {
      expect(QuizQuestion.questions.length, greaterThanOrEqualTo(50));
    });

    test('supports English, Tamil, and Hindi strings', () {
      expect(AppStrings.of(AppLanguage.english).get('nav_home'), 'Home');
      expect(AppStrings.of(AppLanguage.tamil).get('nav_home'), 'முகப்பு');
      expect(AppStrings.of(AppLanguage.hindi).get('nav_home'), 'होम');
    });

    test('global search index builds non-empty entries', () {
      expect(SearchEntry.buildIndex(), isNotEmpty);
    });
  });
}
