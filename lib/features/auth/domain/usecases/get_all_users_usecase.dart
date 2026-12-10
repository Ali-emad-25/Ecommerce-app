import '../entities/user_entity.dart';
import '../repositories/auth_repository.dart';

class GetAllUsersUseCase {
  final AuthRepository repository;

  GetAllUsersUseCase(this.repository);

  Future<List<UserEntity>> call() => repository.getAllUsers();
}