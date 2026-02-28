import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:cocktail_viewer_app/core/error/failures.dart';
import 'package:cocktail_viewer_app/core/usecases/usecase.dart';
import 'package:cocktail_viewer_app/features/cocktails/domain/entities/cocktail.dart';
import 'package:cocktail_viewer_app/features/cocktails/domain/repositories/cocktail_repository.dart';

/// Use case for filtering cocktails by alcoholic type
///
/// This use case retrieves cocktails based on their alcoholic content
/// ("Alcoholic" or "Non-Alcoholic")
class FilterCocktailsByAlcoholic
    implements UseCase<List<Cocktail>, AlcoholicParams> {
  FilterCocktailsByAlcoholic(this.repository);

  final CocktailRepository repository;

  @override
  Future<Either<Failure, List<Cocktail>>> call(AlcoholicParams params) {
    return repository.filterByAlcoholic(params.alcoholic);
  }
}

/// Parameters for the FilterCocktailsByAlcoholic use case
class AlcoholicParams extends Equatable {
  const AlcoholicParams({required this.alcoholic});

  /// The alcoholic type to filter by ("Alcoholic" or "Non-Alcoholic")
  final String alcoholic;

  @override
  List<Object> get props => [alcoholic];
}
