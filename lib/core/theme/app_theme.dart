import 'package:flutter/material.dart';

/// Определения тем приложения
class AppTheme {
  AppTheme._();

  /// Светлая тема (текущая, без изменений)
  static ThemeData get light => ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      );

  /// Тёмная тема в стиле Kiro IDE
  static ThemeData get dark {
    const kiroDarkScheme = ColorScheme(
      brightness: Brightness.dark,
      // Основные цвета
      primary: Color(0xFF7C3AED), // Яркий фиолетовый — акценты
      onPrimary: Color(0xFFFFFFFF), // Белый текст на primary
      primaryContainer: Color(0xFF2D1B69), // Тёмный фиолетовый контейнер
      onPrimaryContainer: Color(0xFFE0D0FF), // Светлый текст на контейнере
      // Вторичные цвета
      secondary: Color(0xFF9F7AEA), // Мягкий фиолетовый
      onSecondary: Color(0xFFFFFFFF),
      secondaryContainer: Color(0xFF2A2040),
      onSecondaryContainer: Color(0xFFD4C4F0),
      // Третичные цвета
      tertiary: Color(0xFFA78BFA), // Лавандовый
      onTertiary: Color(0xFFFFFFFF),
      tertiaryContainer: Color(0xFF322650),
      onTertiaryContainer: Color(0xFFE0D4FF),
      // Ошибки
      error: Color(0xFFFF6B6B),
      onError: Color(0xFFFFFFFF),
      errorContainer: Color(0xFF3D1414),
      onErrorContainer: Color(0xFFFFB4B4),
      // Поверхности
      surface: Color(0xFF1E1B2E), // Основная поверхность — тёмно-фиолетовая
      onSurface: Color(0xFFE6E1E5), // Светлый текст
      onSurfaceVariant: Color(0xFFCAC4D0), // Вторичный текст
      surfaceContainerHighest: Color(0xFF2A2540), // Поля ввода
      // Контуры и прочее
      outline: Color(0xFF49454F),
      outlineVariant: Color(0xFF332D41),
      inverseSurface: Color(0xFFE6E1E5),
      onInverseSurface: Color(0xFF1A1A2E),
      inversePrimary: Color(0xFF6200EE),
      shadow: Color(0xFF000000),
      scrim: Color(0xFF000000),
      surfaceTint: Color(0xFF7C3AED),
    );

    return ThemeData(
      colorScheme: kiroDarkScheme,
      useMaterial3: true,
      scaffoldBackgroundColor: const Color(0xFF1A1A2E), // Глубокий фон
      // Настройка AppBar
      appBarTheme: const AppBarTheme(
        backgroundColor: Color(0xFF1A1A2E),
        foregroundColor: Color(0xFFE6E1E5),
        elevation: 0,
        surfaceTintColor: Colors.transparent,
      ),
      // Настройка Card
      cardTheme: CardThemeData(
        color: const Color(0xFF1E1B2E),
        elevation: 2,
        shadowColor: const Color(0xFF7C3AED).withOpacity(0.3),
      ),
      // Настройка BottomNavigationBar
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: Color(0xFF1A1A2E),
        selectedItemColor: Color(0xFF7C3AED),
        unselectedItemColor: Color(0xFF8E8E93),
      ),
    );
  }
}
