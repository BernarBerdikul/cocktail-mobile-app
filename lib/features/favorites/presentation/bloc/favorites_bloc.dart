import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/utils/failure_mapper.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/usecases/add_to_favorites.dart' as add_usecase;
import '../../domain/usecases/get_favorites.dart';
import '../../domain/usecases/is_favorite.dart';
import '../../domain/usecases/remove_from_favorites.dart' as remove_usecase;
import 'favorites_event.dart';
import 'favorites_state.dart';

/// BLoC for managing favorites functionality
class FavoritesBloc extends Bloc<FavoritesEvent, FavoritesState> {
  FavoritesBloc({
    required this.getFavorites,
    required this.addToFavorites,
    required this.removeFromFavorites,
    required this.isFavorite,
  }) : super(const FavoritesInitial()) {
    on<LoadFavorites>(_onLoadFavorites);
    on<AddToFavorites>(_onAddToFavorites);
    on<RemoveFromFavorites>(_onRemoveFromFavorites);
    on<ToggleFavorite>(_onToggleFavorite);
  }

  final GetFavorites getFavorites;
  final add_usecase.AddToFavorites addToFavorites;
  final remove_usecase.RemoveFromFavorites removeFromFavorites;
  final IsFavorite isFavorite;

  /// Handle loading favorites
  Future<void> _onLoadFavorites(
    LoadFavorites event,
    Emitter<FavoritesState> emit,
  ) async {
    emit(const FavoritesLoading());

    final result = await getFavorites(NoParams());

    result.fold(
      (failure) => emit(FavoritesError(_mapFailureToMessage(failure))),
      (favorites) {
        final favoriteIds = favorites.map((c) => c.id).toSet();
        emit(
          FavoritesLoaded(
            favorites: favorites,
            favoriteIds: favoriteIds,
          ),
        );
      },
    );
  }

  /// Handle adding a cocktail to favorites
  Future<void> _onAddToFavorites(
    AddToFavorites event,
    Emitter<FavoritesState> emit,
  ) async {
    final result = await addToFavorites(
      add_usecase.AddToFavoritesParams(cocktail: event.cocktail),
    );

    await result.fold(
      (failure) async => emit(FavoritesError(_mapFailureToMessage(failure))),
      (_) async {
        // Directly load and emit updated favorites list
        await _emitUpdatedFavorites(emit);
      },
    );
  }

  /// Handle removing a cocktail from favorites
  Future<void> _onRemoveFromFavorites(
    RemoveFromFavorites event,
    Emitter<FavoritesState> emit,
  ) async {
    final result = await removeFromFavorites(
      remove_usecase.RemoveFromFavoritesParams(id: event.cocktailId),
    );

    await result.fold(
      (failure) async => emit(FavoritesError(_mapFailureToMessage(failure))),
      (_) async {
        // Directly load and emit updated favorites list
        await _emitUpdatedFavorites(emit);
      },
    );
  }

  /// Handle toggling a cocktail's favorite status
  Future<void> _onToggleFavorite(
    ToggleFavorite event,
    Emitter<FavoritesState> emit,
  ) async {
    final isFavoriteResult = await isFavorite(
      IsFavoriteParams(id: event.cocktail.id),
    );

    await isFavoriteResult.fold(
      (failure) async => emit(FavoritesError(_mapFailureToMessage(failure))),
      (isCurrentlyFavorite) async {
        if (isCurrentlyFavorite) {
          final removeResult = await removeFromFavorites(
            remove_usecase.RemoveFromFavoritesParams(id: event.cocktail.id),
          );
          await removeResult.fold(
            (failure) async =>
                emit(FavoritesError(_mapFailureToMessage(failure))),
            (_) async => await _emitUpdatedFavorites(emit),
          );
        } else {
          final addResult = await addToFavorites(
            add_usecase.AddToFavoritesParams(cocktail: event.cocktail),
          );
          await addResult.fold(
            (failure) async =>
                emit(FavoritesError(_mapFailureToMessage(failure))),
            (_) async => await _emitUpdatedFavorites(emit),
          );
        }
      },
    );
  }

  /// Helper to load favorites and emit updated state
  Future<void> _emitUpdatedFavorites(Emitter<FavoritesState> emit) async {
    final favoritesResult = await getFavorites(NoParams());
    favoritesResult.fold(
      (failure) => emit(FavoritesError(_mapFailureToMessage(failure))),
      (favorites) {
        final favoriteIds = favorites.map((c) => c.id).toSet();
        emit(FavoritesLoaded(favorites: favorites, favoriteIds: favoriteIds));
      },
    );
  }

  /// Map failure types to user-friendly error messages
  String _mapFailureToMessage(Failure failure) =>
      mapFailureToMessage(failure);
}
