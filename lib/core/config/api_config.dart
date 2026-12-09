/// Where the store backend lives.
///
/// The base URL and the paths are here and nowhere else, so pointing the app at
/// another server is a change in this one file.
class ApiConfig {
  ApiConfig._();

  static const String baseUrl = 'https://ecommerce.routemisr.com/api/v1';

  static const String loginPath = '/auth/signin';
  static const String registerPath = '/auth/signup';

  static const Duration connectTimeout = Duration(seconds: 15);
  static const Duration receiveTimeout = Duration(seconds: 20);
  static const Duration sendTimeout = Duration(seconds: 20);
}
