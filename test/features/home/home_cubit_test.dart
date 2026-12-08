import "package:bloc_test/bloc_test.dart";
import "package:flutter_test/flutter_test.dart";
import "package:gharsa/core/entities/product_entity.dart";
import "package:gharsa/core/networking/remote/api_result.dart";
import "package:gharsa/core/networking/remote/failure.dart";
import "package:gharsa/features/home/domain/entities/category_entity.dart";
import "package:gharsa/features/home/domain/use_cases/get_categories_use_case.dart";
import "package:gharsa/features/home/domain/use_cases/get_home_products_use_case.dart";
import "package:gharsa/features/home/presentation/cubit/home_cubit.dart";
import "package:gharsa/features/home/presentation/cubit/home_state.dart";
import "package:mocktail/mocktail.dart";

class MockGetCategoriesUseCase extends Mock implements GetCategoriesUseCase {}

class MockGetHomeProductsUseCase extends Mock
    implements GetHomeProductsUseCase {}

void main() {
  late MockGetCategoriesUseCase mockGetCategoriesUseCase;
  late MockGetHomeProductsUseCase mockGetHomeProductsUseCase;

  const categories = [
    CategoryEntity(id: 4, name: "فواكة"),
    CategoryEntity(id: 7, name: "خضار"),
  ];

  const product = ProductEntity(
    id: 100,
    name: "كرز أحمر",
    discount: 10.0,
    description: "وصف",
    categoryName: "فواكة",
    categoryId: 4,
    price: 65.0,
    quantity: 324,
    imageCover: "https://example.com/cherry.jpg",
    isActive: false,
    orderedDate: "2025-06-19",
    harvestDate: "2025-03-06",
    traderName: "Ahmed Assen",
  );

  const paginatedProducts = PaginatedProductsEntity(
    pageSize: 10,
    count: 1,
    pageIndex: 1,
    items: [product],
  );

  setUp(() {
    mockGetCategoriesUseCase = MockGetCategoriesUseCase();
    mockGetHomeProductsUseCase = MockGetHomeProductsUseCase();
  });

  blocTest<HomeCubit, HomeState>(
    "emits [HomeLoading, HomeSuccess] when categories and products succeed",
    build: () {
      when(
        () => mockGetCategoriesUseCase(),
      ).thenAnswer((_) async => const ApiSuccess(categories));
      when(
        () => mockGetHomeProductsUseCase(pageIndex: 1, pageSize: 10),
      ).thenAnswer((_) async => const ApiSuccess(paginatedProducts));
      return HomeCubit(mockGetCategoriesUseCase, mockGetHomeProductsUseCase);
    },
    act: (cubit) => cubit.loadHomeData(),
    expect: () => const [
      HomeLoading(),
      HomeSuccess(categories: categories, products: [product]),
    ],
  );

  blocTest<HomeCubit, HomeState>(
    "emits [HomeLoading, HomeError] when categories fail",
    build: () {
      when(() => mockGetCategoriesUseCase()).thenAnswer(
        (_) async => const ApiFailure(NetworkFailure("No internet connection")),
      );
      when(
        () => mockGetHomeProductsUseCase(pageIndex: 1, pageSize: 10),
      ).thenAnswer((_) async => const ApiSuccess(paginatedProducts));
      return HomeCubit(mockGetCategoriesUseCase, mockGetHomeProductsUseCase);
    },
    act: (cubit) => cubit.loadHomeData(),
    expect: () => const [
      HomeLoading(),
      HomeError("No internet connection"),
    ],
  );

  blocTest<HomeCubit, HomeState>(
    "toggles favorite id in HomeSuccess state",
    build: () =>
        HomeCubit(mockGetCategoriesUseCase, mockGetHomeProductsUseCase),
    seed: () => const HomeSuccess(categories: categories, products: [product]),
    act: (cubit) {
      cubit
        ..toggleFavorite(100)
        ..toggleFavorite(100);
    },
    expect: () => const [
      HomeSuccess(
        categories: categories,
        products: [product],
        favoriteIds: {100},
      ),
      HomeSuccess(
        categories: categories,
        products: [product],
        favoriteIds: {},
      ),
    ],
  );
}
