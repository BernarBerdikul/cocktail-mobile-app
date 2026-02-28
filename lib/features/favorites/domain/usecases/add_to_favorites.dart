import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../../cocktails/domain/entities/cocktail.dart';
import '../repositories/favorites_repository.dart';

/// Use case for adding a cocktail to favorites
class AddToFavorites implements UseCase<void, AddToFavoritesParams> {
  AddToFavorites(this.repository);

  final FavoritesRepository repository;

  @override
  Future<Either<Failure, void>> call(AddToFavoritesParams params) async {
    return repository.addToFavorites(params.cocktail);
  }
}

/// Parameters for AddToFavorites use case
class AddToFavoritesParams {
  const AddToFavoritesParams({required this.cocktail});

  final Cocktail cocktail;
}
