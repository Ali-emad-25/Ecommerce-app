import 'package:ecommerce_app/domain/auth/entities/auth_session.dart';

/// The four states the signup screen cares about.
enum RegisterStatus { initial, loading, success, failure }

class RegisterState {
  const RegisterState({
    this.status = RegisterStatus.initial,
    this.errorMessage,
    this.errorField,
    this.session,
  });

  final RegisterStatus status;

  /// Set only when [status] is [RegisterStatus.failure].
  final String? errorMessage;

  /// Which field the server blamed ('name', 'email', 'password', 'phone'),
  /// or null when the error belongs to the request as a whole.
  final String? errorField;

  /// Set only when [status] is [RegisterStatus.success].
  final AuthSession? session;

  bool get isLoading => status == RegisterStatus.loading;
  bool get isSuccess => status == RegisterStatus.success;
  bool get hasError => status == RegisterStatus.failure && errorMessage != null;

  RegisterState copyWith({
    RegisterStatus? status,
    String? errorMessage,
    String? errorField,
    AuthSession? session,
    bool clearError = false,
  }) {
    return RegisterState(
      status: status ?? this.status,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      errorField: clearError ? null : (errorField ?? this.errorField),
      session: session ?? this.session,
    );
  }

  @override
  String toString() =>
      'RegisterState(status: $status, errorField: $errorField, '
      'errorMessage: $errorMessage)';
}
