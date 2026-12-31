import 'package:flutter/material.dart';

class OnboardingItem {
  final String title;
  final String description;
  final IconData icon;

  const OnboardingItem({
    required this.title,
    required this.description,
    required this.icon,
  });

  static const List<OnboardingItem> items = [
    OnboardingItem(
      title: 'Monitor Exposures',
      description:
          'Continuously watch your emails, domains, and accounts for newly leaked credentials.',
      icon: Icons.radar_rounded,
    ),
    OnboardingItem(
      title: 'Detect Threats Early',
      description:
          'Get instant severity badges and clear risk scores whenever suspicious activity appears.',
      icon: Icons.shield_outlined,
    ),
    OnboardingItem(
      title: 'Protect Everything',
      description:
          'Follow actionable recommendations to strengthen passwords and lock down your identity.',
      icon: Icons.verified_user_rounded,
    ),
  ];
}
