import 'package:ecommerce_app/domain/auth/entities/auth_session.dart';
import 'package:ecommerce_app/domain/auth/repositories/auth_result.dart';

/// What the app needs from auth, expressed without HTTP, JSON or Dio.
///
/// The data layer implements this interface; the presentation layer only ever
/// sees it, through the usecases.
abstract class AuthRepository {
  Future<AuthResult<AuthSession>> login({
    required String email,
    required String password,
  });

  Future<AuthResult<AuthSession>> register({
    required String name,
    required String email,
    required String phone,
    required String password,
  });
}
