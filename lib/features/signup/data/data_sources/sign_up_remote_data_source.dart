import "package:dio/dio.dart";
import "package:gharsa/core/networking/remote/api_constants.dart";
import "package:gharsa/features/signup/data/models/sign_up_request_model.dart";
import "package:gharsa/features/signup/data/models/sign_up_response_model.dart";

abstract class SignUpRemoteDataSource {
  Future<SignUpResponseModel> signUp(SignUpRequestModel request);
}

class SignUpRemoteDataSourceImpl implements SignUpRemoteDataSource {
  const SignUpRemoteDataSourceImpl(this._dio);

  final Dio _dio;

  @override
  Future<SignUpResponseModel> signUp(SignUpRequestModel request) async {
    final response = await _dio.post<Map<String, dynamic>>(
      ApiConstants.register,
      data: FormData.fromMap(request.toJson()),
    );
    final data = response.data ?? const <String, dynamic>{};
    return SignUpResponseModel.fromJson(data);
  }
}
