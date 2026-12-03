
# Mobile Application Development with Flutter 1 — KBTU, 2026

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=flat-square&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=flat-square&logo=dart&logoColor=white)
![Android](https://img.shields.io/badge/Android-3DDC84?style=flat-square&logo=android&logoColor=white)
![iOS](https://img.shields.io/badge/iOS-000000?style=flat-square&logo=apple&logoColor=white)
![Tests](https://img.shields.io/badge/Tests-10%2F10-success?style=flat-square)

Laboratory works and practical assignments for the **Mobile Application Development with Flutter 1** course at KBTU.

---

## Main Project — Users

A Flutter mobile application that displays users from a REST API, supports offline caching, secure token storage and persistent application settings.

**[Source Code](lab13/users_api) · [Download APK](https://github.com/softtwss/flutter_2026_assiya/releases/tag/v1.0.1)**

### Screenshots

| Users List | Offline Mode |
|:---:|:---:|
| <img src="docs/users.png" width="280"> | <img src="docs/no_wifi.png" width="280"> |

| Fake Repository & Dark Mode | User Details |
|:---:|:---:|
| <img src="docs/fake_repo.png" width="280"> | <img src="docs/user_details.png" width="280"> |

### Key Features

- REST API integration with JSONPlaceholder
- User list and detailed user profiles
- User creation with form validation
- Demo authentication and secure token storage
- Offline caching and retry functionality
- Dark mode and persistent settings
- City filtering
- Profile photo and camera permissions
- Fake repository for development and testing
- Local, staging and production environments
- Custom application icon and splash screen
- Signed Android release with Dart obfuscation

---

## Architecture

The application follows a feature-based architecture with separation of presentation, business logic and data access.

| Layer | Responsibility |
|---|---|
| Presentation | Flutter widgets and application screens |
| State Management | Provider and ChangeNotifier |
| Data | Repository pattern and REST API |
| Storage | Offline cache, SharedPreferences and Secure Storage |
| Testing | Unit and widget tests |

### Project Structure

```text
lib/
├── core/
│   ├── api/
│   ├── storage/
│   └── env.dart
├── features/
│   ├── auth/
│   ├── users/
│   ├── settings/
│   ├── profile/
│   └── about/
└── main.dart

test/
env/
assets/
```

---

## Getting Started

### Installation

```bash
git clone https://github.com/softtwss/flutter_2026_assiya.git
cd flutter_2026_assiya/lab13/users_api
flutter pub get
```

### Run the Application

```bash
flutter run
```

### Run with Fake Data

```bash
flutter run --dart-define=USE_FAKES=true
```

### Local Environment

```bash
flutter run --dart-define-from-file=env/local.json
```

### Production Build

```bash
flutter build apk --release --dart-define-from-file=env/prod.json
```

Release builds require a locally configured Android signing key.

---

## Android Release

![Release](https://img.shields.io/badge/Release-v1.0.1-blue?style=flat-square)
![Build](https://img.shields.io/badge/Build-2-success?style=flat-square)

**[Download Users — v1.0.1+2](https://github.com/softtwss/flutter_2026_assiya/releases/tag/v1.0.1)**

| Application Information | Value |
|---|---|
| Application Name | Users |
| Version | 1.0.1+2 |
| Application ID | kz.kbtu.assiya.usersapi |
| Environment | Production |
| API Host | jsonplaceholder.typicode.com |

### Build Results

| Artifact | Size |
|---|---:|
| Debug APK | 155 MiB |
| Universal Release APK | 53.6 MB |
| ARM64 Release APK | 17.9 MB |
| ARMv7 Release APK | 15.1 MB |
| x86_64 Release APK | 19.4 MB |
| Android App Bundle | 52.4 MB |

The release uses Android application signing, Dart obfuscation and ABI-specific builds.

Signing credentials and debug symbols are stored locally and excluded from version control.

---

## Quality Assurance

| Check | Result |
|---|---|
| Flutter Analyze | No issues found |
| Unit and Widget Tests | 10/10 passed |
| Architecture Layer Check | Passed |
| Android Release Build | Successful |
| Android App Bundle | Successful |
| GitHub Release | Published |

Run quality checks:

```bash
flutter analyze
flutter test
bash tool/check_layers.sh
```

---

## Course Practices

| Practice | Source Code |
|---|---|
| Practice 1 | [Lab 0](lab0) |
| Practice 2 | [Lab 1](lab1/lib/week02) |
| Practice 3 | [Lab 2](lab2) |
| Practice 4 | [Lab 3](lab3) |
| Practice 5 | [Lab 4](lab4) |
| Practice 6 | [Lab 5](lab5) |
| Practice 7 | [Lab 6](lab6) |
| Practice 8 | [Lab 7](lab7) |
| Practice 9 | [Lab 8](lab8) |
| Practice 10 | [Lab 9](lab9) |
| Practice 11 | [Lab 10](lab10/users_api) |
| Practice 12 | [Lab 11](lab11/users_api) |
| Practice 13 | [Lab 12](lab12) |
| Practice 14 | [Lab 13](lab13/users_api) |

---

## Technologies

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![Provider](https://img.shields.io/badge/Provider-6750A4?style=for-the-badge)
![REST API](https://img.shields.io/badge/REST_API-009688?style=for-the-badge)
![Git](https://img.shields.io/badge/Git-F05032?style=for-the-badge&logo=git&logoColor=white)
![GitHub](https://img.shields.io/badge/GitHub-181717?style=for-the-badge&logo=github&logoColor=white)

---

## Author

**Assiya Kengesbay**

Kazakh-British Technical University  
School of Information Technology and Engineering (SITE)  
Information Systems — 4th year  
Almaty, Kazakhstan

[GitHub Profile](https://github.com/softtwss)

---

*Mobile Application Development with Flutter 1 · KBTU · 2026*
