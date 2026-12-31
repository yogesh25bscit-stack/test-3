import 'package:flutter/material.dart';

enum AppLanguage { english, tamil, hindi }

extension AppLanguageX on AppLanguage {
  String get code {
    switch (this) {
      case AppLanguage.english:
        return 'en';
      case AppLanguage.tamil:
        return 'ta';
      case AppLanguage.hindi:
        return 'hi';
    }
  }

  String get displayName {
    switch (this) {
      case AppLanguage.english:
        return 'English';
      case AppLanguage.tamil:
        return 'தமிழ்';
      case AppLanguage.hindi:
        return 'हिन्दी';
    }
  }
}

class LocaleController {
  LocaleController._();

  static final ValueNotifier<AppLanguage> current =
      ValueNotifier<AppLanguage>(AppLanguage.english);

  static void setLanguage(AppLanguage language) {
    current.value = language;
  }
}

class AppStrings {
  final AppLanguage language;

  const AppStrings(this.language);

  static AppStrings of(AppLanguage language) => AppStrings(language);

  static const Map<AppLanguage, Map<String, String>> _values = {
    AppLanguage.english: {
      'app_name': 'BREACHLY',
      'tagline': 'Monitor. Detect. Protect.',
      'shield_active': 'SHIELD ACTIVE',
      'security_score': 'Security Score',
      'quick_scan': 'Run Quick Scan',
      'search_hint': 'Search tools or cybersecurity tips...',
      'security_tools': 'Security Tools',
      'cyber_tips': 'Cybersecurity Tips',
      'nav_home': 'Home',
      'nav_scanner': 'Scanner',
      'nav_alerts': 'Alerts',
      'nav_settings': 'Settings',
      'language': 'Language',
    },
    AppLanguage.tamil: {
      'app_name': 'BREACHLY',
      'tagline': 'கண்காணி. கண்டறி. பாதுகா.',
      'shield_active': 'கவசம் செயலில்',
      'security_score': 'பாதுகாப்பு மதிப்பெண்',
      'quick_scan': 'விரைவு ஸ்கேன்',
      'search_hint': 'கருவிகள் அல்லது பாதுகாப்பு குறிப்புகளைத் தேடு...',
      'security_tools': 'பாதுகாப்பு கருவிகள்',
      'cyber_tips': 'சைபர் பாதுகாப்பு குறிப்புகள்',
      'nav_home': 'முகப்பு',
      'nav_scanner': 'ஸ்கேனர்',
      'nav_alerts': 'எச்சரிக்கைகள்',
      'nav_settings': 'அமைப்புகள்',
      'language': 'மொழி',
    },
    AppLanguage.hindi: {
      'app_name': 'BREACHLY',
      'tagline': 'निगरानी करें. पहचानें. सुरक्षित रहें.',
      'shield_active': 'सुरक्षा सक्रिय',
      'security_score': 'सुरक्षा स्कोर',
      'quick_scan': 'त्वरित स्कैन करें',
      'search_hint': 'टूल या साइबर सुरक्षा टिप्स खोजें...',
      'security_tools': 'सुरक्षा टूल',
      'cyber_tips': 'साइबर सुरक्षा टिप्स',
      'nav_home': 'होम',
      'nav_scanner': 'स्कैनर',
      'nav_alerts': 'अलर्ट',
      'nav_settings': 'सेटिंग्स',
      'language': 'भाषा',
    },
  };

  String get(String key) {
    return _values[language]?[key] ?? _values[AppLanguage.english]![key] ?? key;
  }
}
