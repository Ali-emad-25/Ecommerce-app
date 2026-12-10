import '../repositories/auth_repository.dart';

class VerifyTokenUseCase {
  final AuthRepository repository;

  VerifyTokenUseCase(this.repository);

  Future<bool> call() => repository.verifyToken();
}