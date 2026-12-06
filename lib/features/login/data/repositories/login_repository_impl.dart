import "package:gharsa/core/networking/remote/api_error_handler.dart";
import "package:gharsa/core/networking/remote/api_result.dart";
import "package:gharsa/features/login/data/data_sources/login_remote_data_source.dart";
import "package:gharsa/features/login/data/models/login_request_model.dart";
import "package:gharsa/features/login/domain/entities/login_params.dart";
import "package:gharsa/features/login/domain/entities/login_result.dart";
import "package:gharsa/features/login/domain/repositories/login_repository.dart";

class LoginRepositoryImpl implements LoginRepository {
  const LoginRepositoryImpl(this._remoteDataSource);

  final LoginRemoteDataSource _remoteDataSource;

  @override
  Future<ApiResult<LoginResult>> login(LoginParams params) async {
    try {
      final request = LoginRequestModel.fromParams(params);
      final response = await _remoteDataSource.login(request);
      return ApiSuccess(response.toEntity());
    } on Object catch (error) {
      return ApiFailure(ApiErrorHandler.handle(error));
    }
  }
}
