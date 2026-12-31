# BREACHLY

A Flutter Android application built with **Clean Architecture** and APK build support.

## Architecture

```text
lib/
├── main.dart
├── app.dart
├── core/
│   ├── constants/
│   ├── theme/
│   ├── routes/
│   ├── errors/
│   └── utils/
└── features/
    └── dashboard/
        ├── data/
        ├── domain/
        └── presentation/
```

## Build APK

```bash
flutter pub get
flutter build apk --release
```
