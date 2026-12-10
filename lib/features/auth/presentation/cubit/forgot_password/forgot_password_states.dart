abstract class ForgotPasswordState {}

class ForgotPasswordInitial extends ForgotPasswordState {}

class ForgotPasswordLoading extends ForgotPasswordState {}

/// Step 1 done: the 6-digit code was e-mailed.
class ForgotPasswordCodeSent extends ForgotPasswordState {
  final String message;

  ForgotPasswordCodeSent(this.message);
}

/// Step 2 done: the code is valid.
class ForgotPasswordCodeVerified extends ForgotPasswordState {}

/// Step 3 done: password changed.
class ForgotPasswordResetSuccess extends ForgotPasswordState {}

class ForgotPasswordError extends ForgotPasswordState {
  final String message;

  ForgotPasswordError(this.message);
}