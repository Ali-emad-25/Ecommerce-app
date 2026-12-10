import '../../../../core/api/api_endpoints.dart';
import '../../../../core/api/dio_consumer.dart';
import '../models/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<UserModel> register({
    required String name,
    required String email,
    required String password,
    required String rePassword,
    required String phone,
  });

  Future<UserModel> login({required String email, required String password});

  Future<String> forgotPassword({required String email});

  Future<void> verifyResetCode({required String resetCode});

  Future<String> resetPassword({
    required String email,
    required String newPassword,
  });

  Future<String> changeMyPassword({
    required String currentPassword,
    required String password,
    required String rePassword,
  });

  Future<UserModel> updateMe({
    required String name,
    required String email,
    required String phone,
  });

  Future<List<UserModel>> getAllUsers();

  Future<bool> verifyToken();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final DioConsumer api;

  AuthRemoteDataSourceImpl(this.api);

  @override
  Future<UserModel> register({
    required String name,
    required String email,
    required String password,
    required String rePassword,
    required String phone,
  }) async {
    final json = await api.post(
      ApiEndpoints.signUp,
      body: {
        'name': name,
        'email': email,
        'password': password,
        'rePassword': rePassword,
        'phone': phone,
      },
    );
    return UserModel.fromAuthJson(json);
  }

  @override
  Future<UserModel> login({
    required String email,
    required String password,
  }) async {
    final json = await api.post(
      ApiEndpoints.signIn,
      body: {'email': email, 'password': password},
    );
    return UserModel.fromAuthJson(json);
  }

  @override
  Future<String> forgotPassword({required String email}) async {
    final json = await api.post(
      ApiEndpoints.forgotPassword,
      body: {'email': email},
    );
    return json['message']?.toString() ?? 'Reset code sent to your email';
  }

  @override
  Future<void> verifyResetCode({required String resetCode}) async {
    await api.post(
      ApiEndpoints.verifyResetCode,
      body: {'resetCode': resetCode},
    );
  }

  @override
  Future<String> resetPassword({
    required String email,
    required String newPassword,
  }) async {
    final json = await api.put(
      ApiEndpoints.resetPassword,
      body: {'email': email, 'newPassword': newPassword},
    );
    return json['token']?.toString() ?? '';
  }

  @override
  Future<String> changeMyPassword({
    required String currentPassword,
    required String password,
    required String rePassword,
  }) async {
    // The `token` header is added by AuthInterceptor.
    final json = await api.put(
      ApiEndpoints.changeMyPassword,
      body: {
        'currentPassword': currentPassword,
        'password': password,
        'rePassword': rePassword,
      },
    );
    return json['token']?.toString() ?? '';
  }

  @override
  Future<UserModel> updateMe({
    required String name,
    required String email,
    required String phone,
  }) async {
    final json = await api.put(
      ApiEndpoints.updateMe,
      body: {'name': name, 'email': email, 'phone': phone},
    );
    return UserModel.fromAuthJson(json);
  }

  @override
  Future<List<UserModel>> getAllUsers() async {
    final json = await api.get(ApiEndpoints.users);
    final data = json['data'] ?? json['users'];
    if (data is! List) return const [];
    return data
        .whereType<Map>()
        .map((e) => UserModel.fromUserJson(Map<String, dynamic>.from(e)))
        .toList();
  }

  @override
  Future<bool> verifyToken() async {
    final json = await api.get(ApiEndpoints.verifyToken);
    return json['message']?.toString().toLowerCase() == 'verified';
  }
}