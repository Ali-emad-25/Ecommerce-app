class ApiEndpoints {
  ApiEndpoints._();

  static const String baseUrl = 'https://ecommerce.routemisr.com/api/v1/';

  // auth
  static const String signUp = 'auth/signup';
  static const String signIn = 'auth/signin';
  static const String forgotPassword = 'auth/forgotPasswords';
  static const String verifyResetCode = 'auth/verifyResetCode';
  static const String resetPassword = 'auth/resetPassword';
  static const String verifyToken = 'auth/verifyToken';

  // users
  static const String changeMyPassword = 'users/changeMyPassword';
  static const String updateMe = 'users/updateMe/';
  static const String users = 'users';
}