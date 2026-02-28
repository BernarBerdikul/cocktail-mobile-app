import 'package:dartz/dartz.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../../cocktails/data/models/cocktail_model.dart';
import '../../../cocktails/domain/entities/cocktail.dart';
import '../../domain/repositories/favorites_repository.dart';
import '../datasources/favorites_local_datasource.dart';

/// Implementation of FavoritesRepository
/// Handles all favorite cocktail operations using local data source
class FavoritesRepositoryImpl implements FavoritesRepository {
  FavoritesRepositoryImpl({required this.localDataSource});

  final FavoritesLocalDataSource localDataSource;

  @override
  Future<Either<Failure, void>> addToFavorites(Cocktail cocktail) async {
    try {
      // Convert entity to model for storage
      final cocktailModel = CocktailModel.fromEntity(cocktail);
      await localDataSource.addToFavorites(cocktailModel);
      return const Right(null);
    } on CacheException {
      return const Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, void>> removeFromFavorites(String id) async {
    try {
      await localDataSource.removeFromFavorites(id);
      return const Right(null);
    } on CacheException {
      return const Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, List<Cocktail>>> getFavorites() async {
    try {
      final favorites = await localDataSource.getFavorites();
      return Right(favorites);
    } on CacheException {
      return const Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, bool>> isFavorite(String id) async {
    try {
      final result = await localDataSource.isFavorite(id);
      return Right(result);
    } on CacheException {
      return const Left(CacheFailure());
    }
  }
}
