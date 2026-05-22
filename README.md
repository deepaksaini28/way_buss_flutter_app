# Way Buss

[![Flutter](https://img.shields.io/badge/Flutter-3.11.4-blue.svg)](https://flutter.dev/)
[![Dart](https://img.shields.io/badge/Dart-3.0.0-blue.svg)](https://dart.dev/)

A comprehensive Flutter application for bus management system, designed to streamline transportation services with role-based access for students, drivers, and administrators.

## 🚀 Features

### 👤 User Roles & Authentication
- **Student Dashboard**: View bus routes, manage passes, track trips
- **Driver Dashboard**: Manage assigned routes and trips
- **Admin Dashboard**: Full system management including users, buses, routes, and reports
- Local authentication system (Firebase integration removed for privacy)

### 🚌 Bus Management
- Bus route planning and management
- Real-time trip tracking
- Bus pass issuance and validation
- Location-based services with geolocation

### 📊 Admin Features
- User management (students, drivers)
- Bus fleet management
- Route optimization
- Comprehensive reporting system
- Notification management

### 🗺️ Maps & Location
- Google Maps integration for route visualization
- Real-time location tracking
- Geolocation services for accurate positioning

## 🛠️ Tech Stack

- **Framework**: Flutter
- **Language**: Dart
- **State Management**: Provider
- **Maps**: Google Maps Flutter
- **Location**: Geolocator
- **Networking**: HTTP & Socket.IO
- **UI**: Material Design 3

## 📱 Screenshots

<!-- Add screenshots here when available -->
*Screenshots will be added soon*

## 🚀 Installation

### Prerequisites
- Flutter SDK (3.11.4 or higher)
- Dart SDK (3.0.0 or higher)
- Android Studio / VS Code with Flutter extensions
- Android/iOS device or emulator

### Setup Instructions

1. **Clone the repository**
   ```bash
   git clone https://github.com/deepaksaini28/way_buss_flutter_app.git
   cd way-buss
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Configure API Keys**
   - Add your Google Maps API key to `android/app/src/main/AndroidManifest.xml`
   - Add your Google Maps API key to `ios/Runner/Info.plist`

4. **Run the app**
   ```bash
   flutter run
   ```

### Build for Production

**Android APK:**
```bash
flutter build apk --release
```

**iOS (on macOS):**
```bash
flutter build ios --release
```

## 📁 Project Structure

```
lib/
├── main.dart                 # App entry point
├── models/                   # Data models
│   ├── user.dart
│   ├── bus_pass.dart
│   ├── bus_route.dart
│   ├── trip.dart
│   └── notification_model.dart
├── providers/                # State management
│   ├── auth_provider.dart
│   ├── trip_provider.dart
│   ├── bus_pass_provider.dart
│   └── user_management_provider.dart
├── screens/                  # UI screens
│   ├── auth/
│   ├── student/
│   ├── driver/
│   └── admin/
├── services/                 # Business logic
├── utils/                    # Utilities
└── widgets/                  # Reusable widgets
```

## 🔧 Configuration

### Environment Setup
- The app uses local authentication (no backend required)
- Google Maps integration requires API keys
- Socket.IO for real-time communication

### API Keys Setup
1. Get Google Maps API key from [Google Cloud Console](https://console.cloud.google.com/)
2. Enable Maps SDK for Android and iOS
3. Add the key to platform-specific files

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📝 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- Flutter team for the amazing framework
- Google Maps for location services
- Open source community for various packages

## 📞 Support

For support, email support@waybuss.com or create an issue in this repository.

---

**Note**: This app was originally designed with Firebase integration, but Firebase dependencies have been removed for privacy and local development purposes. Authentication is now handled locally.
