import "package:bloc_test/bloc_test.dart";
import "package:flutter_test/flutter_test.dart";
import "package:gharsa/core/networking/remote/api_result.dart";
import "package:gharsa/core/networking/remote/failure.dart";
import "package:gharsa/features/categories/domain/use_cases/get_category_products_use_case.dart";
import "package:gharsa/features/categories/presentation/cubit/category_products_cubit.dart";
import "package:gharsa/features/categories/presentation/cubit/category_products_state.dart";
import "package:gharsa/features/home/domain/entities/product_entity.dart";
import "package:mocktail/mocktail.dart";

class MockGetCategoryProductsUseCase extends Mock
    implements GetCategoryProductsUseCase {}

void main() {
  late MockGetCategoryProductsUseCase mockUseCase;

  const product1 = ProductEntity(
    id: 1,
    name: "كرز أحمر",
    discount: 0,
    description: "",
    categoryName: "فواكة",
    categoryId: 4,
    price: 65.0,
    quantity: 10,
    imageCover: "",
    isActive: true,
    orderedDate: "",
    harvestDate: "",
    traderName: "",
  );

  const product2 = ProductEntity(
    id: 2,
    name: "موز أحمر",
    discount: 0,
    description: "",
    categoryName: "فواكة",
    categoryId: 4,
    price: 236.0,
    quantity: 10,
    imageCover: "",
    isActive: true,
    orderedDate: "",
    harvestDate: "",
    traderName: "",
  );

  setUp(() {
    mockUseCase = MockGetCategoryProductsUseCase();
  });

  blocTest<CategoryProductsCubit, CategoryProductsState>(
    "emits [CategoryProductsLoading, CategoryProductsSuccess] on initial fetch",
    build: () {
      when(
        () => mockUseCase(categoryId: 4, pageIndex: 1, pageSize: 10),
      ).thenAnswer(
        (_) async => const ApiSuccess(
          PaginatedProductsEntity(
            pageSize: 10,
            count: 20,
            pageIndex: 1,
            items: [product1],
          ),
        ),
      );
      return CategoryProductsCubit(mockUseCase);
    },
    act: (cubit) => cubit.getCategoryProducts(4),
    expect: () => const [
      CategoryProductsLoading(),
      CategoryProductsSuccess(
        products: [product1],
        pageIndex: 1,
        hasMore: true,
      ),
    ],
  );

  blocTest<CategoryProductsCubit, CategoryProductsState>(
    "appends next page when loadMoreProducts succeeds",
    build: () {
      when(
        () => mockUseCase(categoryId: 4, pageIndex: 2, pageSize: 10),
      ).thenAnswer(
        (_) async => const ApiSuccess(
          PaginatedProductsEntity(
            pageSize: 10,
            count: 20,
            pageIndex: 2,
            items: [product2],
          ),
        ),
      );
      return CategoryProductsCubit(mockUseCase);
    },
    seed: () => const CategoryProductsSuccess(
      products: [product1],
      pageIndex: 1,
      hasMore: true,
    ),
    act: (cubit) => cubit.loadMoreProducts(4),
    expect: () => const [
      CategoryProductsSuccess(
        products: [product1],
        pageIndex: 1,
        hasMore: true,
        isLoadingMore: true,
      ),
      CategoryProductsSuccess(
        products: [product1, product2],
        pageIndex: 2,
        hasMore: false,
        isLoadingMore: false,
      ),
    ],
  );

  blocTest<CategoryProductsCubit, CategoryProductsState>(
    "emits [CategoryProductsLoading, CategoryProductsError] when fetch fails",
    build: () {
      when(
        () => mockUseCase(categoryId: 4, pageIndex: 1, pageSize: 10),
      ).thenAnswer(
        (_) async => const ApiFailure(ServerFailure("Server error")),
      );
      return CategoryProductsCubit(mockUseCase);
    },
    act: (cubit) => cubit.getCategoryProducts(4),
    expect: () => const [
      CategoryProductsLoading(),
      CategoryProductsError("Server error"),
    ],
  );
}
