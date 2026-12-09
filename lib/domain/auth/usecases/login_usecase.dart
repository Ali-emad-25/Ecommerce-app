import 'package:ecommerce_app/domain/auth/entities/auth_session.dart';
import 'package:ecommerce_app/domain/auth/repositories/auth_repository.dart';
import 'package:ecommerce_app/domain/auth/repositories/auth_result.dart';

/// Signs an existing user in.
///
/// Depends on the abstract repository only, so it can be tested with a fake and
/// knows nothing about Dio.
class LoginUseCase {
  const LoginUseCase(this._repository);

  final AuthRepository _repository;

  Future<AuthResult<AuthSession>> call({
    required String email,
    required String password,
  }) {
    // Surrounding spaces in an email are never meaningful.
    return _repository.login(email: email.trim(), password: password);
  }
}
