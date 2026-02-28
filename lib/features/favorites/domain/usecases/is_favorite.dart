import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/favorites_repository.dart';

/// Use case for checking if a cocktail is in favorites
class IsFavorite implements UseCase<bool, IsFavoriteParams> {
  IsFavorite(this.repository);

  final FavoritesRepository repository;

  @override
  Future<Either<Failure, bool>> call(IsFavoriteParams params) async {
    return repository.isFavorite(params.id);
  }
}

/// Parameters for IsFavorite use case
class IsFavoriteParams {
  const IsFavoriteParams({required this.id});

  final String id;
}
