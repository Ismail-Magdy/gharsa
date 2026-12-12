import "package:flutter_bloc/flutter_bloc.dart";
import "package:gharsa/core/helpers/constants/storage_keys.dart";
import "package:gharsa/core/helpers/shared_reference_helpers/session_helper.dart";
import "package:gharsa/core/helpers/shared_reference_helpers/shared_pref_helper.dart";
import "package:gharsa/core/networking/remote/api_result.dart";
import "package:gharsa/core/networking/remote/failure.dart";
import "package:gharsa/features/login/domain/entities/login_params.dart";
import "package:gharsa/features/login/domain/use_cases/login_use_case.dart";
import "package:gharsa/features/login/presentation/cubit/login_state.dart";

class LoginCubit extends Cubit<LoginState> {
  LoginCubit(this._loginUseCase) : super(const LoginInitial());

  final LoginUseCase _loginUseCase;

  Future<void> login(LoginParams params) async {
    emit(const LoginLoading());
    final result = await _loginUseCase(params);
    if (isClosed) return;

    switch (result) {
      case ApiSuccess(:final data):
        await SessionHelper.saveSession(
          token: data.token,
          displayName: data.displayName,
          email: data.email,
          rememberMe: params.rememberMe,
        );
        if (params.rememberMe) {
          await SharedPrefHelper.setData(StorageKeys.userEmail, data.email);
          await SharedPrefHelper.setData(
            StorageKeys.userName,
            data.displayName,
          );
        } else {
          await SharedPrefHelper.removeData(StorageKeys.userEmail);
          await SharedPrefHelper.removeData(StorageKeys.userName);
        }
        if (isClosed) return;
        emit(LoginSuccess(data));
      case ApiFailure(:final failure):
        emit(LoginError(_mapFailureToMessage(failure)));
    }
  }

  String _mapFailureToMessage(Failure failure) {
    return switch (failure) {
      NetworkFailure() =>
        "لا يوجد إتصال بالإنترنت، يرجى التحقق والمحاولة مرة أخرى",
      TimeoutFailure() => "إنتهت مهلة الاتصال بالخادم، يرجى المحاولة مرة أخرى",
      UnauthorizedFailure() => "البريد الإلكتروني أو كلمة المرور غير صحيحة",
      ServerFailure(:final message) =>
        message.isNotEmpty ? message : "حدث خطأ أثناء تسجيل الدخول",
      UnknownFailure() => "حدث خطأ غير متوقع، يرجى المحاولة لاحقاً",
    };
  }
}
