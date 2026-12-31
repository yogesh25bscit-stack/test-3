import 'package:flutter/material.dart';

import '../localization/app_localizations.dart';
import '../theme/app_theme.dart';

class LanguageSelectorButton extends StatelessWidget {
  const LanguageSelectorButton({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<AppLanguage>(
      valueListenable: LocaleController.current,
      builder: (context, activeLanguage, _) {
        return PopupMenuButton<AppLanguage>(
          tooltip: AppStrings.of(activeLanguage).get('language'),
          color: AppTheme.navySurface,
          icon: const Icon(
            Icons.translate_rounded,
            color: AppTheme.lightBlue,
          ),
          onSelected: LocaleController.setLanguage,
          itemBuilder: (context) => AppLanguage.values
              .map(
                (lang) => PopupMenuItem<AppLanguage>(
                  value: lang,
                  child: Row(
                    children: [
                      Icon(
                        lang == activeLanguage
                            ? Icons.check_circle_rounded
                            : Icons.circle_outlined,
                        size: 18,
                        color: lang == activeLanguage
                            ? AppTheme.lightBlue
                            : AppTheme.textMuted,
                      ),
                      const SizedBox(width: 10),
                      Text(
                        lang.displayName,
                        style: const TextStyle(color: AppTheme.white),
                      ),
                    ],
                  ),
                ),
              )
              .toList(),
        );
      },
    );
  }
}
