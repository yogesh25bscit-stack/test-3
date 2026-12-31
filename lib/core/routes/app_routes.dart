import 'package:flutter/material.dart';

import '../../features/dashboard/presentation/pages/dashboard_page.dart';

class AppRoutes {
  AppRoutes._();

  static const String dashboard = '/';

  static Map<String, WidgetBuilder> get routes => {
        dashboard: (context) => const DashboardPage(),
      };
}
