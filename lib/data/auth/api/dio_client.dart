import 'package:dio/dio.dart';
import 'package:ecommerce_app/core/config/api_config.dart';

/// Builds the single Dio instance the auth feature uses.
///
/// No request logger here on purpose: it would print request bodies, and the
/// login body is an email and a password. If you want logs while debugging, add
/// the interceptor locally and never commit it.
class DioClient {
  DioClient._();

  static Dio create({String baseUrl = ApiConfig.baseUrl}) {
    return Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: ApiConfig.connectTimeout,
        receiveTimeout: ApiConfig.receiveTimeout,
        sendTimeout: ApiConfig.sendTimeout,
        responseType: ResponseType.json,
        headers: const <String, dynamic>{
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
      ),
    );
  }
}
