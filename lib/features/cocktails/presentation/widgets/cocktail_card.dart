import 'package:flutter/material.dart';
import '../../domain/entities/cocktail.dart';
import 'cocktail_image.dart';

/// Виджет карточки коктейля для GridView.
/// Использует Expanded для текста, чтобы избежать overflow.
class CocktailCard extends StatelessWidget {
  const CocktailCard({
    required this.cocktail,
    super.key,
    this.onTap,
  });

  final Cocktail cocktail;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      elevation: 2,
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image takes available space, text is fixed at bottom
            Expanded(
              child: SizedBox(
                width: double.infinity,
                child: CocktailImage(
                  imageUrl: cocktail.imageUrl,
                  memCacheWidth: 400,
                  memCacheHeight: 400,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                cocktail.name,
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
