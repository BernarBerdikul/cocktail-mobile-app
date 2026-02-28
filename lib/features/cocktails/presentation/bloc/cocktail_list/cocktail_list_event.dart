import 'package:equatable/equatable.dart';

/// Base class for all cocktail list events
abstract class CocktailListEvent extends Equatable {
  const CocktailListEvent();

  @override
  List<Object> get props => [];
}

/// Event to load the initial list of cocktails
class LoadCocktails extends CocktailListEvent {
  const LoadCocktails();
}

/// Event to refresh the cocktail list (pull-to-refresh)
class RefreshCocktails extends CocktailListEvent {
  const RefreshCocktails();
}

/// Event to filter cocktails by category
class FilterCocktailsByCategoryEvent extends CocktailListEvent {
  const FilterCocktailsByCategoryEvent(this.category);

  final String category;

  @override
  List<Object> get props => [category];
}

/// Event to filter cocktails by alcoholic type
class FilterCocktailsByAlcoholicEvent extends CocktailListEvent {
  const FilterCocktailsByAlcoholicEvent(this.alcoholic);

  final String alcoholic;

  @override
  List<Object> get props => [alcoholic];
}

/// Event to clear all filters and reload the full list
class ClearFilters extends CocktailListEvent {
  const ClearFilters();
}
