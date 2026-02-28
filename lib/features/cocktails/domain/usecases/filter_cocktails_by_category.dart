import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:cocktail_viewer_app/core/error/failures.dart';
import 'package:cocktail_viewer_app/core/usecases/usecase.dart';
import 'package:cocktail_viewer_app/features/cocktails/domain/entities/cocktail.dart';
import 'package:cocktail_viewer_app/features/cocktails/domain/repositories/cocktail_repository.dart';

/// Use case for filtering cocktails by category
///
/// This use case retrieves cocktails that belong to a specific category
/// (e.g., "Cocktail", "Ordinary Drink", "Shake")
class FilterCocktailsByCategory
    implements UseCase<List<Cocktail>, CategoryParams> {
  FilterCocktailsByCategory(this.repository);

  final CocktailRepository repository;

  @override
  Future<Either<Failure, List<Cocktail>>> call(CategoryParams params) {
    return repository.filterByCategory(params.category);
  }
}

/// Parameters for the FilterCocktailsByCategory use case
class CategoryParams extends Equatable {
  const CategoryParams({required this.category});

  /// The category to filter by
  final String category;

  @override
  List<Object> get props => [category];
}
