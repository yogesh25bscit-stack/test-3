import 'package:flutter/material.dart';

class ActionPlanItem {
  final String title;
  final String description;
  final String priority;
  final IconData icon;

  const ActionPlanItem({
    required this.title,
    required this.description,
    required this.priority,
    required this.icon,
  });

  static List<ActionPlanItem> forRiskLevel(String level) {
    switch (level.toLowerCase()) {
      case 'critical':
        return const [
          ActionPlanItem(
            title: 'Reset Primary Email Password Immediately',
            description:
                'Your email is the key to every other account. Create a strong, unique 14+ character password now.',
            priority: 'Urgent',
            icon: Icons.lock_reset_rounded,
          ),
          ActionPlanItem(
            title: 'Enable Authenticator-Based 2FA',
            description:
                'Turn on Two-Factor Authentication for email, banking, and social accounts immediately.',
            priority: 'Urgent',
            icon: Icons.phonelink_lock_rounded,
          ),
          ActionPlanItem(
            title: 'Audit Sessions & Banking Alerts',
            description:
                'Sign out of unknown devices and review recent card or UPI transactions for unauthorized activity.',
            priority: 'High',
            icon: Icons.account_balance_wallet_outlined,
          ),
          ActionPlanItem(
            title: 'Complete the Breach Response Checklist',
            description:
                'Follow all 6 recovery steps and report financial fraud via 1930 or cybercrime.gov.in.',
            priority: 'High',
            icon: Icons.checklist_rounded,
          ),
        ];
      case 'high':
        return const [
          ActionPlanItem(
            title: 'Replace Reused Passwords',
            description:
                'Use a password manager to generate unique passwords for banking, email, and shopping sites.',
            priority: 'High',
            icon: Icons.password_rounded,
          ),
          ActionPlanItem(
            title: 'Activate 2FA Across Accounts',
            description:
                'Prioritize email, cloud storage, and payment apps first.',
            priority: 'High',
            icon: Icons.verified_user_outlined,
          ),
          ActionPlanItem(
            title: 'Install Pending Security Updates',
            description:
                'Update your Android OS, browser, and installed apps to patch known vulnerabilities.',
            priority: 'Medium',
            icon: Icons.system_update_rounded,
          ),
        ];
      case 'moderate':
        return const [
          ActionPlanItem(
            title: 'Expand Two-Factor Coverage',
            description:
                'Add 2FA to secondary accounts such as social media and shopping portals.',
            priority: 'Medium',
            icon: Icons.security_rounded,
          ),
          ActionPlanItem(
            title: 'Avoid Sensitive Logins on Public Wi-Fi',
            description:
                'Use mobile data or a trusted VPN when accessing banking or work accounts outside home.',
            priority: 'Medium',
            icon: Icons.wifi_lock_rounded,
          ),
          ActionPlanItem(
            title: 'Review App Permissions',
            description:
                'Revoke unnecessary camera, contacts, or storage permissions from unused apps.',
            priority: 'Low',
            icon: Icons.admin_panel_settings_outlined,
          ),
        ];
      default:
        return const [
          ActionPlanItem(
            title: 'Maintain Monthly Password Checkups',
            description:
                'Keep reviewing your password health and rotate credentials for any service reporting a breach.',
            priority: 'Routine',
            icon: Icons.check_circle_outline_rounded,
          ),
          ActionPlanItem(
            title: 'Stay Alert to New Phishing Tactics',
            description:
                'Double-check urgent links, QR codes, and sender addresses before entering credentials.',
            priority: 'Routine',
            icon: Icons.visibility_outlined,
          ),
        ];
    }
  }
}
