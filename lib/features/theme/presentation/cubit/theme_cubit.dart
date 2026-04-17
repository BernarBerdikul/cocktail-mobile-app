import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';
import 'theme_state.dart';

/// Cubit для управления темой приложения
class ThemeCubit extends Cubit<ThemeState> {
  ThemeCubit({required Box settingsBox})
      : _settingsBox = settingsBox,
        super(ThemeState(
          isDarkMode: settingsBox.get('isDarkMode', defaultValue: false),
        ));

  final Box _settingsBox;
  static const String _key = 'isDarkMode';

  /// Переключает тему (светлая ↔ тёмная)
  void toggleTheme() {
    final newValue = !state.isDarkMode;
    _settingsBox.put(_key, newValue);
    emit(ThemeState(isDarkMode: newValue));
  }
}
