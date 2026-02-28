import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:cocktail_viewer_app/core/error/failures.dart';
import 'package:cocktail_viewer_app/core/usecases/usecase.dart';
import 'package:cocktail_viewer_app/features/cocktails/domain/entities/cocktail.dart';
import 'package:cocktail_viewer_app/features/cocktails/domain/repositories/cocktail_repository.dart';

/// Use case for searching cocktails by name
///
/// This use case validates the search query and retrieves
/// matching cocktails from the repository
class SearchCocktails implements UseCase<List<Cocktail>, SearchParams> {
  SearchCocktails(this.repository);

  final CocktailRepository repository;

  @override
  Future<Either<Failure, List<Cocktail>>> call(SearchParams params) async {
    // Validate query length (minimum 2 characters)
    if (params.query.length < 2) {
      return const Left(
        ValidationFailure('Query must be at least 2 characters'),
      );
    }

    return repository.searchCocktails(params.query);
  }
}

/// Parameters for the SearchCocktails use case
class SearchParams extends Equatable {
  const SearchParams({required this.query});

  /// The search query string
  final String query;

  @override
  List<Object> get props => [query];
}
