import '../domain/entities/security_report.dart';

class ReportFormatter {
  ReportFormatter._();

  static String toPlainDocument(SecurityReport report) {
    final buffer = StringBuffer()
      ..writeln('BREACHLY SECURITY ASSESSMENT REPORT')
      ..writeln('====================================')
      ..writeln('Generated: ${report.generatedAt.toIso8601String()}')
      ..writeln('Risk Level: ${report.riskLevel.toUpperCase()}')
      ..writeln('Score: ${report.score} / ${report.maxScore}')
      ..writeln()
      ..writeln('RECOMMENDATIONS')
      ..writeln('---------------');

    for (var i = 0; i < report.recommendations.length; i++) {
      final item = report.recommendations[i];
      buffer
        ..writeln('${i + 1}. [${item.priority}] ${item.title}')
        ..writeln('   ${item.description}')
        ..writeln();
    }

    buffer.writeln('Stay safe — Monitor. Detect. Protect.');
    return buffer.toString();
  }
}
