import 'package:equatable/equatable.dart';
import 'package:cocktail_viewer_app/features/cocktails/domain/entities/cocktail.dart';

/// Base class for all cocktail details states
abstract class CocktailDetailsState extends Equatable {
  const CocktailDetailsState();

  @override
  List<Object> get props => [];
}

/// Initial state before any cocktail details are loaded
///
/// This is the default state when the details page is first opened
class CocktailDetailsInitial extends CocktailDetailsState {
  const CocktailDetailsInitial();
}

/// State when cocktail details are being loaded
///
/// Displayed while fetching cocktail information from the repository
class CocktailDetailsLoading extends CocktailDetailsState {
  const CocktailDetailsLoading();
}

/// State when cocktail details have been successfully loaded
///
/// Contains the full cocktail information including ingredients and instructions
class CocktailDetailsLoaded extends CocktailDetailsState {
  const CocktailDetailsLoaded({required this.cocktail});

  /// The loaded cocktail with all details
  final Cocktail cocktail;

  @override
  List<Object> get props => [cocktail];
}

/// State when an error occurs while loading cocktail details
///
/// Contains an error message to display to the user
class CocktailDetailsError extends CocktailDetailsState {
  const CocktailDetailsError(this.message);

  /// User-friendly error message in Russian
  final String message;

  @override
  List<Object> get props => [message];
}
