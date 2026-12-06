import "package:gharsa/core/helpers/abstracts/use_case.dart";
import "package:gharsa/core/networking/remote/api_result.dart";
import "package:gharsa/features/login/domain/entities/login_params.dart";
import "package:gharsa/features/login/domain/entities/login_result.dart";
import "package:gharsa/features/login/domain/repositories/login_repository.dart";

class LoginUseCase implements UseCase<LoginResult, LoginParams> {
  const LoginUseCase(this._repository);

  final LoginRepository _repository;

  @override
  Future<ApiResult<LoginResult>> call(LoginParams params) {
    return _repository.login(params);
  }
}
