/// What went wrong on an auth call, in a shape the UI can switch on.
enum AuthFailureType {
  network,
  timeout,
  unauthorized,
  badRequest,
  server,
  badResponse,
  cancelled,
  unknown,
}

/// A typed failure: the category the UI reacts to, a message it can show, the
/// HTTP status when there was one, and the request field the server blamed
/// when it named one.
class AuthFailure {
  const AuthFailure(this.type, this.message, {this.statusCode, this.field});

  final AuthFailureType type;
  final String message;
  final int? statusCode;

  /// The request field the server blamed ('name', 'email', 'password',
  /// 'phone'), when it said which one. Null for errors about the request as a
  /// whole, such as a 401.
  final String? field;

  bool get isUnauthorized => type == AuthFailureType.unauthorized;

  @override
  String toString() =>
      'AuthFailure($type, statusCode: $statusCode, field: $field, $message)';
}
