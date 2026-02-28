import 'package:hive/hive.dart';
import '../../../../core/error/exceptions.dart';
import '../../../cocktails/data/models/cocktail_model.dart';

/// Abstract interface for favorites local data source operations
/// Handles storage and retrieval of favorite cocktails in local storage
abstract class FavoritesLocalDataSource {
  /// Adds a cocktail to favorites
  /// [cocktail] - The cocktail to add to favorites
  /// Throws [CacheException] if the operation fails
  Future<void> addToFavorites(CocktailModel cocktail);

  /// Removes a cocktail from favorites by ID
  /// [id] - Unique identifier of the cocktail to remove
  /// Throws [CacheException] if the operation fails
  Future<void> removeFromFavorites(String id);

  /// Retrieves all favorite cocktails
  /// Returns an empty list if no favorites exist
  /// Throws [CacheException] if data cannot be read
  Future<List<CocktailModel>> getFavorites();

  /// Checks if a cocktail is in favorites
  /// [id] - Unique identifier of the cocktail to check
  /// Returns true if the cocktail is a favorite, false otherwise
  Future<bool> isFavorite(String id);
}

/// Implementation of FavoritesLocalDataSource using Hive
class FavoritesLocalDataSourceImpl implements FavoritesLocalDataSource {
  FavoritesLocalDataSourceImpl({required this.favoritesBox});

  final Box favoritesBox;

  @override
  Future<void> addToFavorites(CocktailModel cocktail) async {
    try {
      // Store the cocktail using its ID as the key
      await favoritesBox.put(cocktail.id, cocktail.toJson());
    } catch (e) {
      throw CacheException();
    }
  }

  @override
  Future<void> removeFromFavorites(String id) async {
    try {
      await favoritesBox.delete(id);
    } catch (e) {
      throw CacheException();
    }
  }

  @override
  Future<List<CocktailModel>> getFavorites() async {
    try {
      // Get all values from the box
      final favorites = favoritesBox.values.toList();

      if (favorites.isEmpty) {
        return [];
      }

      // Convert stored data to list of CocktailModel
      return favorites
          .map(
            (json) => CocktailModel.fromJson(
              Map<String, dynamic>.from(json as Map),
            ),
          )
          .toList();
    } catch (e) {
      throw CacheException();
    }
  }

  @override
  Future<bool> isFavorite(String id) async {
    try {
      return favoritesBox.containsKey(id);
    } catch (e) {
      throw CacheException();
    }
  }
}
