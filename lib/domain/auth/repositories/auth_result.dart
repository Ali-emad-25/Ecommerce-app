import '../errors/auth_failure.dart';

/// Minimal typed result: success carries data, failure carries an
/// [AuthFailure]. No extra package needed; swap it for `dartz` or `fpdart` if
/// the project already uses one.
sealed class AuthResult<T> {
  const AuthResult();
}

class AuthSuccess<T> extends AuthResult<T> {
  const AuthSuccess(this.data);

  final T data;
}

class AuthFailureResult<T> extends AuthResult<T> {
  const AuthFailureResult(this.failure);

  final AuthFailure failure;
}
