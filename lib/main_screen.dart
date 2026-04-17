import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'features/cocktails/presentation/pages/cocktail_list_page.dart';
import 'features/cocktails/presentation/pages/search_page.dart';
import 'features/favorites/presentation/pages/favorites_page.dart';
import 'features/theme/presentation/cubit/theme_cubit.dart';

/// Главный экран приложения с нижней навигацией
///
/// Предоставляет три основных раздела:
/// - Главная: список коктейлей
/// - Поиск: поиск коктейлей по названию
/// - Избранное: сохраненные коктейли
///
/// Использует IndexedStack для сохранения состояния страниц при переключении
/// между разделами, что обеспечивает плавную навигацию без задержек.
///
/// Requirements: 7.1, 7.2
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 1; // Начинаем с вкладки "Поиск"

  // Список страниц для каждого раздела
  final List<Widget> _pages = const [
    CocktailListPage(),
    SearchPage(),
    FavoritesPage(),
  ];

  void _onTabTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('MixIt'),
        actions: [
          IconButton(
            icon: Icon(
              context.watch<ThemeCubit>().state.isDarkMode
                  ? Icons.light_mode
                  : Icons.dark_mode,
            ),
            onPressed: () => context.read<ThemeCubit>().toggleTheme(),
            tooltip: 'Переключить тему',
          ),
        ],
      ),
      // IndexedStack сохраняет состояние всех страниц
      // и отображает только активную страницу
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: _onTabTapped,
        type: BottomNavigationBarType.shifting,
        selectedItemColor: Theme.of(context).colorScheme.primary,
        unselectedItemColor: Theme.of(context).colorScheme.onSurfaceVariant,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
            tooltip: 'Cocktail list',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search_outlined),
            activeIcon: Icon(Icons.search),
            label: 'Search',
            tooltip: 'Search cocktails',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_outline),
            activeIcon: Icon(Icons.favorite),
            label: 'Favorites',
            tooltip: 'Favorite cocktails',
          ),
        ],
      ),
    );
  }
}
