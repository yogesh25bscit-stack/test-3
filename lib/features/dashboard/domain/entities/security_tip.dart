import 'package:flutter/material.dart';

class SecurityTip {
  final String title;
  final String description;
  final IconData icon;

  const SecurityTip({
    required this.title,
    required this.description,
    required this.icon,
  });

  static const List<SecurityTip> defaults = [
    SecurityTip(
      title: 'Enable Two-Factor Auth',
      description:
          'Add an authenticator app or hardware key to block unauthorized logins even if a password leaks.',
      icon: Icons.phonelink_lock_rounded,
    ),
    SecurityTip(
      title: 'Use Unique Passwords',
      description:
          'Never reuse the same password across sites. A password manager helps generate strong credentials.',
      icon: Icons.password_rounded,
    ),
    SecurityTip(
      title: 'Watch for Phishing Links',
      description:
          'Verify sender domains before clicking urgent emails or entering login credentials.',
      icon: Icons.link_off_rounded,
    ),
  ];
}
