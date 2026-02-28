import 'package:dartz/dartz.dart';
import 'package:cocktail_viewer_app/core/error/failures.dart';
import 'package:cocktail_viewer_app/features/cocktails/domain/entities/cocktail.dart';

/// Abstract repository interface for cocktail data operations
///
/// This interface defines the contract for accessing cocktail data
/// from various sources (remote API, local cache, etc.)
abstract class CocktailRepository {
  /// Get a list of cocktails
  ///
  /// Returns [Either<Failure, List<Cocktail>>]
  /// - [Right] with list of cocktails on success
  /// - [Left] with [Failure] on error
  Future<Either<Failure, List<Cocktail>>> getCocktails();

  /// Search cocktails by name
  ///
  /// [query] - search query (minimum 2 characters)
  ///
  /// Returns [Either<Failure, List<Cocktail>>]
  /// - [Right] with list of matching cocktails on success
  /// - [Left] with [Failure] on error
  Future<Either<Failure, List<Cocktail>>> searchCocktails(String query);

  /// Get detailed information about a specific cocktail
  ///
  /// [id] - unique identifier of the cocktail
  ///
  /// Returns [Either<Failure, Cocktail>]
  /// - [Right] with cocktail details on success
  /// - [Left] with [Failure] on error
  Future<Either<Failure, Cocktail>> getCocktailDetails(String id);

  /// Filter cocktails by category
  ///
  /// [category] - category name (e.g., "Cocktail", "Ordinary Drink", "Shake")
  ///
  /// Returns [Either<Failure, List<Cocktail>>]
  /// - [Right] with filtered list of cocktails on success
  /// - [Left] with [Failure] on error
  Future<Either<Failure, List<Cocktail>>> filterByCategory(String category);

  /// Filter cocktails by alcoholic type
  ///
  /// [alcoholic] - type of alcoholic content ("Alcoholic" or "Non-Alcoholic")
  ///
  /// Returns [Either<Failure, List<Cocktail>>]
  /// - [Right] with filtered list of cocktails on success
  /// - [Left] with [Failure] on error
  Future<Either<Failure, List<Cocktail>>> filterByAlcoholic(String alcoholic);
}
