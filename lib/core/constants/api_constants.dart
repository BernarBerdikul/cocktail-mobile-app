/// API constants for TheCocktailDB
class ApiConstants {
  ApiConstants._();

  /// Base URL for TheCocktailDB API
  static const String baseUrl = 'https://www.thecocktaildb.com/api/json/v1/1';

  /// Endpoints
  static const String searchEndpoint = '/search.php';
  static const String lookupEndpoint = '/lookup.php';
  static const String filterEndpoint = '/filter.php';
  static const String listEndpoint = '/list.php';

  /// Query parameters
  static const String searchParam = 's';
  static const String idParam = 'i';
  static const String categoryParam = 'c';
  static const String alcoholicParam = 'a';

  /// Cache keys
  static const String cocktailsCacheKey = 'cocktails';
  static const String favoritesCacheKey = 'favorites';

  /// Cache duration
  static const Duration cacheDuration = Duration(hours: 24);
}
