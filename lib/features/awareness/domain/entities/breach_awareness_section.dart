import 'package:flutter/material.dart';

class BreachAwarenessSection {
  final String title;
  final String summary;
  final List<String> points;
  final IconData icon;

  const BreachAwarenessSection({
    required this.title,
    required this.summary,
    required this.points,
    required this.icon,
  });

  static const List<BreachAwarenessSection> sections = [
    BreachAwarenessSection(
      title: 'What is a Data Breach?',
      summary:
          'A data breach happens when sensitive, protected, or confidential information is accessed, copied, leaked, or stolen without authorization.',
      points: [
        'Exposed emails, usernames, and passwords',
        'Leaked financial details or payment cards',
        'Private messages, medical records, or ID numbers',
      ],
      icon: Icons.info_outline_rounded,
    ),
    BreachAwarenessSection(
      title: 'Common Causes',
      summary:
          'Most breaches occur due to weak security habits, software flaws, or social engineering attacks.',
      points: [
        'Phishing emails and fake login pages',
        'Weak or reused passwords across accounts',
        'Outdated apps and unpatched system vulnerabilities',
        'Unsecured public Wi-Fi networks',
      ],
      icon: Icons.bug_report_outlined,
    ),
    BreachAwarenessSection(
      title: 'Effects of a Breach',
      summary:
          'A single leaked account can lead to serious personal and financial consequences.',
      points: [
        'Account takeover and unauthorized access',
        'Identity theft and targeted scams',
        'Financial loss from fraudulent transactions',
        'Privacy loss and reputation damage',
      ],
      icon: Icons.warning_amber_rounded,
    ),
    BreachAwarenessSection(
      title: 'Prevention Methods',
      summary:
          'Proactive security habits dramatically reduce your risk of falling victim to a data breach.',
      points: [
        'Use strong, unique passwords with a password manager',
        'Enable Two-Factor Authentication (2FA) everywhere',
        'Keep devices, browsers, and apps updated',
        'Monitor accounts regularly for suspicious alerts',
      ],
      icon: Icons.verified_user_outlined,
    ),
  ];
}
