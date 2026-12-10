import '../entities/user_entity.dart';

abstract class AuthRepository {
  Future<UserEntity> register({
    required String name,
    required String email,
    required String password,
    required String rePassword,
    required String phone,
  });

  Future<UserEntity> login({
    required String email,
    required String password,
  });

  /// Returns the server message (e.g. "Reset code sent to your email").
  Future<String> forgotPassword({required String email});

  Future<void> verifyResetCode({required String resetCode});

  /// Returns the new JWT.
  Future<String> resetPassword({
    required String email,
    required String newPassword,
  });

  Future<String> changeMyPassword({
    required String currentPassword,
    required String password,
    required String rePassword,
  });

  Future<UserEntity> updateMe({
    required String name,
    required String email,
    required String phone,
  });

  Future<List<UserEntity>> getAllUsers();

  /// true when the saved token is still valid.
  Future<bool> verifyToken();
}