import 'package:ecommerce_app/domain/auth/entities/auth_session.dart';
import 'package:ecommerce_app/domain/auth/repositories/auth_result.dart';
import 'package:ecommerce_app/domain/auth/usecases/login_usecase.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'login_states.dart';

/// Drives the login screen. It talks to [LoginUseCase] only: no repository, no
/// API client, no Dio.
class LoginCubit extends Cubit<LoginState> {
  LoginCubit(this._loginUseCase) : super(const LoginState());

  final LoginUseCase _loginUseCase;

  /// Called by the screen after the form validates.
  Future<void> login({
    required String email,
    required String password,
  }) async {
    if (state.isLoading) return;

    emit(state.copyWith(status: LoginStatus.loading, clearError: true));

    final AuthResult<AuthSession> result = await _loginUseCase(
      email: email,
      password: password,
    );

    if (isClosed) return;

    switch (result) {
      case AuthSuccess<AuthSession> success:
        emit(
          state.copyWith(
            status: LoginStatus.success,
            session: success.data,
            clearError: true,
          ),
        );
      case AuthFailureResult<AuthSession> failure:
        emit(
          state.copyWith(
            status: LoginStatus.failure,
            errorMessage: failure.failure.message,
          ),
        );
    }
  }

  /// Puts the form back to its first state, e.g. after leaving the screen.
  void reset() => emit(const LoginState());
}
