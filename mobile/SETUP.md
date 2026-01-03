# KASSIRA Mobile Setup Guide

## Prerequisites

- Flutter SDK 3.0+
- Android Studio / Xcode
- VS Code (recommended)

## Installation Steps

### 1. Install Dependencies

```bash
cd mobile
flutter pub get
```

### 2. Configure API Endpoint

Edit `lib/core/constants/api_constants.dart`:

```dart
static const String baseUrl = 'http://YOUR_IP:8000/api';
```

For Android emulator: `http://10.0.2.2:8000/api`
For iOS simulator: `http://localhost:8000/api`
For physical device: `http://YOUR_LOCAL_IP:8000/api`

### 3. Run the App

```bash
flutter run
```

Or select device in VS Code and press F5.

## Default Login

- Email: admin@kassira.com
- Password: password

## Project Structure

```
lib/
├── core/
│   ├── constants/      # API endpoints, app constants
│   ├── theme/          # Colors, typography, theme
│   └── routes/         # Navigation routes
├── features/
│   ├── auth/           # Login, splash
│   ├── dashboard/      # Home dashboard
│   ├── pos/            # Point of sale
│   ├── products/       # Product management
│   ├── inventory/      # Stock management
│   └── reports/        # Sales reports
└── main.dart           # App entry point
```

## Features

- ✅ Clean Architecture
- ✅ Riverpod State Management
- ✅ Offline-first with Hive
- ✅ Material 3 Design
- ✅ Smooth Animations
- ✅ Modern UI/UX

## Build for Production

### Android
```bash
flutter build apk --release
```

### iOS
```bash
flutter build ios --release
```

## Troubleshooting

### Dependency Issues
```bash
flutter clean
flutter pub get
```

### Build Issues
```bash
flutter doctor
```

Fix any issues reported by Flutter Doctor.
