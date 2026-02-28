import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/favorites_bloc.dart';
import '../bloc/favorites_event.dart';
import '../bloc/favorites_state.dart';
import '../../../cocktails/presentation/widgets/loading_indicator.dart';
import '../../../cocktails/presentation/widgets/error_display.dart';
import '../../../cocktails/presentation/widgets/empty_state.dart';
import '../../../cocktails/presentation/widgets/cocktail_card.dart';
import '../../../../injection_container.dart';

/// Страница избранных коктейлей
///
/// Отображает список коктейлей, сохраненных пользователем в избранное.
/// Использует те же CocktailCard виджеты для единообразия интерфейса.
/// Показывает пустое состояние, если избранное пусто.
class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: sl<FavoritesBloc>(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Избранное'),
        ),
        body: BlocBuilder<FavoritesBloc, FavoritesState>(
          builder: (context, state) {
            // Loading state - показываем индикатор загрузки
            if (state is FavoritesLoading) {
              return const LoadingIndicator(
                message: 'Загрузка избранного...',
              );
            }

            // Error state - показываем сообщение об ошибке с кнопкой повтора
            if (state is FavoritesError) {
              return ErrorDisplay(
                message: state.message,
                onRetry: () {
                  context.read<FavoritesBloc>().add(const LoadFavorites());
                },
              );
            }

            // Loaded state - показываем список избранных коктейлей
            if (state is FavoritesLoaded) {
              // Empty state - показываем сообщение о пустом избранном
              if (state.favorites.isEmpty) {
                return const EmptyState(
                  message: 'Избранное пусто',
                  icon: Icons.favorite_border,
                  subtitle:
                      'Добавьте коктейли в избранное, чтобы они появились здесь',
                );
              }

              // Список избранных коктейлей в виде сетки с анимациями
              return GridView.builder(
                padding: const EdgeInsets.all(16),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.85,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                ),
                itemCount: state.favorites.length,
                itemBuilder: (context, index) {
                  final cocktail = state.favorites[index];
                  return TweenAnimationBuilder<double>(
                    tween: Tween(begin: 0.0, end: 1.0),
                    duration: Duration(milliseconds: 300 + (index * 50)),
                    curve: Curves.easeOutCubic,
                    builder: (context, value, child) {
                      return Transform.scale(
                        scale: 0.8 + (0.2 * value),
                        child: Opacity(
                          opacity: value,
                          child: child,
                        ),
                      );
                    },
                    child: CocktailCard(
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

            // Initial state - показываем подсказку
            return const Center(
              child: Text('Загрузите избранное'),
            );
          },
        ),
      ),
    );
  }
}
