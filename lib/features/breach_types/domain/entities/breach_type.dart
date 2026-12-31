import 'package:flutter/material.dart';

import '../../../../core/widgets/security_badge.dart';

class BreachType {
  final String title;
  final String description;
  final String mitigation;
  final String severityLabel;
  final SecurityBadgeType severity;
  final IconData icon;

  const BreachType({
    required this.title,
    required this.description,
    required this.mitigation,
    required this.severityLabel,
    required this.severity,
    required this.icon,
  });

  static const List<BreachType> items = [
    BreachType(
      title: 'Password Leaks',
      description:
          'Credentials stolen from compromised websites and dumped online, enabling credential stuffing across other accounts.',
      mitigation:
          'Change leaked passwords immediately and enable Two-Factor Authentication.',
      severityLabel: 'High',
      severity: SecurityBadgeType.critical,
      icon: Icons.key_off_rounded,
    ),
    BreachType(
      title: 'Financial Exposure',
      description:
          'Leaked credit card numbers, banking credentials, or payment records that can lead to fraudulent charges.',
      mitigation:
          'Freeze affected cards, monitor bank statements, and alert your provider.',
      severityLabel: 'Critical',
      severity: SecurityBadgeType.critical,
      icon: Icons.credit_card_off_rounded,
    ),
    BreachType(
      title: 'Identity Theft',
      description:
          'Personal details such as government IDs, addresses, or birth dates misused to impersonate you or open accounts.',
      mitigation:
          'Place a fraud alert, verify credit reports, and guard personal documents.',
      severityLabel: 'High',
      severity: SecurityBadgeType.warning,
      icon: Icons.badge_outlined,
    ),
    BreachType(
      title: 'Unauthorized Access',
      description:
          'Intruders gaining entry to emails, cloud storage, or devices through hijacked sessions, malware, or weak access controls.',
      mitigation:
          'Revoke unknown sessions, update device security, and audit app permissions.',
      severityLabel: 'Medium',
      severity: SecurityBadgeType.warning,
      icon: Icons.no_encryption_gmailerrorred_rounded,
    ),
  ];
}
