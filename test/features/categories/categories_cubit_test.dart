import "package:bloc_test/bloc_test.dart";
import "package:flutter_test/flutter_test.dart";
import "package:gharsa/core/networking/remote/api_result.dart";
import "package:gharsa/core/networking/remote/failure.dart";
import "package:gharsa/features/categories/domain/entities/category_item_entity.dart";
import "package:gharsa/features/categories/domain/use_cases/get_all_categories_use_case.dart";
import "package:gharsa/features/categories/presentation/cubit/categories_cubit.dart";
import "package:gharsa/features/categories/presentation/cubit/categories_state.dart";
import "package:mocktail/mocktail.dart";

class MockGetAllCategoriesUseCase extends Mock
    implements GetAllCategoriesUseCase {}

void main() {
  late MockGetAllCategoriesUseCase mockUseCase;

  const categories = [
    CategoryItemEntity(id: 4, name: "فواكة"),
    CategoryItemEntity(id: 7, name: "خضار"),
    CategoryItemEntity(id: 8, name: "بذور"),
    CategoryItemEntity(id: 9, name: "بقوليات"),
  ];

  setUp(() {
    mockUseCase = MockGetAllCategoriesUseCase();
  });

  blocTest<CategoriesCubit, CategoriesState>(
    "emits [CategoriesLoading, CategoriesSuccess] when getCategories succeeds",
    build: () {
      when(
        () => mockUseCase(),
      ).thenAnswer((_) async => const ApiSuccess(categories));
      return CategoriesCubit(mockUseCase);
    },
    act: (cubit) => cubit.getCategories(),
    expect: () => const [CategoriesLoading(), CategoriesSuccess(categories)],
  );

  blocTest<CategoriesCubit, CategoriesState>(
    "emits [CategoriesLoading, CategoriesError] when getCategories fails",
    build: () {
      when(
        () => mockUseCase(),
      ).thenAnswer((_) async => const ApiFailure(ServerFailure("Server error")));
      return CategoriesCubit(mockUseCase);
    },
    act: (cubit) => cubit.getCategories(),
    expect: () => const [
      CategoriesLoading(),
      CategoriesError("Server error"),
    ],
  );
}
