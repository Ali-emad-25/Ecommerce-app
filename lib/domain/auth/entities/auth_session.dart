import 'user.dart';

/// A successful signin or signup: the token to send on later calls, and the
/// user it belongs to.
class AuthSession {
  const AuthSession({required this.token, this.user});

  final String token;
  final User? user;

  bool get hasToken => token.isNotEmpty;

  @override
  String toString() => 'AuthSession(hasToken: $hasToken, user: $user)';
}
