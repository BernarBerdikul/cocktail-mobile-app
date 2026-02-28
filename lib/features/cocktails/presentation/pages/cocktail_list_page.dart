import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/cocktail_list/cocktail_list_bloc_exports.dart';
import '../widgets/loading_indicator.dart';
import '../widgets/error_display.dart';
import '../widgets/empty_state.dart';
import '../widgets/cocktail_list_item.dart';
import '../widgets/filter_bottom_sheet.dart';
import '../../../../injection_container.dart';

/// Страница со списком коктейлей
///
/// Отображает список коктейлей с поддержкой:
/// - Pull-to-refresh для обновления данных
/// - Индикатора офлайн-режима
/// - Эффективного рендеринга через ListView.builder
/// - Обработки состояний загрузки, ошибок и пустого списка
/// - Фильтрации по категории и типу алкоголя
class CocktailListPage extends StatefulWidget {
  const CocktailListPage({super.key});

  @override
  State<CocktailListPage> createState() => _CocktailListPageState();
}

class _CocktailListPageState extends State<CocktailListPage> {
  String? _selectedCategory;
  String? _selectedAlcoholic;

  void _showFilterBottomSheet(BuildContext context) {
    final bloc = context.read<CocktailListBloc>();

    showModalBottomSheet<Map<String, String?>>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => FilterBottomSheet(
        selectedCategory: _selectedCategory,
        selectedAlcoholic: _selectedAlcoholic,
      ),
    ).then((result) {
      if (result != null && mounted) {
        setState(() {
          _selectedCategory = result['category'];
          _selectedAlcoholic = result['alcoholic'];
        });

        // Применяем фильтры
        _applyFiltersWithBloc(bloc);
      }
    });
  }

  void _applyFilters(BuildContext context) {
    final bloc = context.read<CocktailListBloc>();
    _applyFiltersWithBloc(bloc);
  }

  void _applyFiltersWithBloc(CocktailListBloc bloc) {
    // Если оба фильтра не выбраны, загружаем полный список
    if (_selectedCategory == null && _selectedAlcoholic == null) {
      bloc.add(const ClearFilters());
      return;
    }

    // Применяем фильтр по категории (приоритет)
    if (_selectedCategory != null) {
      bloc.add(FilterCocktailsByCategoryEvent(_selectedCategory!));
    }
    // Или применяем фильтр по типу алкоголя
    else if (_selectedAlcoholic != null) {
      bloc.add(FilterCocktailsByAlcoholicEvent(_selectedAlcoholic!));
    }
  }

  bool get _hasActiveFilters =>
      _selectedCategory != null || _selectedAlcoholic != null;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<CocktailListBloc>()..add(const LoadCocktails()),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Коктейли'),
          actions: [
            // Индикатор активных фильтров
            Stack(
              children: [
                IconButton(
                  icon: const Icon(Icons.filter_list),
                  onPressed: () => _showFilterBottomSheet(context),
                  tooltip: 'Фильтры',
                ),
                if (_hasActiveFilters)
                  Positioned(
                    right: 8,
                    top: 8,
                    child: Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.primary,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ),
        body: BlocBuilder<CocktailListBloc, CocktailListState>(
          builder: (context, state) {
            // Loading state - показываем индикатор загрузки
            if (state is CocktailListLoading) {
              return const LoadingIndicator(
                message: 'Загрузка коктейлей...',
              );
            }

            // Error state - показываем сообщение об ошибке с кнопкой повтора
            if (state is CocktailListError) {
              return ErrorDisplay(
                message: state.message,
                onRetry: () {
                  if (_hasActiveFilters) {
                    _applyFilters(context);
                  } else {
                    context.read<CocktailListBloc>().add(const LoadCocktails());
                  }
                },
              );
            }

            // Loaded state - показываем список коктейлей
            if (state is CocktailListLoaded) {
              // Empty state - показываем сообщение о пустом списке
              if (state.cocktails.isEmpty) {
                return EmptyState(
                  message: _hasActiveFilters
                      ? 'Коктейли не найдены'
                      : 'Список коктейлей пуст',
                  icon: Icons.local_bar_outlined,
                  subtitle: _hasActiveFilters
                      ? 'Попробуйте изменить фильтры'
                      : 'Попробуйте обновить список',
                );
              }

              // Список коктейлей с pull-to-refresh
              return RefreshIndicator(
                onRefresh: () async {
                  if (_hasActiveFilters) {
                    _applyFilters(context);
                  } else {
                    context
                        .read<CocktailListBloc>()
                        .add(const RefreshCocktails());
                  }
                  // Ждем небольшую задержку для визуальной обратной связи
                  await Future.delayed(const Duration(milliseconds: 500));
                },
                child: Column(
                  children: [
                    // Индикатор офлайн-режима
                    if (state.isOffline)
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                        color: Colors.orange.shade700,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(
                              Icons.cloud_off,
                              size: 18,
                              color: Colors.white,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              'Офлайн режим',
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w500,
                                  ),
                            ),
                          ],
                        ),
                      ),
                    // Индикатор активных фильтров
                    if (_hasActiveFilters)
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        color: Theme.of(context).colorScheme.primaryContainer,
                        child: Row(
                          children: [
                            Icon(
                              Icons.filter_alt,
                              size: 16,
                              color: Theme.of(context)
                                  .colorScheme
                                  .onPrimaryContainer,
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                _buildFilterText(),
                                style: Theme.of(context)
                                    .textTheme
                                    .bodySmall
                                    ?.copyWith(
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onPrimaryContainer,
                                    ),
                              ),
                            ),
                            TextButton(
                              onPressed: () {
                                setState(() {
                                  _selectedCategory = null;
                                  _selectedAlcoholic = null;
                                });
                                context
                                    .read<CocktailListBloc>()
                                    .add(const ClearFilters());
                              },
                              child: const Text('Сбросить'),
                            ),
                          ],
                        ),
                      ),
                    // Список коктейлей с эффективным рендерингом и анимациями
                    Expanded(
                      child: ListView.builder(
                        itemCount: state.cocktails.length,
                        physics: const AlwaysScrollableScrollPhysics(),
                        itemBuilder: (context, index) {
                          final cocktail = state.cocktails[index];
                          return TweenAnimationBuilder<double>(
                            tween: Tween(begin: 0.0, end: 1.0),
                            duration:
                                Duration(milliseconds: 300 + (index * 50)),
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
                      ),
                    ),
                  ],
                ),
              );
            }

            // Initial state - показываем подсказку
            return const Center(
              child: Text('Загрузите коктейли'),
            );
          },
        ),
      ),
    );
  }

  String _buildFilterText() {
    final filters = <String>[];
    if (_selectedCategory != null) {
      filters.add('Категория: $_selectedCategory');
    }
    if (_selectedAlcoholic != null) {
      filters.add('Тип: $_selectedAlcoholic');
    }
    return filters.join(' • ');
  }
}
