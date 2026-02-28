import 'package:equatable/equatable.dart';
import 'package:cocktail_viewer_app/features/cocktails/domain/entities/cocktail.dart';

/// Base class for all cocktail list states
abstract class CocktailListState extends Equatable {
  const CocktailListState();

  @override
  List<Object> get props => [];
}

/// Initial state before any cocktails are loaded
class CocktailListInitial extends CocktailListState {
  const CocktailListInitial();
}

/// State when cocktails are being loaded
class CocktailListLoading extends CocktailListState {
  const CocktailListLoading();
}

/// State when cocktails have been successfully loaded
class CocktailListLoaded extends CocktailListState {
  const CocktailListLoaded({
    required this.cocktails,
    this.isOffline = false,
  });

  final List<Cocktail> cocktails;
  final bool isOffline;

  @override
  List<Object> get props => [cocktails, isOffline];
}

/// State when an error occurs while loading cocktails
class CocktailListError extends CocktailListState {
  const CocktailListError(this.message);

  final String message;

  @override
  List<Object> get props => [message];
}
