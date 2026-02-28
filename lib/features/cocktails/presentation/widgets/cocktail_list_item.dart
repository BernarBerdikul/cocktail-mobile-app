import 'package:flutter/material.dart';
import '../../domain/entities/cocktail.dart';
import 'cocktail_image.dart';

/// Компактный элемент списка коктейлей.
class CocktailListItem extends StatelessWidget {
  const CocktailListItem({
    required this.cocktail,
    super.key,
    this.onTap,
  });

  final Cocktail cocktail;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      leading: Hero(
        tag: 'cocktail-${cocktail.id}',
        child: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: CocktailImage(
            imageUrl: cocktail.imageUrl,
            width: 60,
            height: 60,
            memCacheWidth: 120,
            memCacheHeight: 120,
            errorIconSize: 32,
          ),
        ),
      ),
      title: Text(
        cocktail.name,
        style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      subtitle: Text(
        '${cocktail.category} · ${cocktail.alcoholic}',
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: Theme.of(context)
                  .colorScheme
                  .onSurface
                  .withValues(alpha: 0.6),
            ),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      trailing: const Icon(Icons.chevron_right),
    );
  }
}
