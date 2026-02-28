import 'package:cocktail_viewer_app/core/error/failures.dart';

/// Maps Failure types to user-friendly Russian error messages.
/// Shared across all BLoCs to avoid duplication.
String mapFailureToMessage(Failure failure) {
  return switch (failure) {
    ServerFailure _ => 'Failed to load data. Please try again later',
    CacheFailure _ => 'No saved data available',
    NetworkFailure _ => 'Check your internet connection',
    final ValidationFailure f => f.message,
    _ => 'An error occurred',
  };
}
