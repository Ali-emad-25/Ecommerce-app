import 'package:dio/dio.dart';
import 'package:ecommerce_app/core/config/api_config.dart';
import 'package:ecommerce_app/data/auth/models/login_request.dart';
import 'package:ecommerce_app/data/auth/models/login_response.dart';
import 'package:ecommerce_app/data/auth/models/register_request.dart';
import 'package:retrofit/retrofit.dart';

part 'auth_api_client.g.dart';

/// The store API, one method per endpoint.
///
/// Run `dart run build_runner build --delete-conflicting-outputs` after any
/// change here: the real implementation lives in the generated .g.dart file.
@RestApi()
abstract class AuthApiClient {
  factory AuthApiClient(Dio dio, {String? baseUrl}) = _AuthApiClient;

  /// POST /auth/signin
  @POST(ApiConfig.loginPath)
  Future<LoginResponse> login(@Body() LoginRequest request);

  /// POST /auth/signup
  @POST(ApiConfig.registerPath)
  Future<LoginResponse> register(@Body() RegisterRequest request);
}
