import 'package:dio/dio.dart';

import '../session/session_manager.dart';

/// Route's API expects the JWT in a header called `token`
/// (not `Authorization: Bearer`).
class AuthInterceptor extends Interceptor {
  AuthInterceptor(this._session);

  final SessionManager _session;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final token = _session.token;
    if (token != null &&
        token.isNotEmpty &&
        !options.headers.containsKey('token')) {
      options.headers['token'] = token;
    }
    handler.next(options);
  }
}