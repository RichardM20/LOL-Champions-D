import 'package:equatable/equatable.dart';

/// Outcome of a data request: either [DataSuccess] or [DataFailed].
sealed class DataState<T> extends Equatable {
  const DataState();
}

final class DataSuccess<T> extends DataState<T> {
  const DataSuccess(this.data);

  final T data;

  @override
  List<Object?> get props => [data];
}

final class DataFailed<T> extends DataState<T> {
  const DataFailed(this.failure);

  final Failure failure;

  @override
  List<Object?> get props => [failure];
}

/// Reasons a request can fail, independent of the library that made it.
enum Failure {
  /// The server could not be reached or took too long to answer.
  connection,

  /// The requested champion does not exist.
  notFound,

  /// The server answered with an error.
  server,

  /// The answer did not have the expected format.
  invalidData,
}
