import 'package:flutter/material.dart';

class LegalResource {
  final String title;
  final String category;
  final String summary;
  final List<String> highlights;
  final String officialUrl;
  final String officialLabel;
  final IconData icon;

  const LegalResource({
    required this.title,
    required this.category,
    required this.summary,
    required this.highlights,
    required this.officialUrl,
    required this.officialLabel,
    required this.icon,
  });

  static const List<LegalResource> resources = [
    LegalResource(
      title: 'Digital Personal Data Protection Act, 2023',
      category: 'DPDP Act',
      summary:
          'India\'s primary law governing the processing of digital personal data, balancing individual privacy rights with lawful data processing.',
      highlights: [
        'Requires clear, informed consent before collecting personal data',
        'Mandates data breach notification to the Data Protection Board and users',
        'Prescribes strict penalties for failure to safeguard personal data',
      ],
      officialUrl: 'https://www.meity.gov.in/',
      officialLabel: 'MeitY Official Portal',
      icon: Icons.gavel_rounded,
    ),
    LegalResource(
      title: 'Information Technology Act, 2000',
      category: 'IT Act',
      summary:
          'Legal framework for electronic governance, cybercrimes, and compensation for negligence in protecting sensitive personal data (Section 43A & 72A).',
      highlights: [
        'Covers hacking, identity theft, and unauthorized data access',
        'Defines Sensitive Personal Data or Information (SPDI) Rules',
        'Provides penalties for wrongful disclosure of personal information',
      ],
      officialUrl: 'https://www.indiacode.nic.in/',
      officialLabel: 'India Code Official Repository',
      icon: Icons.policy_outlined,
    ),
    LegalResource(
      title: 'Your Privacy Rights in India',
      category: 'Citizen Rights',
      summary:
          'Recognized as a fundamental right under Article 21 of the Constitution (Puttaswamy judgment) and reinforced by the DPDP Act.',
      highlights: [
        'Right to access information about how your data is processed',
        'Right to correction, completion, and erasure of personal data',
        'Right to grievance redressal and to nominate a representative',
      ],
      officialUrl: 'https://www.cert-in.org.in/',
      officialLabel: 'CERT-In Cyber Security Portal',
      icon: Icons.verified_user_outlined,
    ),
    LegalResource(
      title: 'Report Cyber Crime & Breaches',
      category: 'Reporting',
      summary:
          'If your data, bank account, or identity is compromised, report the incident immediately through India\'s official cybercrime portal.',
      highlights: [
        '24/7 online reporting for financial fraud and cyber incidents',
        'National helpline number: 1930 (Cyber Financial Fraud)',
        'Track complaint status directly on the portal',
      ],
      officialUrl: 'https://cybercrime.gov.in/',
      officialLabel: 'National Cyber Crime Reporting Portal',
      icon: Icons.report_gmailerrorred_rounded,
    ),
  ];
}
