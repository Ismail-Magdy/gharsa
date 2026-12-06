import "package:dio/dio.dart";
import "package:gharsa/core/networking/remote/api_constants.dart";
import "package:gharsa/features/login/data/models/login_request_model.dart";
import "package:gharsa/features/login/data/models/login_response_model.dart";

abstract class LoginRemoteDataSource {
  Future<LoginResponseModel> login(LoginRequestModel request);
}

class LoginRemoteDataSourceImpl implements LoginRemoteDataSource {
  const LoginRemoteDataSourceImpl(this._dio);

  final Dio _dio;

  @override
  Future<LoginResponseModel> login(LoginRequestModel request) async {
    final response = await _dio.post<Map<String, dynamic>>(
      ApiConstants.login,
      data: request.toJson(),
    );
    final data = response.data ?? const <String, dynamic>{};
    return LoginResponseModel.fromJson(data);
  }
}
