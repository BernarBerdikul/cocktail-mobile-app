import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../cocktails/domain/entities/cocktail.dart';

/// Repository interface for managing favorite cocktails
abstract class FavoritesRepository {
  /// Add a cocktail to favorites
  ///
  /// Returns [Right(void)] on success
  /// Returns [Left(CacheFailure)] if the operation fails
  Future<Either<Failure, void>> addToFavorites(Cocktail cocktail);

  /// Remove a cocktail from favorites by its ID
  ///
  /// [id] - The unique identifier of the cocktail to remove
  /// Returns [Right(void)] on success
  /// Returns [Left(CacheFailure)] if the operation fails
  Future<Either<Failure, void>> removeFromFavorites(String id);

  /// Get all favorite cocktails
  ///
  /// Returns [Right(List<Cocktail>)] with the list of favorites
  /// Returns [Left(CacheFailure)] if the operation fails
  Future<Either<Failure, List<Cocktail>>> getFavorites();

  /// Check if a cocktail is in favorites
  ///
  /// [id] - The unique identifier of the cocktail to check
  /// Returns [Right(bool)] indicating if the cocktail is a favorite
  /// Returns [Left(CacheFailure)] if the operation fails
  Future<Either<Failure, bool>> isFavorite(String id);
}
