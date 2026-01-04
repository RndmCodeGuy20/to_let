<div align="center">
  
# 🏠 To Let

**A modern, intelligent property management app for landlords and tenants**

[![Flutter](https://img.shields.io/badge/Flutter-3.10.4-02569B?logo=flutter)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-3.10.4-0175C2?logo=dart)](https://dart.dev)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

[Features](#-features) • [Screenshots](#-screenshots) • [Tech Stack](#-tech-stack) • [Getting Started](#-getting-started) • [Architecture](#-architecture)

</div>

---

## 🎯 Overview

**To Let** is a feature-rich Flutter application designed to streamline the rental property search and management process. With an intuitive Kanban-style board, smart OCR capabilities, and real-time updates, managing properties has never been easier.

## ✨ Features

### 🎴 Kanban Board Management
- **Drag & Drop Interface**: Seamlessly move properties between different status columns
- **Status Tracking**: Organize properties through stages: Lead → Called → Shortlisted → Visited
- **Real-time Updates**: Instant synchronization across all views using reactive streams
- **Visual Organization**: Color-coded cards for quick property identification

### 📸 Smart OCR Capture
- **Text Recognition**: Automatically extract property details from photos using ML Kit
- **Image Processing**: Capture property images with built-in camera integration
- **Data Parsing**: Intelligent extraction of owner info, rent, and addresses from images

### 📍 Location Intelligence
- **Geolocation**: Track property locations with precise coordinates
- **Distance Calculator**: Calculate distance from your current location to properties
- **Address Geocoding**: Convert addresses to coordinates and vice versa

### 💾 Persistent Storage
- **Local Database**: Powered by Drift (SQLite) for reliable offline-first storage
- **Data Sync**: Automatic synchronization of property changes
- **Export/Import**: Backup and restore your property data

### 🎨 Beautiful UI/UX
- **Material Design 3**: Modern, clean interface following latest design guidelines
- **Dark Mode**: Eye-friendly theme switching
- **Custom Typography**: Elegant Gilroy font family
- **Smooth Animations**: Polished micro-interactions throughout the app

## 📱 Screenshots

> *Coming soon - Add your app screenshots here*

## 🛠 Tech Stack

### Framework & Language
- **Flutter** 3.10.4+ - Cross-platform UI framework
- **Dart** 3.10.4+ - Programming language

### State Management & Architecture
- **BLoC** (flutter_bloc) - Predictable state management
- **Equatable** - Value equality for Dart classes
- **Get It** - Dependency injection

### Local Storage
- **Drift** - Type-safe SQL database wrapper
- **SQLite** - Embedded database engine
- **Path Provider** - Access to file system directories

### Computer Vision & ML
- **Google ML Kit** - On-device text recognition (OCR)
- **Camera** - Native camera integration
- **Image Picker** - Gallery and camera image selection

### Location Services
- **Geolocator** - Access device location
- **Geocoding** - Convert between addresses and coordinates

### Navigation & Routing
- **GoRouter** - Declarative routing with deep linking

### Additional Features
- **URL Launcher** - Make calls, open maps, send emails
- **Permission Handler** - Runtime permission management
- **Reorderables** - Drag and drop reordering
- **Logger** - Structured logging
- **UUID** - Generate unique identifiers

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (3.10.4 or higher)
- Dart SDK (3.10.4 or higher)
- Android Studio / Xcode (for mobile development)
- VS Code or Android Studio (recommended IDEs)

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/yourusername/to_let.git
   cd to_let
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Generate code** (for Drift database)
   ```bash
   dart run build_runner build --delete-conflicting-outputs
   ```

4. **Run the app**
   ```bash
   flutter run
   ```

### Build for Production

```bash
# Android
flutter build apk --release
flutter build appbundle --release

# iOS
flutter build ios --release
```

## 🏗 Architecture

This project follows **Clean Architecture** principles with a feature-first structure:

```
lib/
├── app/                    # App-level configuration
│   ├── app.dart           # Main app widget
│   ├── router.dart        # Route definitions
│   └── di.dart            # Dependency injection setup
├── core/                   # Shared core functionality
│   ├── entities/          # Domain entities
│   ├── repositories/      # Repository interfaces & implementations
│   ├── datasources/       # Data source abstractions
│   ├── models/            # Data models
│   ├── enums/             # Enumerations
│   ├── errors/            # Error handling
│   └── utils/             # Utility functions
├── features/              # Feature modules
│   ├── splash/           # Splash screen
│   ├── capture/          # OCR & image capture
│   │   ├── presentation/ # UI layer
│   │   ├── domain/       # Business logic
│   │   └── data/         # Data layer
│   └── board/            # Kanban board
│       ├── screens/      # Screen widgets
│       ├── widgets/      # Reusable components
│       ├── bloc/         # State management
│       └── utils/        # Feature-specific utilities
└── design_system/         # UI components & theming
    ├── components/       # Reusable UI components
    ├── material/         # Material design tokens
    └── app_theme.dart    # Theme configuration
```

### Key Design Patterns

- **BLoC Pattern**: Separates business logic from UI
- **Repository Pattern**: Abstracts data sources
- **Dependency Injection**: Loose coupling via Get It
- **Stream-based Reactivity**: Real-time updates throughout the app

## 📝 Key Screens

### 1. Kanban Board
- Visual representation of properties across different stages
- Drag and drop to update property status
- Quick access to property details
- Floating action button for adding new properties

### 2. Property Capture
- Camera integration for taking property photos
- OCR text extraction from images
- Auto-fill property details from extracted text
- Manual override for corrections

### 3. Property Details
- Comprehensive property information
- Owner contact details (call/message)
- Financial details tracking
- Distance calculation from current location
- Image carousel for property photos
- Editable notes section

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

1. Fork the project
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- Flutter team for the amazing framework
- ML Kit for powerful on-device ML capabilities
- Drift team for the excellent database solution
- All open-source contributors whose packages made this possible

---

<div align="center">

**Built with ❤️ using Flutter**

</div>
