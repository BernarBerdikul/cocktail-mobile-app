import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

/// Shared widget for loading cocktail images with placeholder and error states.
/// Eliminates duplicated web/native image loading logic across widgets.
class CocktailImage extends StatelessWidget {
  const CocktailImage({
    required this.imageUrl,
    super.key,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.memCacheWidth,
    this.memCacheHeight,
    this.errorIconSize = 64,
  });

  final String imageUrl;
  final double? width;
  final double? height;
  final BoxFit fit;
  final int? memCacheWidth;
  final int? memCacheHeight;
  final double errorIconSize;

  @override
  Widget build(BuildContext context) {
    final bgColor = Theme.of(context).colorScheme.surfaceContainerHighest;
    final iconColor =
        Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.3);

    return CachedNetworkImage(
      imageUrl: imageUrl,
      width: width,
      height: height,
      fit: fit,
      memCacheWidth: memCacheWidth,
      memCacheHeight: memCacheHeight,
      placeholder: (context, url) => Container(
        width: width,
        height: height,
        color: bgColor,
        child: const Center(child: CircularProgressIndicator()),
      ),
      errorWidget: (context, url, error) => Container(
        width: width,
        height: height,
        color: bgColor,
        child: Icon(Icons.local_bar, size: errorIconSize, color: iconColor),
      ),
    );
  }
}
