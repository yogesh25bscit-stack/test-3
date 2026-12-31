# BREACHLY

A complete Flutter Android cybersecurity application built with **Clean Architecture**, offline-first storage, multi-language support (**English, Tamil, Hindi**), and APK build support.

## Features

1. **Splash Screen & Onboarding** — animated logo/tagline and interactive walkthrough (`Skip`, `Next`, `Get Started`).
2. **Home Dashboard** — responsive navy/white/light-blue UI, security score banner, feature cards, search, tips, and bottom navigation.
3. **Data Breach Awareness** — what a breach is, causes, effects, and prevention methods.
4. **Types of Breaches** — password leaks, financial exposure, identity theft, and unauthorized access.
5. **Legal Awareness** — Indian data protection laws (DPDP Act 2023, IT Act 2000), citizen privacy rights, and official links.
6. **Breach Response & Checklist** — step-by-step recovery checklist with saved progress, custom tasks, and reset.
7. **Risk Assessment & Action Plan** — questionnaire generating Low/Moderate/High/Critical results with personalized recommendations.
8. **Learning Center** — lessons on passwords, phishing, safe digital banking/UPI, and online privacy.
9. **Real-World Scenarios** — interactive cybersecurity situations with instant explanations.
10. **Quiz System** — 52 cybersecurity questions with live scoring and saved history.
11. **Global Search** — search across lessons, legal info, safety guides, and breach types.
12. **Notifications** — daily security tips, reminders, and checklist notifications.
13. **PDF Reports** — assessment report preview and export/copy formatter.
14. **SQLite Offline Storage** — preferences, quiz scores, checklist progress, and assessment history.
15. **Optional Cloud Backup** — guest-first Firebase-ready sync with no compulsory registration.
16. **Security & Privacy** — input validation, secure storage abstraction, privacy controls, and full data deletion.
17. **Help Center** — FAQs, helpline `1930`, support info, and official portals.

## Build Android APK

```bash
flutter pub get
flutter test
flutter build apk --release
```
