/// Body sent to the login endpoint.
///
/// The store backend authenticates by email:
/// `{"email": "...", "password": "..."}`.
///
/// TODO(api): rename the keys in [toJson] if the backend ever changes them
/// (for example back to `username`). Nothing else changes.
class LoginRequest {
  const LoginRequest({required this.email, required this.password});

  final String email;
  final String password;

  Map<String, dynamic> toJson() => <String, dynamic>{
        'email': email,
        'password': password,
      };

  factory LoginRequest.fromJson(Map<String, dynamic> json) => LoginRequest(
        email: json['email']?.toString() ?? json['username']?.toString() ?? '',
        password: json['password']?.toString() ?? '',
      );

  @override
  String toString() => 'LoginRequest(email: $email)';
}
