class FaqItem {
  final String question;
  final String answer;

  const FaqItem({
    required this.question,
    required this.answer,
  });

  static const List<FaqItem> faqs = [
    FaqItem(
      question: 'Do I need to create an account to use BREACHLY?',
      answer:
          'No. BREACHLY works completely offline in Guest Mode. Cloud backup login is strictly optional.',
    ),
    FaqItem(
      question: 'How is my risk level calculated?',
      answer:
          'The Risk Assessment questionnaire evaluates your password hygiene, 2FA usage, phishing exposure, update habits, and Wi-Fi safety to produce Low, Moderate, High, or Critical results.',
    ),
    FaqItem(
      question: 'Are my quiz scores and checklist saved?',
      answer:
          'Yes. Progress is stored locally on your device, and you can delete all local data anytime inside Security & Privacy settings.',
    ),
    FaqItem(
      question: 'How do I report cyber financial fraud in India?',
      answer:
          'Call the national helpline 1930 immediately or submit a complaint online at https://cybercrime.gov.in/.',
    ),
  ];
}

class OfficialCyberLink {
  final String title;
  final String url;

  const OfficialCyberLink({
    required this.title,
    required this.url,
  });

  static const List<OfficialCyberLink> links = [
    OfficialCyberLink(
      title: 'National Cyber Crime Reporting Portal',
      url: 'https://cybercrime.gov.in/',
    ),
    OfficialCyberLink(
      title: 'CERT-In (Indian Computer Emergency Response Team)',
      url: 'https://www.cert-in.org.in/',
    ),
    OfficialCyberLink(
      title: 'MeitY — Ministry of Electronics & IT',
      url: 'https://www.meity.gov.in/',
    ),
    OfficialCyberLink(
      title: 'India Code — Official Laws Repository',
      url: 'https://www.indiacode.nic.in/',
    ),
  ];
}
