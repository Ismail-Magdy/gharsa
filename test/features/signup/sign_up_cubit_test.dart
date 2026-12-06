import "package:bloc_test/bloc_test.dart";
import "package:flutter_test/flutter_test.dart";
import "package:gharsa/core/networking/remote/api_result.dart";
import "package:gharsa/core/networking/remote/failure.dart";
import "package:gharsa/features/signup/domain/entities/sign_up_params.dart";
import "package:gharsa/features/signup/domain/entities/sign_up_result.dart";
import "package:gharsa/features/signup/domain/use_cases/sign_up_use_case.dart";
import "package:gharsa/features/signup/presentation/cubit/sign_up_cubit.dart";
import "package:gharsa/features/signup/presentation/cubit/sign_up_state.dart";
import "package:mocktail/mocktail.dart";

class MockSignUpUseCase extends Mock implements SignUpUseCase {}

void main() {
  late MockSignUpUseCase mockSignUpUseCase;

  const params = SignUpParams(
    firstName: "أحمد",
    lastName: "محمد",
    email: "ahmed@example.com",
    mobile: "01012345678",
    city: "القاهرة",
    governorate: "القاهرة",
    password: "Password@123",
    confirmPassword: "Password@123",
  );

  const result = SignUpResult(
    message: "success",
    email: "ahmed@example.com",
    displayName: "أحمد محمد",
  );

  setUpAll(() {
    registerFallbackValue(params);
  });

  setUp(() {
    mockSignUpUseCase = MockSignUpUseCase();
  });

  blocTest<SignUpCubit, SignUpState>(
    "emits [SignUpLoading, SignUpSuccess] when signUp succeeds",
    build: () {
      when(() => mockSignUpUseCase(any())).thenAnswer(
        (_) async => const ApiSuccess(result),
      );
      return SignUpCubit(mockSignUpUseCase);
    },
    act: (cubit) => cubit.signUp(params),
    expect: () => [
      isA<SignUpLoading>(),
      isA<SignUpSuccess>().having((s) => s.result.email, "email", result.email),
    ],
  );

  blocTest<SignUpCubit, SignUpState>(
    "emits [SignUpLoading, SignUpError] with server message when email already exists",
    build: () {
      when(() => mockSignUpUseCase(any())).thenAnswer(
        (_) async => const ApiFailure(
          ServerFailure("Email is already in use", statusCode: 400),
        ),
      );
      return SignUpCubit(mockSignUpUseCase);
    },
    act: (cubit) => cubit.signUp(params),
    expect: () => [
      isA<SignUpLoading>(),
      isA<SignUpError>().having(
        (s) => s.message,
        "message",
        "Email is already in use",
      ),
    ],
  );
}
