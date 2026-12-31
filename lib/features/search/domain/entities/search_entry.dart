import 'package:flutter/material.dart';

import '../../../../core/routes/app_routes.dart';
import '../../../awareness/domain/entities/breach_awareness_section.dart';
import '../../../breach_types/domain/entities/breach_type.dart';
import '../../../learning_center/domain/entities/security_lesson.dart';
import '../../../legal_awareness/domain/entities/legal_resource.dart';

class SearchEntry {
  final String title;
  final String subtitle;
  final String category;
  final String route;
  final IconData icon;

  const SearchEntry({
    required this.title,
    required this.subtitle,
    required this.category,
    required this.route,
    required this.icon,
  });

  static List<SearchEntry> buildIndex() {
    final entries = <SearchEntry>[];

    for (final lesson in SecurityLesson.lessons) {
      entries.add(
        SearchEntry(
          title: lesson.title,
          subtitle: lesson.summary,
          category: 'Lesson',
          route: AppRoutes.learningCenter,
          icon: lesson.icon,
        ),
      );
    }

    for (final resource in LegalResource.resources) {
      entries.add(
        SearchEntry(
          title: resource.title,
          subtitle: resource.summary,
          category: 'Legal',
          route: AppRoutes.legalAwareness,
          icon: resource.icon,
        ),
      );
    }

    for (final section in BreachAwarenessSection.sections) {
      entries.add(
        SearchEntry(
          title: section.title,
          subtitle: section.summary,
          category: 'Safety Guide',
          route: AppRoutes.awareness,
          icon: section.icon,
        ),
      );
    }

    for (final type in BreachType.items) {
      entries.add(
        SearchEntry(
          title: type.title,
          subtitle: type.description,
          category: 'Breach Type',
          route: AppRoutes.breachTypes,
          icon: type.icon,
        ),
      );
    }

    return entries;
  }
}
