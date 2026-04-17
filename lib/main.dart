import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'injection_container.dart' as di;
import 'main_screen.dart';
import 'features/cocktails/presentation/pages/cocktail_details_page.dart';
import 'features/favorites/presentation/bloc/favorites_bloc.dart';
import 'features/favorites/presentation/bloc/favorites_event.dart';
import 'features/theme/presentation/cubit/theme_cubit.dart';
import 'features/theme/presentation/cubit/theme_state.dart';
import 'core/theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Hive
  await Hive.initFlutter();

  // Initialize Dependency Injection
  await di.init();

  runApp(const CocktailViewerApp());
}

/// Main application widget
///
/// Настраивает MaterialApp с роутингом и темой приложения.
/// Главный экран - MainScreen с нижней навигацией.
/// Детали коктейля открываются через именованный роут '/details'.
class CocktailViewerApp extends StatelessWidget {
  const CocktailViewerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: di.sl<FavoritesBloc>()..add(const LoadFavorites()),
      child: BlocProvider.value(
        value: di.sl<ThemeCubit>(),
        child: BlocBuilder<ThemeCubit, ThemeState>(
          builder: (context, themeState) {
            return MaterialApp(
              title: 'MixIt',
              debugShowCheckedModeBanner: false,
              theme: AppTheme.light,
              darkTheme: AppTheme.dark,
              themeMode: themeState.isDarkMode ? ThemeMode.dark : ThemeMode.light,
              // Главный экран с нижней навигацией
              home: const MainScreen(),
              // Роуты приложения
              routes: {
                '/details': (context) {
                  // Получаем cocktail id из аргументов навигации
                  final cocktailId =
                      ModalRoute.of(context)?.settings.arguments as String;
                  return CocktailDetailsPage(cocktailId: cocktailId);
                },
              },
            );
          },
        ),
      ),
    );
  }
}
