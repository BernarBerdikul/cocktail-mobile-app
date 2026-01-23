# Flutter Project Information

## Project Details
- **Name**: cocktail_viewer_app
- **Organization**: com.example
- **Flutter Version**: 3.38.7
- **Dart Version**: 3.10.7

## Supported Platforms
- ✅ Android
- ✅ iOS
- ✅ Web

## Running the Application

### Web
```bash
flutter run -d chrome
```

### Android (with emulator or device)
```bash
flutter run -d android
```

### iOS (macOS only, with simulator or device)
```bash
flutter run -d ios
```

## Building the Application

### Web (Release)
```bash
flutter build web --release
```

### Android APK
```bash
flutter build apk --release
```

### iOS (macOS only)
```bash
flutter build ios --release
```

## Development Commands

### Install dependencies
```bash
flutter pub get
```

### Run tests
```bash
flutter test
```

### Run tests with coverage
```bash
flutter test --coverage
```

### Analyze code
```bash
flutter analyze
```

### Format code
```bash
dart format .
```

### Clean build artifacts
```bash
flutter clean
```

## Project Structure

```
cocktail_viewer_app/
├── android/          # Android platform files
├── ios/              # iOS platform files
├── web/              # Web platform files
├── lib/              # Dart source code
│   ├── core/         # Core utilities (errors, network, constants)
│   ├── features/     # Feature modules (cocktails, favorites)
│   ├── injection_container.dart
│   └── main.dart
├── test/             # Test files
├── pubspec.yaml      # Dependencies
└── analysis_options.yaml  # Linter configuration
```

## Notes

- The project uses Clean Architecture with BLoC pattern
- Property-based testing is configured using the `checks` package
- All platform-specific files are generated and ready to use
- The project is configured for Material Design 3
