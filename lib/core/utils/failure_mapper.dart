import 'package:cocktail_viewer_app/core/error/failures.dart';

/// Maps Failure types to user-friendly Russian error messages.
/// Shared across all BLoCs to avoid duplication.
String mapFailureToMessage(Failure failure) {
  return switch (failure) {
    ServerFailure _ => 'Не удалось загрузить данные. Попробуйте позже',
    CacheFailure _ => 'Нет сохраненных данных',
    NetworkFailure _ => 'Проверьте подключение к интернету',
    final ValidationFailure f => f.message,
    _ => 'Произошла ошибка',
  };
}
