import '../errors/failures.dart';

/// A type that represents either a success with a value or a failure with an error
sealed class Result<T> {
  const Result();

  /// Creates a successful result with a value
  const factory Result.success(T value) = Success<T>;

  /// Creates a failed result with a failure
  const factory Result.failure(Failure failure) = Failed<T>;

  /// Returns true if this is a success result
  bool get isSuccess => this is Success<T>;

  /// Returns true if this is a failure result
  bool get isFailure => this is Failed<T>;

  /// Executes the appropriate callback based on the result type
  R when<R>({
    required R Function(T value) success,
    required R Function(Failure failure) failure,
  }) {
    return switch (this) {
      Success(value: final value) => success(value),
      Failed(failure: final fail) => failure(fail),
    };
  }

  /// Gets the value if success, otherwise returns null
  T? get valueOrNull => switch (this) {
    Success(value: final value) => value,
    Failed() => null,
  };

  /// Gets the failure if failed, otherwise returns null
  Failure? get failureOrNull => switch (this) {
    Success() => null,
    Failed(failure: final failure) => failure,
  };
}

/// Represents a successful result
class Success<T> extends Result<T> {
  final T value;
  const Success(this.value);
}

/// Represents a failed result
class Failed<T> extends Result<T> {
  final Failure failure;
  const Failed(this.failure);
}
