import 'app_exception.dart';

/// Sealed result wrapper — every repository/async method returns this
/// instead of throwing, per Section 2.4 of the spec.
sealed class AppResult<T> {
  const AppResult();

  R when<R>({
    required R Function(T data) success,
    required R Function(AppException error) failure,
  }) {
    final self = this;
    if (self is AppSuccess<T>) return success(self.data);
    if (self is AppFailure<T>) return failure(self.error);
    throw StateError('Unreachable');
  }

  bool get isSuccess => this is AppSuccess<T>;
}

class AppSuccess<T> extends AppResult<T> {
  final T data;
  const AppSuccess(this.data);
}

class AppFailure<T> extends AppResult<T> {
  final AppException error;
  const AppFailure(this.error);
}
