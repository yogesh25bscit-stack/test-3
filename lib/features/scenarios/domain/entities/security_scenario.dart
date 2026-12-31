class SecurityScenario {
  final String title;
  final String situation;
  final List<String> options;
  final int correctIndex;
  final String explanation;

  const SecurityScenario({
    required this.title,
    required this.situation,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });

  static const List<SecurityScenario> scenarios = [
    SecurityScenario(
      title: 'Urgent Bank KYC SMS',
      situation:
          'You receive an SMS: "Your bank account will be blocked in 2 hours. Update KYC at http://kyc-bank-verify.xyz immediately." What should you do?',
      options: [
        'Click the link and enter your login details',
        'Ignore the link and check directly inside your official bank app',
        'Reply to the SMS with your account number',
      ],
      correctIndex: 1,
      explanation:
          'Banks never ask for KYC updates or passwords through shortened or suspicious SMS links. Always open the official app or call the verified customer care number.',
    ),
    SecurityScenario(
      title: 'UPI Collect Request Scam',
      situation:
          'A buyer on a marketplace sends you a UPI collect request saying "Enter your UPI PIN to receive ₹5,000." What is the safe action?',
      options: [
        'Enter your PIN to accept the payment',
        'Decline the request — you never need a PIN to receive money',
        'Share your OTP with the buyer to verify',
      ],
      correctIndex: 1,
      explanation:
          'UPI PIN is only required to SEND money, never to receive it. Entering your PIN approves a debit from your account.',
    ),
    SecurityScenario(
      title: 'Leaked Password Alert',
      situation:
          'BREACHLY alerts you that your email and password from an old shopping site appeared in a breach. You used that same password for Gmail. What do you do first?',
      options: [
        'Wait until someone logs into Gmail',
        'Change your Gmail password immediately and enable 2FA',
        'Delete the shopping app only',
      ],
      correctIndex: 1,
      explanation:
          'Attackers test leaked email/password pairs across major services like Gmail (credential stuffing). Securing your email with a unique password and 2FA prevents account takeover.',
    ),
    SecurityScenario(
      title: 'Free Airport Wi-Fi',
      situation:
          'You are connected to open public Wi-Fi at an airport and need to transfer money urgently. What is the safest approach?',
      options: [
        'Switch to mobile data or use a trusted VPN',
        'Complete the transfer quickly on public Wi-Fi',
        'Disable your phone lock screen for faster access',
      ],
      correctIndex: 0,
      explanation:
          'Open public Wi-Fi networks can be intercepted by attackers on the same network. Mobile data or a trusted VPN encrypts your connection.',
    ),
  ];
}
