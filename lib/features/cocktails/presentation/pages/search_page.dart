import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cocktail_viewer_app/features/cocktails/presentation/bloc/search/search_bloc.dart';
import 'package:cocktail_viewer_app/features/cocktails/presentation/bloc/search/search_event.dart';
import 'package:cocktail_viewer_app/features/cocktails/presentation/bloc/search/search_state.dart';
import 'package:cocktail_viewer_app/features/cocktails/presentation/widgets/cocktail_list_item.dart';
import 'package:cocktail_viewer_app/features/cocktails/presentation/widgets/loading_indicator.dart';
import 'package:cocktail_viewer_app/features/cocktails/presentation/widgets/error_display.dart';
import 'package:cocktail_viewer_app/features/cocktails/presentation/widgets/empty_state.dart';
import 'package:cocktail_viewer_app/injection_container.dart';

/// Страница поиска коктейлей
///
/// Позволяет пользователю искать коктейли по названию или ингредиентам
/// с автоматическим debounce для оптимизации запросов к API
///
/// Requirements: 2.1, 2.2, 2.3, 2.4, 2.5
class SearchPage extends StatelessWidget {
  const SearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<SearchBloc>(),
      child: const _SearchPageContent(),
    );
  }
}

class _SearchPageContent extends StatefulWidget {
  const _SearchPageContent();

  @override
  State<_SearchPageContent> createState() => _SearchPageContentState();
}

class _SearchPageContentState extends State<_SearchPageContent> {
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _searchFocusNode = FocusNode();

  @override
  void dispose() {
    _searchController.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }

  void _onSearchChanged(String query) {
    context.read<SearchBloc>().add(SearchQueryChanged(query));
  }

  void _onClearSearch() {
    _searchController.clear();
    context.read<SearchBloc>().add(const SearchQueryCleared());
    _searchFocusNode.requestFocus();
  }

  void _onRetry() {
    final query = _searchController.text;
    if (query.isNotEmpty) {
      context.read<SearchBloc>().add(SearchQueryChanged(query));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Поиск коктейлей'),
        elevation: 0,
      ),
      body: Column(
        children: [
          // Search field
          Container(
            padding: const EdgeInsets.all(16.0),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surface,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: TextField(
              controller: _searchController,
              focusNode: _searchFocusNode,
              autofocus: true,
              decoration: InputDecoration(
                hintText: 'Введите название коктейля...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: _onClearSearch,
                      )
                    : null,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor:
                    Theme.of(context).colorScheme.surfaceContainerHighest,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
              ),
              onChanged: (value) {
                setState(() {}); // Update to show/hide clear button
                _onSearchChanged(value);
              },
            ),
          ),

          // Search results
          Expanded(
            child: BlocBuilder<SearchBloc, SearchState>(
              builder: (context, state) {
                return switch (state) {
                  SearchInitial() => _buildInitialState(context),
                  SearchLoading() => const LoadingIndicator(
                      message: 'Поиск коктейлей...',
                    ),
                  SearchLoaded() => _buildSearchResults(context, state),
                  SearchEmpty() => _buildEmptyState(context),
                  SearchError() => _buildErrorState(context, state),
                  _ => _buildInitialState(context),
                };
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInitialState(BuildContext context) {
    return const EmptyState(
      icon: Icons.search,
      message: 'Начните поиск',
      subtitle: 'Введите минимум 2 символа для поиска коктейлей',
    );
  }

  Widget _buildSearchResults(BuildContext context, SearchLoaded state) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: state.cocktails.length,
      itemBuilder: (context, index) {
        final cocktail = state.cocktails[index];
        return TweenAnimationBuilder<double>(
          tween: Tween(begin: 0.0, end: 1.0),
          duration: Duration(milliseconds: 300 + (index * 50)),
          curve: Curves.easeOutCubic,
          builder: (context, value, child) {
            return Transform.translate(
              offset: Offset(0, 20 * (1 - value)),
              child: Opacity(
                opacity: value,
                child: child,
              ),
            );
          },
          child: CocktailListItem(
            cocktail: cocktail,
            onTap: () {
              Navigator.pushNamed(
                context,
                '/details',
                arguments: cocktail.id,
              );
            },
          ),
        );
      },
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return const EmptyState(
      icon: Icons.search_off,
      message: 'Коктейли не найдены',
      subtitle: 'Попробуйте изменить поисковый запрос',
    );
  }

  Widget _buildErrorState(BuildContext context, SearchError state) {
    return ErrorDisplay(
      message: state.message,
      onRetry: _onRetry,
    );
  }
}
