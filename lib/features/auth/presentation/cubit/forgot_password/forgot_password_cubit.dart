import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/errors/failures.dart';
import '../../../domain/usecases/forgot_password_usecase.dart';
import '../../../domain/usecases/reset_password_usecase.dart';
import '../../../domain/usecases/verify_reset_code_usecase.dart';
import 'forgot_password_states.dart';

/// One cubit for the whole reset flow. Each screen creates its own instance
/// and only calls the method it needs.
class ForgotPasswordCubit extends Cubit<ForgotPasswordState> {
  final ForgotPasswordUseCase forgotPasswordUseCase;
  final VerifyResetCodeUseCase verifyResetCodeUseCase;
  final ResetPasswordUseCase resetPasswordUseCase;

  ForgotPasswordCubit({
    required this.forgotPasswordUseCase,
    required this.verifyResetCodeUseCase,
    required this.resetPasswordUseCase,
  }) : super(ForgotPasswordInitial());

  Future<void> sendCode(String email) async {
    emit(ForgotPasswordLoading());
    try {
      final message = await forgotPasswordUseCase(email: email);
      emit(ForgotPasswordCodeSent(message));
    } on Failure catch (f) {
      emit(ForgotPasswordError(f.message));
    } catch (_) {
      emit(ForgotPasswordError('Something went wrong. Please try again.'));
    }
  }

  Future<void> verifyCode(String code) async {
    emit(ForgotPasswordLoading());
    try {
      await verifyResetCodeUseCase(resetCode: code);
      emit(ForgotPasswordCodeVerified());
    } on Failure catch (f) {
      emit(ForgotPasswordError(f.message));
    } catch (_) {
      emit(ForgotPasswordError('Something went wrong. Please try again.'));
    }
  }

  Future<void> resetPassword({
    required String email,
    required String newPassword,
  }) async {
    emit(ForgotPasswordLoading());
    try {
      await resetPasswordUseCase(email: email, newPassword: newPassword);
      emit(ForgotPasswordResetSuccess());
    } on Failure catch (f) {
      emit(ForgotPasswordError(f.message));
    } catch (_) {
      emit(ForgotPasswordError('Something went wrong. Please try again.'));
    }
  }
}