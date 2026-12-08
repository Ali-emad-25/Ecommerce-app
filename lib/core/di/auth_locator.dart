import 'package:dio/dio.dart';
import 'package:ecommerce_app/core/config/api_config.dart';
import 'package:ecommerce_app/data/auth/api/auth_api_client.dart';
import 'package:ecommerce_app/data/auth/api/dio_client.dart';
import 'package:ecommerce_app/data/auth/repositories/auth_repository_impl.dart';
import 'package:ecommerce_app/domain/auth/repositories/auth_repository.dart';
import 'package:ecommerce_app/domain/auth/usecases/login_usecase.dart';
import 'package:ecommerce_app/domain/auth/usecases/register_usecase.dart';
import 'package:ecommerce_app/features/ui/auth/login/feature/cubit/login_cubit.dart';
import 'package:ecommerce_app/features/ui/auth/register/feature/cubit/register_cubit.dart';
import 'package:get_it/get_it.dart';

/// The composition root for the auth feature: the only place the layers meet.
///
/// Dio -> AuthApiClient (data) -> AuthRepository (domain interface, implemented
/// in data) -> usecases (domain) -> cubits (presentation).
///
/// Every getter calls [init] first, so nothing has to be registered in
/// `main()`: the first screen that asks for a cubit sets the graph up.
class AuthLocator {
  AuthLocator._();

  static final GetIt _getIt = GetIt.instance;

  static void init() {
    if (!_getIt.isRegistered<Dio>()) {
      _getIt.registerLazySingleton<Dio>(
        () => DioClient.create(baseUrl: ApiConfig.baseUrl),
      );
    }

    if (!_getIt.isRegistered<AuthApiClient>()) {
      _getIt.registerLazySingleton<AuthApiClient>(
        () => AuthApiClient(_getIt<Dio>()),
      );
    }

    // Registered under the domain interface, built by the data implementation.
    if (!_getIt.isRegistered<AuthRepository>()) {
      _getIt.registerLazySingleton<AuthRepository>(
        () => AuthRepositoryImpl(_getIt<AuthApiClient>()),
      );
    }

    if (!_getIt.isRegistered<LoginUseCase>()) {
      _getIt.registerLazySingleton<LoginUseCase>(
        () => LoginUseCase(_getIt<AuthRepository>()),
      );
    }

    if (!_getIt.isRegistered<RegisterUseCase>()) {
      _getIt.registerLazySingleton<RegisterUseCase>(
        () => RegisterUseCase(_getIt<AuthRepository>()),
      );
    }
  }

  static AuthRepository get authRepository {
    init();
    return _getIt<AuthRepository>();
  }

  static LoginUseCase get loginUseCase {
    init();
    return _getIt<LoginUseCase>();
  }

  static RegisterUseCase get registerUseCase {
    init();
    return _getIt<RegisterUseCase>();
  }

  /// A fresh cubit for each login screen.
  static LoginCubit createLoginCubit() => LoginCubit(loginUseCase);

  /// A fresh cubit for each signup screen.
  static RegisterCubit createRegisterCubit() => RegisterCubit(registerUseCase);
}
