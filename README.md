# MixIt

A Flutter cocktail recipe app powered by [TheCocktailDB API](https://www.thecocktaildb.com/api.php). Built with Clean Architecture, BLoC pattern, and modern Flutter practices.

## Screenshots

| Home | Details| Search | Favorites |
|------|--------|---------|-----------|
| ![Home](screenshots/home.png) | ![Details](screenshots/details.png) | ![Search](screenshots/search.png) | ![Favorites](screenshots/favorites.png) |

## Features

- Browse cocktails with pull-to-refresh
- Search by name with debounce
- Detailed recipes with ingredients and instructions
- Save favorites locally
- Filter by category and alcohol type
- Offline mode with Hive caching

## Architecture

Clean Architecture with three layers:

- **Domain** — entities, repository interfaces, use cases
- **Data** — models, API/cache data sources, repository implementations
- **Presentation** — BLoC state management, pages, widgets

## Tech Stack

- **flutter_bloc** — state management
- **dio** — HTTP client
- **hive** — local storage
- **get_it** — dependency injection
- **dartz** — functional programming (Either)
- **cached_network_image** — image caching
- **connectivity_plus** — network status

## Getting Started

```bash
flutter pub get
flutter run
```

Requires Flutter SDK >=3.0.0.

## API

Free API with test key `1`: `https://www.thecocktaildb.com/api/json/v1/1`

## License

Educational project.
