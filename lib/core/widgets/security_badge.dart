import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

enum SecurityBadgeType { safe, info, warning, critical }

class SecurityBadge extends StatelessWidget {
  final String label;
  final SecurityBadgeType type;

  const SecurityBadge({
    super.key,
    required this.label,
    this.type = SecurityBadgeType.info,
  });

  Color get _color {
    switch (type) {
      case SecurityBadgeType.safe:
        return AppTheme.safeGreen;
      case SecurityBadgeType.info:
        return AppTheme.lightBlue;
      case SecurityBadgeType.warning:
        return AppTheme.warningAmber;
      case SecurityBadgeType.critical:
        return AppTheme.criticalRed;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: _color.withOpacity(0.14),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _color.withOpacity(0.5)),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: _color,
          fontSize: 12,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.4,
        ),
      ),
    );
  }
}
