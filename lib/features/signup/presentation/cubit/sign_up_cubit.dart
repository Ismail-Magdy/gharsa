import "package:flutter_bloc/flutter_bloc.dart";
import "package:gharsa/core/networking/remote/api_result.dart";
import "package:gharsa/core/networking/remote/failure.dart";
import "package:gharsa/features/signup/domain/entities/sign_up_params.dart";
import "package:gharsa/features/signup/domain/use_cases/sign_up_use_case.dart";
import "package:gharsa/features/signup/presentation/cubit/sign_up_state.dart";

class SignUpCubit extends Cubit<SignUpState> {
  SignUpCubit(this._signUpUseCase) : super(const SignUpInitial());

  final SignUpUseCase _signUpUseCase;

  Future<void> signUp(SignUpParams params) async {
    emit(const SignUpLoading());
    final result = await _signUpUseCase(params);
    if (isClosed) return;

    switch (result) {
      case ApiSuccess(:final data):
        emit(SignUpSuccess(data));
      case ApiFailure(:final failure):
        emit(SignUpError(_mapFailureToMessage(failure)));
    }
  }

  String _mapFailureToMessage(Failure failure) {
    return switch (failure) {
      NetworkFailure() =>
        "لا يوجد إتصال بالإنترنت، يرجى التحقق والمحاولة مرة أخرى",
      TimeoutFailure() => "إنتهت مهلة الاتصال بالخادم، يرجى المحاولة مرة أخرى",
      ServerFailure(:final message) =>
        message.isNotEmpty ? message : "حدث خطأ أثناء إنشاء الحساب",
      UnauthorizedFailure() => "بيانات غير مصرح بها",
      UnknownFailure() => "حدث خطأ غير متوقع، يرجى المحاولة لاحقاً",
    };
  }
}
