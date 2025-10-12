# 📱 Bill Management App

A comprehensive Flutter-based billing and invoice management application for small to medium businesses.

[![Flutter Version](https://img.shields.io/badge/Flutter-3.0%2B-blue)](https://flutter.dev)
[![Dart Version](https://img.shields.io/badge/Dart-3.0%2B-blue)](https://dart.dev)
[![Platform](https://img.shields.io/badge/Platform-Android%20%7C%20iOS-green)](https://github.com)

---

## ✨ Features

### 📊 Dashboard
- Real-time business statistics
- Recent invoices overview
- Quick action buttons
- Beautiful UI with Material Design 3

### 👥 Customer Management
- Add and manage customers
- Import contacts from phone
- Duplicate detection
- Search and filter customers
- Customer details with invoice history

### 📦 Product Management
- Create and manage products
- Track product usage
- Product revenue statistics
- Search functionality

### 🧾 Invoice Management
- Create professional invoices
- Multiple payment status tracking
- Invoice history
- Print/Share invoices
- Auto-calculation of totals

### 📈 Reports & Analytics
- Sales reports
- Customer insights
- Revenue tracking
- Payment status overview

---

## 🚀 Getting Started

### Prerequisites

- Flutter SDK 3.0+
- Dart SDK 3.0+
- Android Studio / VS Code
- Android SDK (for Android)
- Xcode (for iOS, Mac only)

### Installation

1. **Clone the repository:**
   ```bash
   git clone https://github.com/YOUR_USERNAME/bill_management.git
   cd bill_management
   ```

2. **Install dependencies:**
   ```bash
   flutter pub get
   ```

3. **Run the app:**
   ```bash
   flutter run
   ```

📖 **For detailed setup instructions, see [SETUP_GUIDE.md](SETUP_GUIDE.md)**

---

## 🏗️ Tech Stack

### Core
- **Framework:** Flutter 3.x
- **Language:** Dart 3.x
- **State Management:** Riverpod 2.x
- **Code Generation:** build_runner, freezed, json_serializable

### Database & Storage
- **Local Database:** Hive (NoSQL)
- **Secure Storage:** flutter_secure_storage
- **Shared Preferences:** shared_preferences

### UI/UX
- **Design System:** Material Design 3
- **Charts:** fl_chart
- **Icons:** Material Icons
- **Animations:** Lottie

### Platform Integration
- **Contacts:** flutter_contacts
- **Permissions:** permission_handler
- **Notifications:** flutter_local_notifications
- **File Picker:** file_picker
- **PDF Generation:** pdf (planned)

---

## 📂 Project Structure

```
lib/
├── core/                    # Core utilities and configurations
│   ├── constants/          # App constants
│   ├── theme/              # Theme configurations
│   └── validators/         # Data validators
│
├── features/               # Feature modules (feature-first architecture)
│   ├── auth/              # Authentication
│   ├── customers/         # Customer management
│   ├── dashboard/         # Dashboard & home
│   ├── invoices/          # Invoice management
│   ├── products/          # Product management
│   ├── reports/           # Reports & analytics
│   └── settings/          # App settings
│
├── shared/                 # Shared resources
│   ├── models/            # Data models
│   ├── services/          # Business logic services
│   ├── widgets/           # Reusable widgets
│   └── extensions/        # Dart extensions
│
├── routes/                 # App routing
└── main.dart              # App entry point
```

---

## 🎨 Architecture

This project follows **Clean Architecture** principles with **Feature-First** organization:

```
Feature Module Structure:
├── screens/      # UI screens
├── widgets/      # Feature-specific widgets
├── providers/    # State management (Riverpod)
└── models/       # Feature-specific models (if any)
```

**Key Principles:**
- ✅ Separation of Concerns
- ✅ Dependency Injection
- ✅ Single Responsibility
- ✅ Testability
- ✅ Scalability

---

## 🔧 Configuration

### Android Configuration

Minimum SDK: **API 21** (Android 5.0)  
Target SDK: **API 34** (Android 14)

**Files to configure:**
- `android/app/build.gradle.kts` - App configuration
- `android/local.properties` - SDK location (auto-generated, not in git)

### iOS Configuration

Minimum iOS Version: **12.0**

**Files to configure:**
- `ios/Runner/Info.plist` - App permissions and settings
- `ios/Podfile` - CocoaPods dependencies

---

## 🔐 Permissions

### Android
- **READ_CONTACTS** - Import customers from contacts
- **WRITE_EXTERNAL_STORAGE** - Save invoices/reports
- **INTERNET** - Future cloud sync (optional)

### iOS
- **Contacts** - Import customers from contacts
- **Photo Library** - Attach images to invoices (planned)

All permissions are requested at runtime with proper user prompts.

---

## 🧪 Testing

```bash
# Run all tests
flutter test

# Run tests with coverage
flutter test --coverage

# Run specific test file
flutter test test/customer_test.dart
```

---

## 📦 Building

### Debug Build (Development)
```bash
flutter run
```

### Release Build (Android)
```bash
# APK
flutter build apk --release

# App Bundle (for Play Store)
flutter build appbundle --release
```

### Release Build (iOS)
```bash
flutter build ios --release
```

---

## 🤝 Contributing

We welcome contributions! Please follow these steps:

1. **Fork the repository**

2. **Create a feature branch:**
   ```bash
   git checkout -b feature/amazing-feature
   ```

3. **Commit your changes:**
   ```bash
   git commit -m "feat: add amazing feature"
   ```

4. **Push to the branch:**
   ```bash
   git push origin feature/amazing-feature
   ```

5. **Open a Pull Request**

### Coding Standards

- Follow [Dart style guide](https://dart.dev/guides/language/effective-dart/style)
- Use meaningful commit messages (Conventional Commits)
- Add tests for new features
- Run `flutter analyze` before committing
- Format code with `dart format lib/`

---

## 📝 Code Quality

### Linting
```bash
flutter analyze
```

### Formatting
```bash
dart format lib/
```

### Code Generation
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

---

## 🐛 Known Issues

1. **ScrollController Warning** - Fixed in v2.0
2. **Empty Name RangeError** - Fixed in v2.0

For current issues, check [GitHub Issues](https://github.com/YOUR_USERNAME/bill_management/issues)

---

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

---

## 👥 Team

- **Project Lead:** [Your Name]
- **Developers:** [Team Members]

---

## 📞 Support

- **Issues:** [GitHub Issues](https://github.com/YOUR_USERNAME/bill_management/issues)
- **Email:** your.email@example.com
- **Documentation:** [SETUP_GUIDE.md](SETUP_GUIDE.md)

---

## 🗺️ Roadmap

### Current Version (v2.0)
- ✅ Customer Management
- ✅ Product Management
- ✅ Invoice Creation
- ✅ Dashboard
- ✅ Data Validation
- ✅ Duplicate Detection

### Upcoming Features (v2.1)
- ⏳ PDF Invoice Generation
- ⏳ Email Invoice
- ⏳ Payment Integration
- ⏳ Cloud Backup
- ⏳ Multi-user Support
- ⏳ Advanced Reports

### Future Plans (v3.0)
- 🔮 Expense Tracking
- 🔮 Tax Calculations
- 🔮 Inventory Management
- 🔮 Customer Portal
- 🔮 Mobile POS

---

## 📸 Screenshots

_Coming soon..._

---

## 🙏 Acknowledgments

- [Flutter Team](https://flutter.dev) - Amazing framework
- [Riverpod](https://riverpod.dev) - State management
- [Hive](https://docs.hivedb.dev) - Fast local database
- [Material Design](https://m3.material.io) - UI guidelines

---

## 📊 Stats

![GitHub stars](https://img.shields.io/github/stars/YOUR_USERNAME/bill_management?style=social)
![GitHub forks](https://img.shields.io/github/forks/YOUR_USERNAME/bill_management?style=social)
![GitHub watchers](https://img.shields.io/github/watchers/YOUR_USERNAME/bill_management?style=social)

---

**Made with ❤️ using Flutter**
