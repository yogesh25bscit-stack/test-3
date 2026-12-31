import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/cyber_card.dart';
import '../../../../core/widgets/security_badge.dart';
import '../../data/report_formatter.dart';
import '../../domain/entities/security_report.dart';

class PdfReportPage extends StatelessWidget {
  final String riskLevel;
  final int score;
  final int maxScore;

  const PdfReportPage({
    super.key,
    this.riskLevel = 'Moderate',
    this.score = 8,
    this.maxScore = 18,
  });

  @override
  Widget build(BuildContext context) {
    final report = SecurityReport.fromAssessment(
      riskLevel: riskLevel,
      score: score,
      maxScore: maxScore,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('PDF Security Report'),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            CyberCard(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'BREACHLY',
                        style: TextStyle(
                          color: AppTheme.lightBlue,
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 2,
                        ),
                      ),
                      SecurityBadge(
                        label: '${report.riskLevel.toUpperCase()} RISK',
                        type: SecurityBadgeType.info,
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Security Assessment Report',
                    style: TextStyle(
                      color: AppTheme.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Score: ${report.score} / ${report.maxScore}',
                    style: const TextStyle(
                      color: AppTheme.lightBlueSoft,
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const Divider(height: 28, color: AppTheme.navyLight),
                  const Text(
                    'Recommendations',
                    style: TextStyle(
                      color: AppTheme.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 10),
                  ...report.recommendations.map(
                    (item) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(
                            Icons.check_circle_outline_rounded,
                            size: 18,
                            color: AppTheme.lightBlue,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '${item.title} (${item.priority})',
                                  style: const TextStyle(
                                    color: AppTheme.white,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  item.description,
                                  style: const TextStyle(
                                    color: AppTheme.textMuted,
                                    fontSize: 12,
                                    height: 1.35,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  final text = ReportFormatter.toPlainDocument(report);
                  Clipboard.setData(ClipboardData(text: text));
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                        'Report copied! Ready to export or share as PDF.',
                      ),
                      backgroundColor: AppTheme.navyLight,
                    ),
                  );
                },
                icon: const Icon(Icons.picture_as_pdf_rounded, size: 18),
                label: const Text('Export / Copy Report'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
