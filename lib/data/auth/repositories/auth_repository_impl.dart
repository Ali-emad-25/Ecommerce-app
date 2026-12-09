import 'package:dio/dio.dart';
import 'package:ecommerce_app/data/auth/api/auth_api_client.dart';
import 'package:ecommerce_app/data/auth/models/login_request.dart';
import 'package:ecommerce_app/data/auth/models/login_response.dart';
import 'package:ecommerce_app/data/auth/models/register_request.dart';
import 'package:ecommerce_app/data/auth/models/user_model.dart';
import 'package:ecommerce_app/domain/auth/entities/auth_session.dart';
import 'package:ecommerce_app/domain/auth/entities/user.dart';
import 'package:ecommerce_app/domain/auth/errors/auth_failure.dart';
import 'package:ecommerce_app/domain/auth/repositories/auth_repository.dart';
import 'package:ecommerce_app/domain/auth/repositories/auth_result.dart';

/// The HTTP implementation of [AuthRepository].
///
/// This is the only class that knows about Dio, JSON and the API models. It
/// maps every answer into a domain [AuthSession], and every error into a
/// domain [AuthFailure], so the UI never sees a DioException or a model.
class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl(this._api);

  final AuthApiClient _api;

  @override
  Future<AuthResult<AuthSession>> login({
    required String email,
    required String password,
  }) {
    return _guard(
      () => _api.login(LoginRequest(email: email, password: password)),
    );
  }

  @override
  Future<AuthResult<AuthSession>> register({
    required String name,
    required String email,
    required String phone,
    required String password,
  }) {
    return _guard(
      () => _api.register(
        RegisterRequest(
          name: name,
          email: email,
          phone: phone,
          password: password,
        ),
      ),
    );
  }

  /// Runs a request and turns anything that goes wrong into an [AuthFailure].
  Future<AuthResult<AuthSession>> _guard(
    Future<LoginResponse> Function() request,
  ) async {
    try {
      final LoginResponse response = await request();
      final AuthSession session = _toSession(response);

      if (!session.hasToken && session.user == null) {
        return const AuthFailureResult<AuthSession>(
          AuthFailure(
            AuthFailureType.badResponse,
            'The server answered without a token. Check the response mapping.',
          ),
        );
      }

      return AuthSuccess<AuthSession>(session);
    } on DioException catch (error) {
      return AuthFailureResult<AuthSession>(_mapDioError(error));
    } catch (_) {
      return const AuthFailureResult<AuthSession>(
        AuthFailure(
          AuthFailureType.unknown,
          'Something went wrong. Please try again.',
        ),
      );
    }
  }

  /// Model to entity. The only place the two shapes meet.
  AuthSession _toSession(LoginResponse response) {
    final UserModel? model = response.user;
    return AuthSession(
      token: response.token,
      user: model == null
          ? null
          : User(
              id: model.id,
              name: model.name,
              email: model.email,
              role: model.role,
              image: model.image,
            ),
    );
  }

  AuthFailure _mapDioError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      // Added in dio 5.11; remove this line if the project pins an older dio.
      case DioExceptionType.transformTimeout:
        return const AuthFailure(
          AuthFailureType.timeout,
          'The connection timed out. Check your network and try again.',
        );
      case DioExceptionType.connectionError:
        return const AuthFailure(
          AuthFailureType.network,
          'No internet connection. Please try again.',
        );
      case DioExceptionType.badCertificate:
        return const AuthFailure(
          AuthFailureType.network,
          'The server certificate could not be verified.',
        );
      case DioExceptionType.cancel:
        return const AuthFailure(
          AuthFailureType.cancelled,
          'The request was cancelled.',
        );
      case DioExceptionType.badResponse:
        return _mapResponse(error);
      case DioExceptionType.unknown:
        return AuthFailure(
          AuthFailureType.unknown,
          'Something went wrong. Please try again.',
          statusCode: error.response?.statusCode,
        );
    }
  }

  AuthFailure _mapResponse(DioException error) {
    final int? status = error.response?.statusCode;
    final ({String? message, String? field}) error_ =
        _extractError(error.response?.data);

    if (status == 401 || status == 403) {
      return AuthFailure(
        AuthFailureType.unauthorized,
        error_.message ?? 'Incorrect email or password.',
        statusCode: status,
        field: error_.field,
      );
    }
    if (status != null && status >= 500) {
      return AuthFailure(
        AuthFailureType.server,
        error_.message ?? 'The server is not responding right now. Try later.',
        statusCode: status,
        field: error_.field,
      );
    }
    if (status == 400 || status == 422) {
      return AuthFailure(
        AuthFailureType.badRequest,
        error_.message ?? 'Please check the details you entered.',
        statusCode: status,
        field: error_.field,
      );
    }
    return AuthFailure(
      AuthFailureType.unknown,
      error_.message ?? 'Request failed. Please try again.',
      statusCode: status,
      field: error_.field,
    );
  }

  /// Pulls a readable message, and the field it belongs to, out of the
  /// envelopes this API uses:
  /// `{"message": "Incorrect email or password"}` on a 401, and
  /// `{"message": "fail", "errors": {"msg": "must be at least 3 chars",
  ///   "param": "name", "location": "body"}}` on a 400.
  ({String? message, String? field}) _extractError(Object? data) {
    if (data is Map) {
      final Object? errors = data['errors'];
      if (errors is Map && errors.isNotEmpty) {
        final Object? param = errors['param'];
        final String? field = param is String ? param : null;
        final Object? nested = errors['msg'] ?? errors['message'];

        if (nested is String && nested.trim().isNotEmpty) {
          return (message: nested, field: field);
        }

        final Object? first = errors.values.first;
        if (first is List && first.isNotEmpty) {
          return (message: first.first?.toString(), field: field);
        }
        if (first is String && first.isNotEmpty) {
          return (message: first, field: field);
        }
      }

      for (final String key in <String>[
        'message',
        'error',
        'detail',
        'statusMsg',
      ]) {
        final Object? value = data[key];
        if (value is String && !_isPlaceholder(value)) {
          return (message: value, field: null);
        }
      }
    }

    if (data is String && data.trim().isNotEmpty && data.length <= 200) {
      return (message: data, field: null);
    }
    return (message: null, field: null);
  }

  /// The API answers `"message": "fail"` on some errors. That is a status, not
  /// something to show a person.
  bool _isPlaceholder(String value) {
    final String lower = value.trim().toLowerCase();
    return lower.isEmpty || lower == 'fail' || lower == 'false';
  }
}
