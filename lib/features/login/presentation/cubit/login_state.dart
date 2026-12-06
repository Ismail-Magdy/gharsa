import "package:gharsa/features/login/domain/entities/login_result.dart";

sealed class LoginState {
  const LoginState();
}

class LoginInitial extends LoginState {
  const LoginInitial();
}

class LoginLoading extends LoginState {
  const LoginLoading();
}

class LoginSuccess extends LoginState {
  const LoginSuccess(this.result);
  final LoginResult result;
}

class LoginError extends LoginState {
  const LoginError(this.message);
  final String message;
}
