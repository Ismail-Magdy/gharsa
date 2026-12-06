import "package:gharsa/core/networking/remote/api_result.dart";
import "package:gharsa/features/signup/domain/entities/sign_up_params.dart";
import "package:gharsa/features/signup/domain/entities/sign_up_result.dart";

abstract class SignUpRepository {
  Future<ApiResult<SignUpResult>> signUp(SignUpParams params);
}
