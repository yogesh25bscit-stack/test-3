import 'package:flutter/material.dart';

class SecurityLesson {
  final String title;
  final String category;
  final String readTime;
  final String summary;
  final List<String> keyTakeaways;
  final IconData icon;

  const SecurityLesson({
    required this.title,
    required this.category,
    required this.readTime,
    required this.summary,
    required this.keyTakeaways,
    required this.icon,
  });

  static const List<SecurityLesson> lessons = [
    SecurityLesson(
      title: 'Password Security Basics',
      category: 'Passwords',
      readTime: '3 min read',
      summary:
          'Strong, unique passwords stop attackers from reusing leaked credentials across your accounts.',
      keyTakeaways: [
        'Use at least 12–16 characters mixing letters, numbers, and symbols',
        'Never reuse the same password on email, banking, and social media',
        'Store passwords in a trusted password manager and enable 2FA',
      ],
      icon: Icons.password_rounded,
    ),
    SecurityLesson(
      title: 'Spotting Phishing Attacks',
      category: 'Phishing',
      readTime: '4 min read',
      summary:
          'Phishing tricks you with fake emails, SMS messages, or websites pretending to be trusted brands.',
      keyTakeaways: [
        'Check the sender email address and domain spelling carefully',
        'Never click urgent links asking for OTPs, passwords, or PINs',
        'Open official banking or service apps directly instead of via links',
      ],
      icon: Icons.phishing_rounded,
    ),
    SecurityLesson(
      title: 'Safe Digital Banking & UPI',
      category: 'Banking',
      readTime: '4 min read',
      summary:
          'Protect your bank accounts, cards, and UPI payments from common online scams and fraud.',
      keyTakeaways: [
        'Never share OTPs, CVV, or UPI PIN to receive money',
        'Enable instant SMS and app alerts for every transaction',
        'Call 1930 immediately if you notice unauthorized financial activity',
      ],
      icon: Icons.account_balance_outlined,
    ),
    SecurityLesson(
      title: 'Protecting Online Privacy',
      category: 'Privacy',
      readTime: '3 min read',
      summary:
          'Control what personal information you share across apps, browsers, and social networks.',
      keyTakeaways: [
        'Audit app permissions regularly (location, contacts, mic, camera)',
        'Limit public personal details like phone number and birth date',
        'Use updated browsers and avoid sensitive logins on public Wi-Fi',
      ],
      icon: Icons.privacy_tip_outlined,
    ),
  ];
}
