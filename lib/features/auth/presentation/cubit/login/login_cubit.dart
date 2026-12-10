import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/errors/failures.dart';
import '../../../domain/usecases/login_usecase.dart';
import 'login_states.dart';

class LoginCubit extends Cubit<LoginState> {
  final LoginUseCase loginUseCase;

  LoginCubit(this.loginUseCase) : super(LoginInitial());

  Future<void> login({required String email, required String password}) async {
    emit(LoginLoading());
    try {
      final user = await loginUseCase(email: email, password: password);
      emit(LoginSuccess(user));
    } on Failure catch (f) {
      emit(LoginError(f.message));
    } catch (_) {
      emit(LoginError('Something went wrong. Please try again.'));
    }
  }
}