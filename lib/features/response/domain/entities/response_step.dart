class ResponseStep {
  final int stepNumber;
  final String title;
  final String description;
  final String timeframe;

  const ResponseStep({
    required this.stepNumber,
    required this.title,
    required this.description,
    required this.timeframe,
  });

  static const List<ResponseStep> steps = [
    ResponseStep(
      stepNumber: 1,
      title: 'Confirm What Was Exposed',
      description:
          'Identify which email, account, card, or personal detail was part of the breach and note the source.',
      timeframe: 'Immediate',
    ),
    ResponseStep(
      stepNumber: 2,
      title: 'Change Compromised Passwords',
      description:
          'Reset the password for the affected account and any other service where you reused the same password.',
      timeframe: 'Within 15 mins',
    ),
    ResponseStep(
      stepNumber: 3,
      title: 'Enable Two-Factor Authentication (2FA)',
      description:
          'Turn on an authenticator app or security key to block unauthorized sign-ins even with a leaked password.',
      timeframe: 'Within 30 mins',
    ),
    ResponseStep(
      stepNumber: 4,
      title: 'Log Out Unknown Sessions',
      description:
          'Open your account security settings and sign out of all unrecognized devices, browsers, and third-party apps.',
      timeframe: 'Same hour',
    ),
    ResponseStep(
      stepNumber: 5,
      title: 'Secure Financial Accounts',
      description:
          'If payment details were leaked, freeze your card, notify your bank, and monitor recent transactions.',
      timeframe: 'Same day',
    ),
    ResponseStep(
      stepNumber: 6,
      title: 'Report & Monitor',
      description:
          'File a report on cybercrime.gov.in (or call 1930 in India) for financial fraud, and watch for phishing emails.',
      timeframe: 'Within 24 hrs',
    ),
  ];
}
