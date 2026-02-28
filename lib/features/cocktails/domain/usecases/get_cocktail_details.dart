import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:cocktail_viewer_app/core/error/failures.dart';
import 'package:cocktail_viewer_app/core/usecases/usecase.dart';
import 'package:cocktail_viewer_app/features/cocktails/domain/entities/cocktail.dart';
import 'package:cocktail_viewer_app/features/cocktails/domain/repositories/cocktail_repository.dart';

/// Use case for getting detailed information about a specific cocktail
///
/// This use case retrieves full details of a cocktail by its ID
class GetCocktailDetails implements UseCase<Cocktail, CocktailDetailsParams> {
  GetCocktailDetails(this.repository);

  final CocktailRepository repository;

  @override
  Future<Either<Failure, Cocktail>> call(CocktailDetailsParams params) {
    return repository.getCocktailDetails(params.id);
  }
}

/// Parameters for the GetCocktailDetails use case
class CocktailDetailsParams extends Equatable {
  const CocktailDetailsParams({required this.id});

  /// The unique identifier of the cocktail
  final String id;

  @override
  List<Object> get props => [id];
}
