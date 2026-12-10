import '../repositories/auth_repository.dart';

class ChangePasswordUseCase {
  final AuthRepository repository;

  ChangePasswordUseCase(this.repository);

  Future<String> call({
    required String currentPassword,
    required String password,
    required String rePassword,
  }) {
    return repository.changeMyPassword(
      currentPassword: currentPassword,
      password: password,
      rePassword: rePassword,
    );
  }
}