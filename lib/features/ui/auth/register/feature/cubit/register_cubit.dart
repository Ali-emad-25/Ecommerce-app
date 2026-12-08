import 'package:ecommerce_app/domain/auth/entities/auth_session.dart';
import 'package:ecommerce_app/domain/auth/repositories/auth_result.dart';
import 'package:ecommerce_app/domain/auth/usecases/register_usecase.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'register_states.dart';

/// Drives the signup screen. It talks to [RegisterUseCase] only.
class RegisterCubit extends Cubit<RegisterState> {
  RegisterCubit(this._registerUseCase) : super(const RegisterState());

  final RegisterUseCase _registerUseCase;

  /// Called by the screen after the form validates. The design has no
  /// confirm-password field, so the request sends `rePassword` equal to the
  /// password (handled in RegisterRequest).
  Future<void> register({
    required String name,
    required String email,
    required String phone,
    required String password,
  }) async {
    if (state.isLoading) return;

    emit(state.copyWith(status: RegisterStatus.loading, clearError: true));

    final AuthResult<AuthSession> result = await _registerUseCase(
      name: name,
      email: email,
      phone: phone,
      password: password,
    );

    if (isClosed) return;

    switch (result) {
      case AuthSuccess<AuthSession> success:
        emit(
          state.copyWith(
            status: RegisterStatus.success,
            session: success.data,
            clearError: true,
          ),
        );
      case AuthFailureResult<AuthSession> failure:
        emit(
          state.copyWith(
            status: RegisterStatus.failure,
            errorMessage: failure.failure.message,
            errorField: failure.failure.field,
          ),
        );
    }
  }

  /// Drops a server error as soon as the user edits the form again.
  void clearErrors() {
    if (state.errorMessage == null && state.errorField == null) return;
    emit(state.copyWith(status: RegisterStatus.initial, clearError: true));
  }

  void reset() => emit(const RegisterState());
}
