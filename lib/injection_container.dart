import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:connectivity_plus/connectivity_plus.dart';

import 'core/network/cors_interceptor.dart';
import 'core/constants/api_constants.dart';
import 'core/network/network_info.dart';
import 'features/cocktails/data/datasources/cocktail_local_datasource.dart';
import 'features/cocktails/data/datasources/cocktail_remote_datasource.dart';
import 'features/cocktails/data/repositories/cocktail_repository_impl.dart';
import 'features/cocktails/domain/repositories/cocktail_repository.dart';
import 'features/cocktails/domain/usecases/get_cocktails.dart';
import 'features/cocktails/domain/usecases/search_cocktails.dart';
import 'features/cocktails/domain/usecases/get_cocktail_details.dart';
import 'features/cocktails/domain/usecases/filter_cocktails_by_category.dart';
import 'features/cocktails/domain/usecases/filter_cocktails_by_alcoholic.dart';
import 'features/cocktails/presentation/bloc/cocktail_list/cocktail_list_bloc.dart';
import 'features/cocktails/presentation/bloc/search/search_bloc.dart';
import 'features/cocktails/presentation/bloc/cocktail_details/cocktail_details_bloc.dart';
import 'features/favorites/data/datasources/favorites_local_datasource.dart';
import 'features/favorites/data/repositories/favorites_repository_impl.dart';
import 'features/favorites/domain/repositories/favorites_repository.dart';
import 'features/favorites/domain/usecases/add_to_favorites.dart';
import 'features/favorites/domain/usecases/remove_from_favorites.dart';
import 'features/favorites/domain/usecases/get_favorites.dart';
import 'features/favorites/domain/usecases/is_favorite.dart';
import 'features/favorites/presentation/bloc/favorites_bloc.dart';
import 'features/theme/presentation/cubit/theme_cubit.dart';

final sl = GetIt.instance;

/// Initializes all dependencies for the application
///
/// This function must be called before running the app.
/// It registers all BLoCs, use cases, repositories, data sources,
/// and external dependencies in the correct order.
///
/// Registration types:
/// - Factory: Creates a new instance every time (used for BLoCs)
/// - LazySingleton: Creates a single instance on first use (used for use cases, repositories)
/// - Singleton: Creates a single instance immediately (used for external dependencies)
///
/// Example:
/// ```dart
/// void main() async {
///   WidgetsFlutterBinding.ensureInitialized();
///   await init(); // Initialize dependencies
///   runApp(MyApp());
/// }
/// ```
Future<void> init() async {
  // BLoCs - registered as Factory (new instance each time)
  sl.registerFactory(
    () => CocktailListBloc(
      getCocktails: sl(),
      filterByCategory: sl(),
      filterByAlcoholic: sl(),
    ),
  );

  sl.registerFactory(
    () => SearchBloc(searchCocktails: sl()),
  );

  sl.registerFactory(
    () => CocktailDetailsBloc(getCocktailDetails: sl()),
  );

  sl.registerLazySingleton(
    () => FavoritesBloc(
      addToFavorites: sl(),
      removeFromFavorites: sl(),
      getFavorites: sl(),
      isFavorite: sl(),
    ),
  );

  // Theme Cubit - registered as LazySingleton
  sl.registerLazySingleton(
    () => ThemeCubit(settingsBox: sl(instanceName: 'settings')),
  );

  // Use Cases - registered as LazySingleton
  sl.registerLazySingleton(() => GetCocktails(sl()));
  sl.registerLazySingleton(() => SearchCocktails(sl()));
  sl.registerLazySingleton(() => GetCocktailDetails(sl()));
  sl.registerLazySingleton(() => FilterCocktailsByCategory(sl()));
  sl.registerLazySingleton(() => FilterCocktailsByAlcoholic(sl()));

  // Favorites Use Cases
  sl.registerLazySingleton(() => AddToFavorites(sl()));
  sl.registerLazySingleton(() => RemoveFromFavorites(sl()));
  sl.registerLazySingleton(() => GetFavorites(sl()));
  sl.registerLazySingleton(() => IsFavorite(sl()));

  // Repository - registered as LazySingleton
  sl.registerLazySingleton<CocktailRepository>(
    () => CocktailRepositoryImpl(
      remoteDataSource: sl(),
      localDataSource: sl(),
      networkInfo: sl(),
    ),
  );

  sl.registerLazySingleton<FavoritesRepository>(
    () => FavoritesRepositoryImpl(localDataSource: sl()),
  );

  // Data Sources - registered as LazySingleton
  sl.registerLazySingleton<CocktailRemoteDataSource>(
    () => CocktailRemoteDataSourceImpl(client: sl()),
  );

  sl.registerLazySingleton<CocktailLocalDataSource>(
    () => CocktailLocalDataSourceImpl(cocktailBox: sl()),
  );

  sl.registerLazySingleton<FavoritesLocalDataSource>(
    () => FavoritesLocalDataSourceImpl(
      favoritesBox: sl(instanceName: 'favorites'),
    ),
  );

  // Core - registered as LazySingleton
  sl.registerLazySingleton<NetworkInfo>(
    () => NetworkInfoImpl(sl()),
  );

  // External Dependencies
  // Configure Dio with base URL and options
  sl.registerLazySingleton(() {
    final dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );
    dio.interceptors.add(CorsInterceptor());
    return dio;
  });

  sl.registerLazySingleton(() => Connectivity());

  // Hive boxes - Initialize and register
  final cocktailBox = await Hive.openBox('cocktails');
  sl.registerLazySingleton(() => cocktailBox);

  final favoritesBox = await Hive.openBox('favorites');
  sl.registerLazySingleton(() => favoritesBox, instanceName: 'favorites');

  final settingsBox = await Hive.openBox('settings');
  sl.registerLazySingleton(() => settingsBox, instanceName: 'settings');
}
