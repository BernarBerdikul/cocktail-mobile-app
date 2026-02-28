import 'package:equatable/equatable.dart';

/// Base class for all cocktail details events
abstract class CocktailDetailsEvent extends Equatable {
  const CocktailDetailsEvent();

  @override
  List<Object> get props => [];
}

/// Event to load detailed information about a specific cocktail
///
/// This event is triggered when the user navigates to the details page
/// and needs to fetch full information about a cocktail by its ID
class LoadCocktailDetails extends CocktailDetailsEvent {
  const LoadCocktailDetails(this.cocktailId);

  /// The unique identifier of the cocktail to load
  final String cocktailId;

  @override
  List<Object> get props => [cocktailId];
}
