import 'package:equatable/equatable.dart';
import '../../../cocktails/domain/entities/cocktail.dart';

/// Base class for all favorites events
abstract class FavoritesEvent extends Equatable {
  const FavoritesEvent();

  @override
  List<Object> get props => [];
}

/// Event to load all favorite cocktails
class LoadFavorites extends FavoritesEvent {
  const LoadFavorites();
}

/// Event to add a cocktail to favorites
class AddToFavorites extends FavoritesEvent {
  const AddToFavorites(this.cocktail);

  final Cocktail cocktail;

  @override
  List<Object> get props => [cocktail];
}

/// Event to remove a cocktail from favorites
class RemoveFromFavorites extends FavoritesEvent {
  const RemoveFromFavorites(this.cocktailId);

  final String cocktailId;

  @override
  List<Object> get props => [cocktailId];
}

/// Event to toggle a cocktail's favorite status
class ToggleFavorite extends FavoritesEvent {
  const ToggleFavorite(this.cocktail);

  final Cocktail cocktail;

  @override
  List<Object> get props => [cocktail];
}
