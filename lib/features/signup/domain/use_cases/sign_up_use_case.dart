import "package:gharsa/core/helpers/abstracts/use_case.dart";
import "package:gharsa/core/networking/remote/api_result.dart";
import "package:gharsa/features/signup/domain/entities/sign_up_params.dart";
import "package:gharsa/features/signup/domain/entities/sign_up_result.dart";
import "package:gharsa/features/signup/domain/repositories/sign_up_repository.dart";

class SignUpUseCase implements UseCase<SignUpResult, SignUpParams> {
  const SignUpUseCase(this._repository);

  final SignUpRepository _repository;

  @override
  Future<ApiResult<SignUpResult>> call(SignUpParams params) {
    return _repository.signUp(params);
  }
}
