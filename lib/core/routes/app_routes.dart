import 'package:flutter/material.dart';

import '../../features/action_plan/presentation/pages/action_plan_page.dart';
import '../../features/awareness/presentation/pages/breach_awareness_page.dart';
import '../../features/breach_types/presentation/pages/breach_types_page.dart';
import '../../features/cloud_backup/presentation/pages/cloud_backup_page.dart';
import '../../features/dashboard/presentation/pages/dashboard_page.dart';
import '../../features/help_center/presentation/pages/help_center_page.dart';
import '../../features/learning_center/presentation/pages/learning_center_page.dart';
import '../../features/legal_awareness/presentation/pages/legal_awareness_page.dart';
import '../../features/notifications/presentation/pages/notifications_page.dart';
import '../../features/onboarding/presentation/pages/onboarding_page.dart';
import '../../features/quiz/presentation/pages/quiz_page.dart';
import '../../features/reports/presentation/pages/pdf_report_page.dart';
import '../../features/response/presentation/pages/breach_response_page.dart';
import '../../features/risk_assessment/presentation/pages/risk_assessment_page.dart';
import '../../features/scenarios/presentation/pages/scenarios_page.dart';
import '../../features/search/presentation/pages/global_search_page.dart';
import '../../features/settings/presentation/pages/privacy_settings_page.dart';
import '../../features/splash/presentation/pages/splash_page.dart';

class AppRoutes {
  AppRoutes._();

  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String dashboard = '/dashboard';
  static const String awareness = '/awareness';
  static const String breachTypes = '/breach-types';
  static const String legalAwareness = '/legal-awareness';
  static const String response = '/response';
  static const String riskAssessment = '/risk-assessment';
  static const String actionPlan = '/action-plan';
  static const String learningCenter = '/learning-center';
  static const String scenarios = '/scenarios';
  static const String quiz = '/quiz';
  static const String search = '/search';
  static const String notifications = '/notifications';
  static const String reports = '/reports';
  static const String cloudBackup = '/cloud-backup';
  static const String privacySettings = '/privacy-settings';
  static const String helpCenter = '/help-center';

  static Map<String, WidgetBuilder> get routes => {
        splash: (context) => const SplashPage(),
        onboarding: (context) => const OnboardingPage(),
        dashboard: (context) => const DashboardPage(),
        awareness: (context) => const BreachAwarenessPage(),
        breachTypes: (context) => const BreachTypesPage(),
        legalAwareness: (context) => const LegalAwarenessPage(),
        response: (context) => const BreachResponsePage(),
        riskAssessment: (context) => const RiskAssessmentPage(),
        actionPlan: (context) => const ActionPlanPage(),
        learningCenter: (context) => const LearningCenterPage(),
        scenarios: (context) => const ScenariosPage(),
        quiz: (context) => const QuizPage(),
        search: (context) => const GlobalSearchPage(),
        notifications: (context) => const NotificationsPage(),
        reports: (context) => const PdfReportPage(),
        cloudBackup: (context) => const CloudBackupPage(),
        privacySettings: (context) => const PrivacySettingsPage(),
        helpCenter: (context) => const HelpCenterPage(),
      };
}
