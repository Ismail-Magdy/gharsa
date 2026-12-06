import "package:gharsa/features/signup/domain/entities/sign_up_result.dart";

sealed class SignUpState {
  const SignUpState();
}

class SignUpInitial extends SignUpState {
  const SignUpInitial();
}

class SignUpLoading extends SignUpState {
  const SignUpLoading();
}

class SignUpSuccess extends SignUpState {
  const SignUpSuccess(this.result);
  final SignUpResult result;
}

class SignUpError extends SignUpState {
  const SignUpError(this.message);
  final String message;
}
