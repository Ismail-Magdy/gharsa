class SignUpParams {
  const SignUpParams({
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.mobile,
    required this.city,
    required this.governorate,
    required this.password,
    required this.confirmPassword,
  });

  final String firstName;
  final String lastName;
  final String email;
  final String mobile;
  final String city;
  final String governorate;
  final String password;
  final String confirmPassword;
}
