import '../../domain/entities/user_entity.dart';

class UserModel extends UserEntity {
  const UserModel({
    required super.name,
    required super.email,
    super.role,
    super.phone,
    super.token,
  });

  /// Shape used by signup / signin / updateMe:
  /// { "message": "success", "user": { name, email, role }, "token": "..." }
  factory UserModel.fromAuthJson(Map<String, dynamic> json) {
    final user = json['user'];
    return UserModel.fromUserJson(
      user is Map ? Map<String, dynamic>.from(user) : <String, dynamic>{},
      token: json['token']?.toString() ?? '',
    );
  }

  /// A plain user object (also used for items of GET /users).
  factory UserModel.fromUserJson(
    Map<String, dynamic> json, {
    String token = '',
  }) {
    return UserModel(
      name: json['name']?.toString() ?? '',
      email: json['email']?.toString() ?? '',
      role: json['role']?.toString() ?? '',
      phone: json['phone']?.toString() ?? '',
      token: token,
    );
  }
}