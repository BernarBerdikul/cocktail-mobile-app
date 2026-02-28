import 'package:equatable/equatable.dart';
import '../../../cocktails/domain/entities/cocktail.dart';

/// Base class for all favorites states
abstract class FavoritesState extends Equatable {
  const FavoritesState();

  @override
  List<Object> get props => [];
}

/// Initial state before any favorites are loaded
class FavoritesInitial extends FavoritesState {
  const FavoritesInitial();
}

/// State when favorites are being loaded
class FavoritesLoading extends FavoritesState {
  const FavoritesLoading();
}

/// State when favorites have been successfully loaded
class FavoritesLoaded extends FavoritesState {
  const FavoritesLoaded({
    required this.favorites,
    required this.favoriteIds,
  });

  final List<Cocktail> favorites;
  final Set<String> favoriteIds;

  @override
  List<Object> get props => [favorites, favoriteIds];
}

/// State when an error occurs while loading favorites
class FavoritesError extends FavoritesState {
  const FavoritesError(this.message);

  final String message;

  @override
  List<Object> get props => [message];
}
