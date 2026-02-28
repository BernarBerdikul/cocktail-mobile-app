import 'package:dartz/dartz.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/entities/cocktail.dart';
import '../../domain/repositories/cocktail_repository.dart';
import '../datasources/cocktail_local_datasource.dart';
import '../datasources/cocktail_remote_datasource.dart';

/// Implementation of [CocktailRepository]
///
/// This class implements the repository pattern by coordinating between
/// remote and local data sources. It follows this strategy:
/// 1. When network is available: fetch from remote, cache the result
/// 2. When network is unavailable: fetch from local cache
/// 3. Convert all exceptions to appropriate Failure types
class CocktailRepositoryImpl implements CocktailRepository {
  final CocktailRemoteDataSource remoteDataSource;
  final CocktailLocalDataSource localDataSource;
  final NetworkInfo networkInfo;

  CocktailRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, List<Cocktail>>> getCocktails() async {
    // 1. Check if cache is valid and non-empty
    try {
      if (await localDataSource.isCacheValid()) {
        final cached = await localDataSource.getCachedCocktails();
        if (cached.isNotEmpty) {
          return Right(cached);
        }
      }
    } on CacheException {
      // Cache miss or read error — proceed to network
    }

    // 2. Cache invalid, empty, or missing — fetch from network
    try {
      final remoteCocktails = await remoteDataSource.getCocktails();
      await localDataSource.cacheCocktails(remoteCocktails);
      return Right(remoteCocktails);
    } on ServerException {
      // 3. Network failed — fallback to stale cache
      try {
        final stale = await localDataSource.getCachedCocktails();
        return Right(stale);
      } on CacheException {
        return const Left(ServerFailure());
      }
    }
  }

  @override
  Future<Either<Failure, List<Cocktail>>> searchCocktails(String query) async {
    if (await networkInfo.isConnected) {
      try {
        final results = await remoteDataSource.searchCocktails(query);
        return Right(results);
      } on ServerException {
        return const Left(ServerFailure());
      }
    } else {
      return const Left(NetworkFailure());
    }
  }

  @override
  Future<Either<Failure, Cocktail>> getCocktailDetails(String id) async {
    // 1. Check if single cocktail cache is valid
    try {
      if (await localDataSource.isCocktailCacheValid(id)) {
        final cached = await localDataSource.getCachedCocktail(id);
        return Right(cached);
      }
    } on CacheException {
      // Cache miss — proceed to network
    }

    // 2. Cache invalid or missing — fetch from network
    try {
      final cocktail = await remoteDataSource.getCocktailDetails(id);
      await localDataSource.cacheCocktail(cocktail);
      return Right(cocktail);
    } on ServerException {
      // 3. Network failed — fallback to stale cache
      try {
        final stale = await localDataSource.getCachedCocktail(id);
        return Right(stale);
      } on CacheException {
        return const Left(ServerFailure());
      }
    }
  }

  @override
  Future<Either<Failure, List<Cocktail>>> filterByCategory(
    String category,
  ) async {
    if (await networkInfo.isConnected) {
      try {
        final results = await remoteDataSource.filterByCategory(category);
        return Right(results);
      } on ServerException {
        return const Left(ServerFailure());
      }
    } else {
      return const Left(NetworkFailure());
    }
  }

  @override
  Future<Either<Failure, List<Cocktail>>> filterByAlcoholic(
    String alcoholic,
  ) async {
    if (await networkInfo.isConnected) {
      try {
        final results = await remoteDataSource.filterByAlcoholic(alcoholic);
        return Right(results);
      } on ServerException {
        return const Left(ServerFailure());
      }
    } else {
      return const Left(NetworkFailure());
    }
  }
}
