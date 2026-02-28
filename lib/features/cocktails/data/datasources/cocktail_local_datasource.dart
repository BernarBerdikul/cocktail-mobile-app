import 'package:hive/hive.dart';
import '../../../../core/constants/api_constants.dart';
import '../../../../core/error/exceptions.dart';
import '../models/cocktail_model.dart';

/// Abstract interface for local data source operations
/// Handles caching of cocktails in local storage
abstract class CocktailLocalDataSource {
  /// Retrieves cached list of cocktails
  /// Throws [CacheException] if cache is empty or data cannot be read
  Future<List<CocktailModel>> getCachedCocktails();

  /// Caches a list of cocktails to local storage
  /// [cocktails] - List of cocktails to cache
  Future<void> cacheCocktails(List<CocktailModel> cocktails);

  /// Retrieves a single cached cocktail by ID
  /// [id] - Unique identifier of the cocktail
  /// Throws [CacheException] if cocktail is not found
  Future<CocktailModel> getCachedCocktail(String id);

  /// Caches a single cocktail to local storage
  /// [cocktail] - Cocktail to cache
  Future<void> cacheCocktail(CocktailModel cocktail);

  /// Checks if the cocktails list cache is still valid (within TTL)
  Future<bool> isCacheValid();

  /// Checks if a single cocktail cache is still valid (within TTL)
  Future<bool> isCocktailCacheValid(String id);
}

/// Implementation of CocktailLocalDataSource using Hive
class CocktailLocalDataSourceImpl implements CocktailLocalDataSource {
  CocktailLocalDataSourceImpl({required this.cocktailBox});

  final Box cocktailBox;

  @override
  Future<List<CocktailModel>> getCachedCocktails() async {
    try {
      final jsonList = cocktailBox.get('cocktails');

      if (jsonList == null) {
        throw CacheException();
      }

      // Convert stored data to list of CocktailModel
      return (jsonList as List)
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
  Future<void> cacheCocktails(List<CocktailModel> cocktails) async {
    try {
      final jsonList = cocktails.map((cocktail) => cocktail.toJson()).toList();
      await cocktailBox.put('cocktails', jsonList);
      await cocktailBox.put(
        'cocktails_timestamp',
        DateTime.now().millisecondsSinceEpoch,
      );
    } catch (e) {
      throw CacheException();
    }
  }

  @override
  Future<CocktailModel> getCachedCocktail(String id) async {
    try {
      final json = cocktailBox.get('cocktail_$id');

      if (json == null) {
        throw CacheException();
      }

      return CocktailModel.fromJson(Map<String, dynamic>.from(json as Map));
    } catch (e) {
      throw CacheException();
    }
  }

  @override
  Future<void> cacheCocktail(CocktailModel cocktail) async {
    try {
      await cocktailBox.put('cocktail_${cocktail.id}', cocktail.toJson());
      await cocktailBox.put(
        'cocktail_${cocktail.id}_timestamp',
        DateTime.now().millisecondsSinceEpoch,
      );
    } catch (e) {
      throw CacheException();
    }
  }

  @override
  Future<bool> isCacheValid() async {
    final timestamp = cocktailBox.get('cocktails_timestamp') as int?;
    if (timestamp == null) return false;
    final cachedAt = DateTime.fromMillisecondsSinceEpoch(timestamp);
    return DateTime.now().difference(cachedAt) < ApiConstants.cacheDuration;
  }

  @override
  Future<bool> isCocktailCacheValid(String id) async {
    final timestamp = cocktailBox.get('cocktail_${id}_timestamp') as int?;
    if (timestamp == null) return false;
    final cachedAt = DateTime.fromMillisecondsSinceEpoch(timestamp);
    return DateTime.now().difference(cachedAt) < ApiConstants.cacheDuration;
  }
}
