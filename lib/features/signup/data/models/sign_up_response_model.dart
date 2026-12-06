import "package:gharsa/features/signup/domain/entities/sign_up_result.dart";

class SignUpResponseModel {
  const SignUpResponseModel({
    required this.message,
    required this.email,
    required this.displayName,
  });

  factory SignUpResponseModel.fromJson(Map<String, dynamic> json) {
    final user = json["user"] as Map<String, dynamic>? ?? const {};
    return SignUpResponseModel(
      message: json["message"] as String? ?? "",
      email: user["email"] as String? ?? "",
      displayName: user["displayName"] as String? ?? "",
    );
  }

  final String message;
  final String email;
  final String displayName;

  Map<String, dynamic> toJson() {
    return {
      "message": message,
      "user": {
        "email": email,
        "displayName": displayName,
      },
    };
  }

  SignUpResult toEntity() {
    return SignUpResult(
      message: message,
      email: email,
      displayName: displayName,
    );
  }
}
