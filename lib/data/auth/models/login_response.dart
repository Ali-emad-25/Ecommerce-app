import 'dart:convert';

import 'user_model.dart';

/// Response of the login and signup endpoints.
///
/// Real shape of the store backend, checked against the live API:
/// `{"message": "success", "token": "eyJhbGci...",
///   "user": {"name": "...", "email": "...", "role": "user"}}`
/// The token is top level and the user is a nested object. The user object
/// carries no id field, so the id is read from the token's `id` claim and put
/// on [UserModel.id].
///
/// TODO(api): if the backend ever returns an `_id` or `id` inside `user`, that
/// wins automatically (it is checked first). [fromJson] also accepts
/// `accessToken`/`access_token` and a flat user, so a small change does not
/// break the screen.
class LoginResponse {
  const LoginResponse({
    required this.token,
    this.user,
    this.message,
    this.refreshToken,
  });

  final String token;
  final UserModel? user;
  final String? message;
  final String? refreshToken;

  bool get hasToken => token.isNotEmpty;

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    final Object? rawToken =
        json['token'] ?? json['accessToken'] ?? json['access_token'];
    final String token = rawToken?.toString() ?? '';
    final Object? rawUser = json['user'];
    final Object? rawRefresh = json['refreshToken'] ?? json['refresh_token'];

    UserModel? user = rawUser is Map
        ? UserModel.fromJson(Map<String, dynamic>.from(rawUser))
        : UserModel.tryFromJson(json);

    // The API's user object has no id; the token's `id` claim does.
    if (user != null && (user.id == null || user.id!.isEmpty)) {
      final String? tokenId = _idFromToken(token);
      if (tokenId != null) user = user.copyWith(id: tokenId);
    }

    return LoginResponse(
      token: token,
      refreshToken: rawRefresh?.toString(),
      message: json['message']?.toString(),
      user: user,
    );
  }

  /// Reads the `id` (or `_id` / `sub`) claim out of a JWT. This is reading a
  /// claim for display, not verifying the token.
  static String? _idFromToken(String token) {
    final List<String> parts = token.split('.');
    if (parts.length < 2) return null;

    String payload = parts[1].replaceAll('-', '+').replaceAll('_', '/');
    while (payload.length % 4 != 0) {
      payload += '=';
    }

    try {
      final Object? decoded = jsonDecode(utf8.decode(base64.decode(payload)));
      if (decoded is Map) {
        final Object? id = decoded['id'] ?? decoded['_id'] ?? decoded['sub'];
        return id?.toString();
      }
    } catch (_) {
      // A token that is not a readable JWT is not an error here.
    }
    return null;
  }

  Map<String, dynamic> toJson() => <String, dynamic>{
        if (message != null) 'message': message,
        'token': token,
        if (refreshToken != null) 'refreshToken': refreshToken,
        if (user != null) 'user': user!.toJson(),
      };

  @override
  String toString() => 'LoginResponse(hasToken: $hasToken, user: $user)';
}
