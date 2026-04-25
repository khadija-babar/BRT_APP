BRT Peshawar – Zu Flutter App
A full Flutter mobile app replicating the BRT Peshawar web application (Flask + HTML).
---
Project Structure
```
brt_peshawar/
├── lib/
│   ├── main.dart                    ← Entry point + auth gate
│   ├── models/
│   │   ├── user.dart                ← User model (≈ SQLAlchemy User)
│   │   ├── route_model.dart         ← All 10 BRT routes + station data
│   │   └── bus_model.dart           ← Bus capacity data + occupancy logic
│   ├── screens/
│   │   ├── login_screen.dart        ← Login page (≈ login.html)
│   │   ├── signup_screen.dart       ← Signup page (≈ signup.html)
│   │   └── dashboard_screen.dart    ← Main shell with AppBar + BottomNav
│   ├── pages/
│   │   ├── home_page.dart           ← Home tab (≈ #homePage)
│   │   ├── trip_planner_page.dart   ← Trip Planner tab (≈ #tripPage)
│   │   └── bus_capacity_page.dart   ← Bus Capacity tab (≈ #capacityPage)
│   ├── services/
│   │   ├── auth_service.dart        ← Login/Signup/Logout logic (≈ Flask routes)
│   │   └── database_service.dart    ← SQLite wrapper (≈ Flask-SQLAlchemy)
│   ├── widgets/
│   │   ├── brt_logo.dart            ← ZU SVG logo widget
│   │   └── flash_message.dart       ← Snackbar flash messages (≈ flash())
│   └── utils/
│       └── constants.dart           ← Colors (#0b3618, #1a5c2e, #00a896) + theme
├── pubspec.yaml
└── README.md
```
---
Prerequisites
Tool	Version	Install
Flutter SDK	≥ 3.10	https://docs.flutter.dev/get-started/install
Dart SDK	≥ 3.1 (bundled with Flutter)	—
VS Code	Latest	https://code.visualstudio.com
Flutter & Dart VS Code extensions	Latest	VS Code Marketplace
Android Studio / Xcode	For emulators	See Flutter docs
---
Setup in VS Code
Step 1 – Open the project
```
File → Open Folder → select the `brt_peshawar` folder
```
Step 2 – Install dependencies
Open the VS Code Terminal (`Ctrl+`` ` or `View → Terminal`) and run:
```bash
flutter pub get
```
Step 3 – Choose a device
Press `F1` → Flutter: Select Device, OR
Click the device name in the bottom-right status bar.
Options: Android Emulator, iOS Simulator, Chrome (web), or a physical device.
Step 4 – Run the app
```bash
flutter run
```
Or press F5 in VS Code.
---
Running on Specific Platforms
```bash
# Android emulator / physical device
flutter run -d android

# iOS simulator (macOS only)
flutter run -d ios

# Chrome (web)
flutter run -d chrome

# List all available devices
flutter devices
```
---
Building a Release APK (Android)
```bash
flutter build apk --release
# Output: build/app/outputs/flutter-apk/app-release.apk
```
Building an App Bundle (Play Store)
```bash
flutter build appbundle --release
```
---
Feature Mapping: Web → Flutter
Web (Flask / JS)	Flutter
Flask `session`	`SharedPreferences`
`SQLAlchemy` + SQLite	`sqflite` + `DatabaseService`
`werkzeug` password hash	SHA-256 via `crypto` package
`flash()` messages	`ScaffoldMessenger.showSnackBar`
CSS gradient `#0b3618 → #1a5c2e`	`LinearGradient` in `AppColors`
`.glass-card`	White container with `BoxShadow` + `BorderRadius`
Navbar tabs (Home / Trip / Capacity)	`NavigationBar` with 3 destinations
`setInterval(updateBusCapacity, 30000)`	`Timer.periodic(30 seconds)`
Trip planner JS logic	`_TripPlannerPageState` with `findRoutes()`
Station timeline	Custom `_StationTimelineItem` widget
---
Dependencies (pubspec.yaml)
Package	Purpose
`sqflite`	SQLite database (local user storage)
`path`	DB file path resolution
`crypto`	SHA-256 password hashing
`shared_preferences`	Persistent login session
---
Notes
No server needed – all data (auth + routes) is local.
The app opens to Login or Dashboard depending on whether a session exists.
Bus capacity auto-refreshes every 30 seconds (same as the web version).
All 10 BRT routes and their stations are identical to 