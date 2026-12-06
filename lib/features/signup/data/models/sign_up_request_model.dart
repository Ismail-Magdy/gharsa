import "package:gharsa/features/signup/domain/entities/sign_up_params.dart";

class SignUpRequestModel {
  const SignUpRequestModel({
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.mobile,
    required this.city,
    required this.governorate,
    required this.password,
    required this.confirmPassword,
  });

  factory SignUpRequestModel.fromParams(SignUpParams params) {
    return SignUpRequestModel(
      firstName: params.firstName,
      lastName: params.lastName,
      email: params.email,
      mobile: params.mobile,
      city: params.city,
      governorate: params.governorate,
      password: params.password,
      confirmPassword: params.confirmPassword,
    );
  }

  final String firstName;
  final String lastName;
  final String email;
  final String mobile;
  final String city;
  final String governorate;
  final String password;
  final String confirmPassword;

  Map<String, dynamic> toJson() {
    return {
      "FirstName": firstName,
      "LastName": lastName,
      "Email": email,
      "Mobile": mobile,
      "City": city,
      "Governorate": governorate,
      "Password": password,
      "ConfirmPassword": confirmPassword,
    };
  }
}
