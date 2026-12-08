/// Body sent to the signup endpoint.
///
/// The store backend expects `name`, `email`, `password`, `phone` and
/// `rePassword`. The design has no confirm-password field, so [rePassword] is
/// sent equal to [password].
///
/// TODO(api): rename the keys in [toJson] if the backend ever changes them.
class RegisterRequest {
  const RegisterRequest({
    required this.name,
    required this.email,
    required this.phone,
    required this.password,
  });

  final String name;
  final String email;
  final String phone;
  final String password;

  Map<String, dynamic> toJson() => <String, dynamic>{
        'name': name,
        'email': email,
        'password': password,
        'rePassword': password,
        'phone': phone,
      };

  factory RegisterRequest.fromJson(Map<String, dynamic> json) => RegisterRequest(
        name: json['name']?.toString() ?? '',
        email: json['email']?.toString() ?? '',
        phone: json['phone']?.toString() ?? '',
        password: json['password']?.toString() ?? '',
      );

  @override
  String toString() => 'RegisterRequest(email: $email, phone: $phone)';
}
