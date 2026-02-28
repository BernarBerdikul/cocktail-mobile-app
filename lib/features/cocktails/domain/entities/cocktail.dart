import 'package:equatable/equatable.dart';

/// Represents an ingredient in a cocktail recipe
class Ingredient extends Equatable {
  const Ingredient({
    required this.name,
    this.measure,
  });

  /// The name of the ingredient
  final String name;

  /// The measure/quantity of the ingredient (optional)
  final String? measure;

  @override
  List<Object?> get props => [name, measure];
}

/// Represents a cocktail entity with all its details
class Cocktail extends Equatable {
  const Cocktail({
    required this.id,
    required this.name,
    required this.category,
    required this.alcoholic,
    required this.glass,
    required this.instructions,
    required this.imageUrl,
    required this.ingredients,
  });

  /// Unique identifier for the cocktail
  final String id;

  /// Name of the cocktail
  final String name;

  /// Category of the cocktail (e.g., Cocktail, Ordinary Drink, Shake)
  final String category;

  /// Type of alcoholic content (Alcoholic, Non-Alcoholic)
  final String alcoholic;

  /// Type of glass used for serving
  final String glass;

  /// Instructions for preparing the cocktail
  final String instructions;

  /// URL of the cocktail image
  final String imageUrl;

  /// List of ingredients with their measures
  final List<Ingredient> ingredients;

  @override
  List<Object?> get props => [
        id,
        name,
        category,
        alcoholic,
        glass,
        instructions,
        imageUrl,
        ingredients,
      ];
}
