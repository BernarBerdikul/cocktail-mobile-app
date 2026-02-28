import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../injection_container.dart' as di;
import '../../../favorites/presentation/bloc/favorites_bloc.dart';
import '../../../favorites/presentation/bloc/favorites_event.dart';
import '../../../favorites/presentation/bloc/favorites_state.dart';
import '../../domain/entities/cocktail.dart';
import '../bloc/cocktail_details/cocktail_details_bloc.dart';
import '../bloc/cocktail_details/cocktail_details_event.dart';
import '../bloc/cocktail_details/cocktail_details_state.dart';
import '../widgets/cocktail_image.dart';
import '../widgets/loading_indicator.dart';
import '../widgets/error_display.dart';

class CocktailDetailsPage extends StatelessWidget {
  const CocktailDetailsPage({required this.cocktailId, super.key});

  final String cocktailId;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => di.sl<CocktailDetailsBloc>()
            ..add(LoadCocktailDetails(cocktailId)),
        ),
        BlocProvider.value(value: di.sl<FavoritesBloc>()),
      ],
      child: const _CocktailDetailsView(),
    );
  }
}

class _CocktailDetailsView extends StatelessWidget {
  const _CocktailDetailsView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<CocktailDetailsBloc, CocktailDetailsState>(
        builder: (context, state) {
          if (state is CocktailDetailsLoading) {
            return const LoadingIndicator();
          }
          if (state is CocktailDetailsError) {
            return Center(
              child: ErrorDisplay(
                message: state.message,
                onRetry: () {
                  final page = context
                      .findAncestorWidgetOfExactType<CocktailDetailsPage>();
                  if (page != null) {
                    context
                        .read<CocktailDetailsBloc>()
                        .add(LoadCocktailDetails(page.cocktailId));
                  }
                },
              ),
            );
          }
          if (state is CocktailDetailsLoaded) {
            return _DetailsContent(cocktail: state.cocktail);
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}

class _DetailsContent extends StatelessWidget {
  const _DetailsContent({required this.cocktail});

  final Cocktail cocktail;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 300,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: CocktailImage(
                imageUrl: cocktail.imageUrl,
                memCacheWidth: 800,
                errorIconSize: 80,
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    cocktail.name,
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      Chip(
                        avatar: const Icon(Icons.category, size: 18),
                        label: Text(cocktail.category),
                      ),
                      Chip(
                        avatar: const Icon(Icons.local_bar, size: 18),
                        label: Text(cocktail.alcoholic),
                      ),
                      Chip(
                        avatar: const Icon(Icons.wine_bar, size: 18),
                        label: Text(cocktail.glass),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'Instructions',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    cocktail.instructions,
                    style: const TextStyle(fontSize: 16, height: 1.5),
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'Ingredients',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  ...cocktail.ingredients.map(
                    (ing) => Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Row(
                        children: [
                          const Icon(Icons.circle, size: 8, color: Colors.grey),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              ing.name,
                              style: const TextStyle(fontSize: 16),
                            ),
                          ),
                          if (ing.measure != null)
                            Text(
                              ing.measure!,
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.grey[600],
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 80),
                ],
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: BlocBuilder<FavoritesBloc, FavoritesState>(
        builder: (context, state) {
          final isFav = state is FavoritesLoaded &&
              state.favoriteIds.contains(cocktail.id);
          return FloatingActionButton(
            onPressed: () =>
                context.read<FavoritesBloc>().add(ToggleFavorite(cocktail)),
            child: Icon(isFav ? Icons.favorite : Icons.favorite_border),
          );
        },
      ),
    );
  }
}
