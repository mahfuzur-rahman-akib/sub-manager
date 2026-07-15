# Project

Email test@gmail.com
Pin 1234

---

## Project Overview

This Flutter project is built using **Clean Architecture** and **Flutter Bloc**, focusing on  
**scalability, maintainability, and reusability**.

### Key Highlights

- Localization support
- Reusable UI components
- Modular and clean project structure
- Multi-flavor configuration (development, staging, production)

The project supports **Android, iOS, Web, and Windows** platforms.

---

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (>=3.35.0)
- Dart SDK (>=3.9.0 <4.0.0)
- Android Studio or VS Code
- Android Emulator or Physical Device

---

## 📦 Install Dependencies

Run the following commands to install dependencies and generate required files:

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs

Run Command : 
# Development
flutter run --flavor development --target lib/main_development.dart

# Staging
flutter run --flavor staging --target lib/main_staging.dart

# Production
flutter run --flavor production --target lib/main_production.dart

📌 Notes
Always run build_runner after modifying models, routes, or freezed classes.

Structure
.
└── lib/
    ├── core/
    │   ├── helper
    │   ├── constants
    │   └── error
    ├── data/
    │   ├── data_source
    │   ├── model
    │   └── repository_impl
    ├── domain/
    │   ├── entity
    │   ├── repository
    │   └── use_cases
    ├── gen/
    ├── l10n/
    ├── presentation/
    │   ├── screen/
    │   │   ├── cubit
    │   │   └── screen_ui
    │   ├── theme
    │   └── widgets
    ├── main_development.dart
    ├── main_staging.dart
    └── main_production.dart