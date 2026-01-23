# Cocktail Viewer App

A Flutter mobile application for viewing cocktails using TheCocktailDB API. This is an educational project demonstrating Clean Architecture, BLoC pattern, and modern Flutter development best practices.

## 📚 Документация

Полная документация проекта находится в папке [`docs/`](docs/README.md):
- [Настройка проекта](docs/PROJECT_SETUP.md)
- [Flutter команды](docs/FLUTTER_INFO.md)
- [Отчет о задаче 1](docs/TASK_1_COMPLETION.md)
- [Структура документации](docs/DOCUMENTATION_STRUCTURE.md)

## Features

- Browse popular cocktails
- Search cocktails by name or ingredients
- View detailed cocktail information with recipes
- Save favorite cocktails
- Offline mode with caching
- Filter cocktails by category and type

## Architecture

This project follows **Clean Architecture** principles with three main layers:

### Domain Layer
- Entities: Core business objects (Cocktail, Ingredient)
- Repository Interfaces: Abstract contracts for data operations
- Use Cases: Business logic implementations

### Data Layer
- Models: Data transfer objects extending entities
- Repository Implementations: Concrete implementations of repository interfaces
- Data Sources: Remote (API) and Local (Cache) data sources

### Presentation Layer
- BLoC: State management using flutter_bloc
- Pages: Screen widgets
- Widgets: Reusable UI components

## Project Structure

```
lib/
├── core/                          # Shared utilities and constants
│   ├── error/                     # Error handling
│   ├── network/                   # Network utilities
│   ├── usecases/                  # Base use case classes
│   └── constants/                 # App constants
├── features/                      # Feature modules
│   ├── cocktails/                 # Cocktails feature
│   │   ├── data/
│   │   ├── domain/
│   │   └── presentation/
│   └── favorites/                 # Favorites feature
│       ├── data/
│       ├── domain/
│       └── presentation/
├── injection_container.dart       # Dependency injection setup
└── main.dart                      # App entry point
```

## Dependencies

- **flutter_bloc**: State management
- **dio**: HTTP client for API calls
- **hive**: Local storage for caching and favorites
- **get_it**: Dependency injection
- **equatable**: Value equality
- **cached_network_image**: Image caching
- **dartz**: Functional programming (Either type)
- **connectivity_plus**: Network connectivity checking
- **dart_check**: Property-based testing

## Getting Started

### Prerequisites

- Flutter SDK (>=3.0.0)
- Dart SDK (>=3.0.0)

### Installation

1. Clone the repository
2. Install dependencies:
   ```bash
   flutter pub get
   ```

3. Run the app:
   ```bash
   flutter run
   ```

### Running Tests

```bash
# Run all tests
flutter test

# Run tests with coverage
flutter test --coverage
```

## API

This app uses [TheCocktailDB API](https://www.thecocktaildb.com/api.php) - a free cocktail database API.

## License

This is an educational project for learning purposes.
