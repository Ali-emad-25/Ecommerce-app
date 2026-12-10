import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/session/session_manager.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_data_source.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final SessionManager session;

  AuthRepositoryImpl(this.remoteDataSource, this.session);

  /// Converts data-layer exceptions into domain [Failure]s.
  Future<T> _guard<T>(Future<T> Function() call) async {
    try {
      return await call();
    } on ServerException catch (e) {
      throw Failure(e.message);
    } on Failure {
      rethrow;
    } catch (_) {
      throw const Failure('Something went wrong. Please try again.');
    }
  }

  @override
  Future<UserEntity> register({
    required String name,
    required String email,
    required String password,
    required String rePassword,
    required String phone,
  }) {
    return _guard(() async {
      final user = await remoteDataSource.register(
        name: name,
        email: email,
        password: password,
        rePassword: rePassword,
        phone: phone,
      );
      session.saveToken(user.token);
      return user;
    });
  }

  @override
  Future<UserEntity> login({
    required String email,
    required String password,
  }) {
    return _guard(() async {
      final user = await remoteDataSource.login(
        email: email,
        password: password,
      );
      session.saveToken(user.token);
      return user;
    });
  }

  @override
  Future<String> forgotPassword({required String email}) {
    return _guard(() => remoteDataSource.forgotPassword(email: email));
  }

  @override
  Future<void> verifyResetCode({required String resetCode}) {
    return _guard(() => remoteDataSource.verifyResetCode(resetCode: resetCode));
  }

  @override
  Future<String> resetPassword({
    required String email,
    required String newPassword,
  }) {
    // The user is sent back to the login screen afterwards, so the returned
    // token is not stored as a session.
    return _guard(
      () => remoteDataSource.resetPassword(
        email: email,
        newPassword: newPassword,
      ),
    );
  }

  @override
  Future<String> changeMyPassword({
    required String currentPassword,
    required String password,
    required String rePassword,
  }) {
    return _guard(() async {
      final token = await remoteDataSource.changeMyPassword(
        currentPassword: currentPassword,
        password: password,
        rePassword: rePassword,
      );
      if (token.isNotEmpty) session.saveToken(token);
      return token;
    });
  }

  @override
  Future<UserEntity> updateMe({
    required String name,
    required String email,
    required String phone,
  }) {
    return _guard(
      () => remoteDataSource.updateMe(name: name, email: email, phone: phone),
    );
  }

  @override
  Future<List<UserEntity>> getAllUsers() {
    return _guard(() => remoteDataSource.getAllUsers());
  }

  @override
  Future<bool> verifyToken() {
    return _guard(() => remoteDataSource.verifyToken());
  }
}