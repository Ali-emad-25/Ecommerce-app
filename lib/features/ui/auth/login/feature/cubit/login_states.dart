import 'package:ecommerce_app/domain/auth/entities/auth_session.dart';

/// The four states the login screen cares about.
enum LoginStatus { initial, loading, success, failure }

class LoginState {
  const LoginState({
    this.status = LoginStatus.initial,
    this.errorMessage,
    this.session,
  });

  final LoginStatus status;

  /// Set only when [status] is [LoginStatus.failure].
  final String? errorMessage;

  /// Set only when [status] is [LoginStatus.success].
  final AuthSession? session;

  bool get isLoading => status == LoginStatus.loading;
  bool get isSuccess => status == LoginStatus.success;
  bool get hasError => status == LoginStatus.failure && errorMessage != null;

  LoginState copyWith({
    LoginStatus? status,
    String? errorMessage,
    AuthSession? session,
    bool clearError = false,
  }) {
    return LoginState(
      status: status ?? this.status,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      session: session ?? this.session,
    );
  }

  @override
  String toString() => 'LoginState(status: $status, errorMessage: $errorMessage)';
}
