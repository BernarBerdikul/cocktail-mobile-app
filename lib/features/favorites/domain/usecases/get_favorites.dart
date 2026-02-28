import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../../cocktails/domain/entities/cocktail.dart';
import '../repositories/favorites_repository.dart';

/// Use case for getting all favorite cocktails
class GetFavorites implements UseCase<List<Cocktail>, NoParams> {
  GetFavorites(this.repository);

  final FavoritesRepository repository;

  @override
  Future<Either<Failure, List<Cocktail>>> call(NoParams params) async {
    return repository.getFavorites();
  }
}
