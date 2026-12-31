import 'package:flutter/material.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/security_badge.dart';
import '../../domain/entities/security_tip.dart';
import '../widgets/feature_card.dart';
import '../widgets/tip_card.dart';

class _DashboardFeature {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color accent;

  const _DashboardFeature({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.accent,
  });
}

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';
  int _selectedNavIndex = 0;

  static const List<_DashboardFeature> _features = [
    _DashboardFeature(
      title: 'Breach Scanner',
      subtitle: 'Check emails & domains for leaks',
      icon: Icons.radar_rounded,
      accent: AppTheme.lightBlue,
    ),
    _DashboardFeature(
      title: 'Password Check',
      subtitle: 'Measure password strength & reuse',
      icon: Icons.lock_outline_rounded,
      accent: AppTheme.safeGreen,
    ),
    _DashboardFeature(
      title: 'Phishing Guard',
      subtitle: 'Inspect suspicious URLs & links',
      icon: Icons.phishing_rounded,
      accent: AppTheme.warningAmber,
    ),
    _DashboardFeature(
      title: 'Threat Alerts',
      subtitle: 'View live exposure notifications',
      icon: Icons.notifications_active_outlined,
      accent: AppTheme.criticalRed,
    ),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final normalizedQuery = _query.trim().toLowerCase();
    final filteredFeatures = _features.where((f) {
      if (normalizedQuery.isEmpty) return true;
      return f.title.toLowerCase().contains(normalizedQuery) ||
          f.subtitle.toLowerCase().contains(normalizedQuery);
    }).toList();

    final filteredTips = SecurityTip.defaults.where((t) {
      if (normalizedQuery.isEmpty) return true;
      return t.title.toLowerCase().contains(normalizedQuery) ||
          t.description.toLowerCase().contains(normalizedQuery);
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: AppTheme.lightBlue.withOpacity(0.15),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: AppTheme.lightBlue.withOpacity(0.4)),
              ),
              child: const Icon(
                Icons.shield_rounded,
                color: AppTheme.lightBlue,
                size: 20,
              ),
            ),
            const SizedBox(width: 10),
            const Text(AppConstants.appName),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_none_rounded),
            tooltip: 'Alerts',
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isWide = constraints.maxWidth >= 600;
            final crossAxisCount = isWide ? 4 : 2;

            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1000),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildHeroBanner(),
                      const SizedBox(height: 16),
                      TextField(
                        controller: _searchController,
                        onChanged: (value) => setState(() => _query = value),
                        decoration: InputDecoration(
                          hintText: 'Search tools or cybersecurity tips...',
                          prefixIcon: const Icon(
                            Icons.search_rounded,
                            color: AppTheme.lightBlue,
                          ),
                          suffixIcon: _query.isNotEmpty
                              ? IconButton(
                                  onPressed: () {
                                    _searchController.clear();
                                    setState(() => _query = '');
                                  },
                                  icon: const Icon(
                                    Icons.close_rounded,
                                    color: AppTheme.textMuted,
                                  ),
                                )
                              : null,
                        ),
                      ),
                      const SizedBox(height: 20),
                      const Text(
                        'Security Tools',
                        style: TextStyle(
                          color: AppTheme.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 12),
                      if (filteredFeatures.isEmpty)
                        const Padding(
                          padding: EdgeInsets.symmetric(vertical: 12),
                          child: Text(
                            'No matching tools found.',
                            style: TextStyle(color: AppTheme.textMuted),
                          ),
                        )
                      else
                        GridView.builder(
                          itemCount: filteredFeatures.length,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: crossAxisCount,
                            crossAxisSpacing: 12,
                            mainAxisSpacing: 12,
                            childAspectRatio: isWide ? 1.25 : 1.15,
                          ),
                          itemBuilder: (context, index) {
                            final feature = filteredFeatures[index];
                            return FeatureCard(
                              title: feature.title,
                              subtitle: feature.subtitle,
                              icon: feature.icon,
                              accent: feature.accent,
                              onTap: () {},
                            );
                          },
                        ),
                      const SizedBox(height: 24),
                      const Text(
                        'Cybersecurity Tips',
                        style: TextStyle(
                          color: AppTheme.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 12),
                      if (filteredTips.isEmpty)
                        const Padding(
                          padding: EdgeInsets.symmetric(vertical: 12),
                          child: Text(
                            'No matching tips found.',
                            style: TextStyle(color: AppTheme.textMuted),
                          ),
                        )
                      else
                        ...filteredTips.map(
                          (tip) => Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: TipCard(tip: tip),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
      bottomNavigationBar: NavigationBar(
        backgroundColor: AppTheme.navySurface,
        indicatorColor: AppTheme.lightBlue.withOpacity(0.2),
        selectedIndex: _selectedNavIndex,
        onDestinationSelected: (index) {
          setState(() => _selectedNavIndex = index);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded, color: AppTheme.lightBlue),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.radar_outlined),
            selectedIcon: Icon(Icons.radar_rounded, color: AppTheme.lightBlue),
            label: 'Scanner',
          ),
          NavigationDestination(
            icon: Icon(Icons.notifications_none_rounded),
            selectedIcon: Icon(
              Icons.notifications_rounded,
              color: AppTheme.lightBlue,
            ),
            label: 'Alerts',
          ),
          NavigationDestination(
            icon: Icon(Icons.settings_outlined),
            selectedIcon: Icon(
              Icons.settings_rounded,
              color: AppTheme.lightBlue,
            ),
            label: 'Settings',
          ),
        ],
      ),
    );
  }

  Widget _buildHeroBanner() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppTheme.navyLight, AppTheme.navySurface],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppTheme.lightBlue.withOpacity(0.35)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SecurityBadge(
            label: 'SHIELD ACTIVE',
            type: SecurityBadgeType.info,
          ),
          const SizedBox(height: 12),
          const Text(
            'Security Score: 86 / 100',
            style: TextStyle(
              color: AppTheme.white,
              fontSize: 24,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            AppConstants.tagline,
            style: TextStyle(
              color: AppTheme.lightBlueSoft,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 16),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: 0.86,
              minHeight: 8,
              backgroundColor: AppTheme.navyDark.withOpacity(0.7),
              valueColor: const AlwaysStoppedAnimation<Color>(
                AppTheme.lightBlue,
              ),
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.radar_rounded, size: 18),
            label: const Text('Run Quick Scan'),
          ),
        ],
      ),
    );
  }
}
