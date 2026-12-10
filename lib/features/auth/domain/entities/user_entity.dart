class UserEntity {
  final String name;
  final String email;
  final String role;
  final String phone;
  final String token;

  const UserEntity({
    required this.name,
    required this.email,
    this.role = '',
    this.phone = '',
    this.token = '',
  });
}