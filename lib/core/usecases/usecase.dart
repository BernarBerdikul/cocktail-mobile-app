import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../error/failures.dart';

/// Abstract base class for all use cases in the application
/// 
/// [Type] - The return type of the use case
/// [Params] - The parameters required by the use case
abstract class UseCase<Type, Params> {
  /// Executes the use case with the given parameters
  Future<Either<Failure, Type>> call(Params params);
}

/// Class to be used when a use case doesn't require any parameters
class NoParams extends Equatable {
  @override
  List<Object> get props => [];
}
