import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/errors/failures.dart';
import '../../../domain/usecases/register_usecase.dart';
import 'register_states.dart';

class RegisterCubit extends Cubit<RegisterState> {
  final RegisterUseCase registerUseCase;

  RegisterCubit(this.registerUseCase) : super(RegisterInitial());

  Future<void> register({
    required String name,
    required String email,
    required String password,
    required String rePassword,
    required String phone,
  }) async {
    emit(RegisterLoading());
    try {
      final user = await registerUseCase(
        name: name,
        email: email,
        password: password,
        rePassword: rePassword,
        phone: phone,
      );
      emit(RegisterSuccess(user));
    } on Failure catch (f) {
      emit(RegisterError(_friendly(f.message)));
    } catch (_) {
      emit(RegisterError('Something went wrong. Please try again.'));
    }
  }

  /// Turns the server's wording into something clearer for the user.
  String _friendly(String message) {
    final m = message.toLowerCase();
    if (m.contains('already exist') || m.contains('already registered')) {
      return 'This email is already registered. Try signing in instead.';
    }
    return message;
  }
}