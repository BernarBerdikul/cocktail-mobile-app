import 'package:equatable/equatable.dart';

/// Состояние темы приложения
class ThemeState extends Equatable {
  const ThemeState({required this.isDarkMode});

  final bool isDarkMode;

  @override
  List<Object> get props => [isDarkMode];
}
