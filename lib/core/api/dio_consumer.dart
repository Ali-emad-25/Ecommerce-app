import 'package:dio/dio.dart';

import '../errors/exceptions.dart';

/// Thin wrapper around [Dio]: every call returns a decoded JSON map and every
/// failure is converted into a [ServerException] with a readable message.
class DioConsumer {
  DioConsumer(this._dio);

  final Dio _dio;

  Future<Map<String, dynamic>> get(
    String path, {
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
  }) {
    return _send(
      () => _dio.get(
        path,
        queryParameters: queryParameters,
        options: Options(headers: headers),
      ),
    );
  }

  Future<Map<String, dynamic>> post(
    String path, {
    Map<String, dynamic>? body,
    Map<String, dynamic>? headers,
  }) {
    return _send(
      () => _dio.post(path, data: body, options: Options(headers: headers)),
    );
  }

  Future<Map<String, dynamic>> put(
    String path, {
    Map<String, dynamic>? body,
    Map<String, dynamic>? headers,
  }) {
    return _send(
      () => _dio.put(path, data: body, options: Options(headers: headers)),
    );
  }

  Future<Map<String, dynamic>> _send(
    Future<Response<dynamic>> Function() request,
  ) async {
    try {
      final response = await request();
      final data = response.data;
      if (data is Map) return Map<String, dynamic>.from(data);
      return <String, dynamic>{};
    } on DioException catch (e) {
      throw _mapError(e);
    }
  }

  ServerException _mapError(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const ServerException(
          'Connection timed out. Please try again.',
        );
      case DioExceptionType.connectionError:
        return const ServerException(
          'No internet connection. Check your network and try again.',
        );
      case DioExceptionType.cancel:
        return const ServerException('Request was cancelled.');
      case DioExceptionType.badResponse:
        return ServerException(
          _extractMessage(e.response),
          statusCode: e.response?.statusCode,
        );
      default:
        return const ServerException('Something went wrong. Please try again.');
    }
  }

  /// Route returns errors in a few shapes:
  ///  { "message": "Incorrect email or password" }
  ///  { "statusMsg": "fail", "message": "fail", "errors": { "msg": "..." } }
  String _extractMessage(Response<dynamic>? response) {
    final data = response?.data;
    if (data is Map) {
      final errors = data['errors'];
      if (errors is Map && errors['msg'] != null) {
        return errors['msg'].toString();
      }
      if (errors is List && errors.isNotEmpty) {
        final first = errors.first;
        if (first is Map && first['msg'] != null) return first['msg'].toString();
      }
      final message = data['message'];
      if (message != null && message.toString().trim().isNotEmpty) {
        return message.toString();
      }
    }
    return 'Something went wrong (${response?.statusCode ?? 'unknown'}).';
  }
}