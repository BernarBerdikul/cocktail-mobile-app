import '../../domain/entities/cocktail.dart';

/// Model class for Cocktail that extends the domain entity
/// Provides JSON serialization/deserialization for API and cache operations
class CocktailModel extends Cocktail {
  const CocktailModel({
    required super.id,
    required super.name,
    required super.category,
    required super.alcoholic,
    required super.glass,
    required super.instructions,
    required super.imageUrl,
    required super.ingredients,
  });

  /// Creates a CocktailModel from a Cocktail entity
  factory CocktailModel.fromEntity(Cocktail cocktail) {
    return CocktailModel(
      id: cocktail.id,
      name: cocktail.name,
      category: cocktail.category,
      alcoholic: cocktail.alcoholic,
      glass: cocktail.glass,
      instructions: cocktail.instructions,
      imageUrl: cocktail.imageUrl,
      ingredients: cocktail.ingredients,
    );
  }

  /// Creates a CocktailModel from JSON data received from TheCocktailDB API
  /// Handles parsing of up to 15 possible ingredients from the API response
  factory CocktailModel.fromJson(Map<String, dynamic> json) {
    // Parse ingredients from API response (up to 15 possible ingredients)
    final List<Ingredient> ingredients = [];
    for (int i = 1; i <= 15; i++) {
      final ingredientName = json['strIngredient$i'];
      final measure = json['strMeasure$i'];

      // Only add ingredient if name is not null and not empty
      if (ingredientName != null &&
          ingredientName.toString().trim().isNotEmpty) {
        ingredients.add(
          Ingredient(
            name: ingredientName.toString().trim(),
            measure: measure?.toString().trim().isEmpty ?? true
                ? null
                : measure.toString().trim(),
          ),
        );
      }
    }

    return CocktailModel(
      id: json['idDrink']?.toString() ?? '',
      name: json['strDrink']?.toString() ?? '',
      category: json['strCategory']?.toString() ?? '',
      alcoholic: json['strAlcoholic']?.toString() ?? '',
      glass: json['strGlass']?.toString() ?? '',
      instructions: json['strInstructions']?.toString() ?? '',
      imageUrl: json['strDrinkThumb']?.toString() ?? '',
      ingredients: ingredients,
    );
  }

  /// Converts the CocktailModel to JSON for caching
  /// Serializes ingredients back to the API format with numbered fields
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = {
      'idDrink': id,
      'strDrink': name,
      'strCategory': category,
      'strAlcoholic': alcoholic,
      'strGlass': glass,
      'strInstructions': instructions,
      'strDrinkThumb': imageUrl,
    };

    // Serialize ingredients to numbered fields (strIngredient1, strMeasure1, etc.)
    for (int i = 0; i < ingredients.length && i < 15; i++) {
      json['strIngredient${i + 1}'] = ingredients[i].name;
      json['strMeasure${i + 1}'] = ingredients[i].measure ?? '';
    }

    // Fill remaining ingredient slots with empty strings for consistency
    for (int i = ingredients.length; i < 15; i++) {
      json['strIngredient${i + 1}'] = '';
      json['strMeasure${i + 1}'] = '';
    }

    return json;
  }
}
