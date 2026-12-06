import "package:gharsa/core/networking/remote/api_result.dart";
import "package:gharsa/features/login/domain/entities/login_params.dart";
import "package:gharsa/features/login/domain/entities/login_result.dart";

abstract class LoginRepository {
  Future<ApiResult<LoginResult>> login(LoginParams params);
}
