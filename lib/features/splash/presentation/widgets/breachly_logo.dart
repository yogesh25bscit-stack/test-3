import 'package:flutter/material.dart';

import '../../../../core/theme/app_theme.dart';

class BreachlyLogo extends StatelessWidget {
  final double size;

  const BreachlyLogo({
    super.key,
    this.size = 96,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const LinearGradient(
          colors: [AppTheme.navyLight, AppTheme.navySurface],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border.all(
          color: AppTheme.lightBlue.withOpacity(0.6),
          width: 2.5,
        ),
        boxShadow: [
          BoxShadow(
            color: AppTheme.lightBlue.withOpacity(0.28),
            blurRadius: 28,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Center(
        child: Icon(
          Icons.shield_rounded,
          color: AppTheme.lightBlue,
          size: size * 0.52,
        ),
      ),
    );
  }
}
