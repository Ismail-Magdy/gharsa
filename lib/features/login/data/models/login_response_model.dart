import "package:gharsa/features/login/domain/entities/login_result.dart";

class LoginResponseModel {
  const LoginResponseModel({
    required this.message,
    required this.token,
    required this.email,
    required this.displayName,
  });

  factory LoginResponseModel.fromJson(Map<String, dynamic> json) {
    final user = json["user"] as Map<String, dynamic>? ?? const {};
    return LoginResponseModel(
      message: json["message"] as String? ?? "",
      token: json["token"] as String? ?? "",
      email: user["email"] as String? ?? "",
      displayName: user["displayName"] as String? ?? "",
    );
  }

  final String message;
  final String token;
  final String email;
  final String displayName;

  Map<String, dynamic> toJson() {
    return {
      "message": message,
      "token": token,
      "user": {
        "email": email,
        "displayName": displayName,
      },
    };
  }

  LoginResult toEntity() {
    return LoginResult(
      token: token,
      email: email,
      displayName: displayName,
    );
  }
}
