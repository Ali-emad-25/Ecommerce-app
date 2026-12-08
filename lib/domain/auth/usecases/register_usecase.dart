import 'package:ecommerce_app/domain/auth/entities/auth_session.dart';
import 'package:ecommerce_app/domain/auth/repositories/auth_repository.dart';
import 'package:ecommerce_app/domain/auth/repositories/auth_result.dart';

/// Creates an account and returns the session it comes back with.
///
/// Depends on the abstract repository only.
class RegisterUseCase {
  const RegisterUseCase(this._repository);

  final AuthRepository _repository;

  Future<AuthResult<AuthSession>> call({
    required String name,
    required String email,
    required String phone,
    required String password,
  }) {
    return _repository.register(
      name: name.trim(),
      email: email.trim(),
      phone: phone.trim(),
      password: password,
    );
  }
}
