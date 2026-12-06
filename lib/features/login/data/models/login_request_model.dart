import "package:gharsa/features/login/domain/entities/login_params.dart";

class LoginRequestModel {
  const LoginRequestModel({
    required this.email,
    required this.password,
  });

  factory LoginRequestModel.fromParams(LoginParams params) {
    return LoginRequestModel(
      email: params.email,
      password: params.password,
    );
  }

  final String email;
  final String password;

  Map<String, dynamic> toJson() {
    return {
      "email": email,
      "password": password,
    };
  }
}
