import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/favorites_repository.dart';

/// Use case for removing a cocktail from favorites
class RemoveFromFavorites implements UseCase<void, RemoveFromFavoritesParams> {
  RemoveFromFavorites(this.repository);

  final FavoritesRepository repository;

  @override
  Future<Either<Failure, void>> call(RemoveFromFavoritesParams params) async {
    return repository.removeFromFavorites(params.id);
  }
}

/// Parameters for RemoveFromFavorites use case
class RemoveFromFavoritesParams {
  const RemoveFromFavoritesParams({required this.id});

  final String id;
}
