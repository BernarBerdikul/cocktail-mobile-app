import 'package:equatable/equatable.dart';

/// Abstract base class for all failures in the application
abstract class Failure extends Equatable {
  const Failure();
  
  @override
  List<Object> get props => [];
}

/// Failure when server returns an error
class ServerFailure extends Failure {
  const ServerFailure();
}

/// Failure when cache operation fails
class CacheFailure extends Failure {
  const CacheFailure();
}

/// Failure when network connection is unavailable
class NetworkFailure extends Failure {
  const NetworkFailure();
}

/// Failure when input validation fails
class ValidationFailure extends Failure {
  final String message;

  const ValidationFailure(this.message);

  @override
  List<Object> get props => [message];
}
