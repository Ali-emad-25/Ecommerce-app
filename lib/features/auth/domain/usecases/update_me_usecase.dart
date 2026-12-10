import '../entities/user_entity.dart';
import '../repositories/auth_repository.dart';

class UpdateMeUseCase {
  final AuthRepository repository;

  UpdateMeUseCase(this.repository);

  Future<UserEntity> call({
    required String name,
    required String email,
    required String phone,
  }) {
    return repository.updateMe(name: name, email: email, phone: phone);
  }
}