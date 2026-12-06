import "package:gharsa/core/networking/remote/api_error_handler.dart";
import "package:gharsa/core/networking/remote/api_result.dart";
import "package:gharsa/features/signup/data/data_sources/sign_up_remote_data_source.dart";
import "package:gharsa/features/signup/data/models/sign_up_request_model.dart";
import "package:gharsa/features/signup/domain/entities/sign_up_params.dart";
import "package:gharsa/features/signup/domain/entities/sign_up_result.dart";
import "package:gharsa/features/signup/domain/repositories/sign_up_repository.dart";

class SignUpRepositoryImpl implements SignUpRepository {
  const SignUpRepositoryImpl(this._remoteDataSource);

  final SignUpRemoteDataSource _remoteDataSource;

  @override
  Future<ApiResult<SignUpResult>> signUp(SignUpParams params) async {
    try {
      final request = SignUpRequestModel.fromParams(params);
      final response = await _remoteDataSource.signUp(request);
      return ApiSuccess(response.toEntity());
    } on Object catch (error) {
      return ApiFailure(ApiErrorHandler.handle(error));
    }
  }
}
