import "package:dio/dio.dart";
import "package:flutter_test/flutter_test.dart";
import "package:gharsa/core/networking/remote/api_result.dart";
import "package:gharsa/core/networking/remote/failure.dart";
import "package:gharsa/features/login/data/data_sources/login_remote_data_source.dart";
import "package:gharsa/features/login/data/models/login_request_model.dart";
import "package:gharsa/features/login/data/models/login_response_model.dart";
import "package:gharsa/features/login/data/repositories/login_repository_impl.dart";
import "package:gharsa/features/login/domain/entities/login_params.dart";
import "package:gharsa/features/login/domain/entities/login_result.dart";
import "package:mocktail/mocktail.dart";

class MockLoginRemoteDataSource extends Mock implements LoginRemoteDataSource {}

void main() {
  late MockLoginRemoteDataSource mockDataSource;
  late LoginRepositoryImpl repository;

  const params = LoginParams(
    email: "ahmed@example.com",
    password: "Password@123",
  );

  setUpAll(() {
    registerFallbackValue(
      const LoginRequestModel(email: "", password: ""),
    );
  });

  setUp(() {
    mockDataSource = MockLoginRemoteDataSource();
    repository = LoginRepositoryImpl(mockDataSource);
  });

  test("returns ApiSuccess with LoginResult when login succeeds", () async {
    when(() => mockDataSource.login(any())).thenAnswer(
      (_) async => const LoginResponseModel(
        message: "success",
        token: "jwt-token",
        email: "ahmed@example.com",
        displayName: "أحمد",
      ),
    );

    final result = await repository.login(params);

    expect(result, isA<ApiSuccess<LoginResult>>());
    final data = (result as ApiSuccess<LoginResult>).data;
    expect(data.token, "jwt-token");
    expect(data.email, "ahmed@example.com");
  });

  test("returns ApiFailure with ServerFailure when server responds 500", () async {
    when(() => mockDataSource.login(any())).thenThrow(
      DioException(
        requestOptions: RequestOptions(path: "Account/login"),
        type: DioExceptionType.badResponse,
        response: Response(
          requestOptions: RequestOptions(path: "Account/login"),
          statusCode: 500,
          data: {"message": "Internal Server Error"},
        ),
      ),
    );

    final result = await repository.login(params);

    expect(result, isA<ApiFailure<LoginResult>>());
    final failure = (result as ApiFailure<LoginResult>).failure;
    expect(failure, isA<ServerFailure>());
    expect(failure.statusCode, 500);
  });
}
