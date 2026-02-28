import 'package:dartz/dartz.dart';
import 'package:cocktail_viewer_app/core/error/failures.dart';
import 'package:cocktail_viewer_app/core/usecases/usecase.dart';
import 'package:cocktail_viewer_app/features/cocktails/domain/entities/cocktail.dart';
import 'package:cocktail_viewer_app/features/cocktails/domain/repositories/cocktail_repository.dart';

/// Use case for getting a list of cocktails
///
/// This use case retrieves cocktails from the repository
/// without any specific filtering or search criteria
class GetCocktails implements UseCase<List<Cocktail>, NoParams> {
  GetCocktails(this.repository);

  final CocktailRepository repository;

  @override
  Future<Either<Failure, List<Cocktail>>> call(NoParams params) {
    return repository.getCocktails();
  }
}
