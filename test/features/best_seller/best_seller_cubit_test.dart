import "package:bloc_test/bloc_test.dart";
import "package:flutter_test/flutter_test.dart";
import "package:gharsa/features/home/domain/entities/product_entity.dart";
import "package:gharsa/core/networking/remote/api_result.dart";
import "package:gharsa/core/networking/remote/failure.dart";
import "package:gharsa/features/best_seller/domain/use_cases/get_best_seller_products_use_case.dart";
import "package:gharsa/features/best_seller/presentation/cubit/best_seller_cubit.dart";
import "package:gharsa/features/best_seller/presentation/cubit/best_seller_state.dart";
import "package:mocktail/mocktail.dart";

class MockGetBestSellerProductsUseCase extends Mock
    implements GetBestSellerProductsUseCase {}

void main() {
  late MockGetBestSellerProductsUseCase mockUseCase;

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
    mockUseCase = MockGetBestSellerProductsUseCase();
  });

  blocTest<BestSellerCubit, BestSellerState>(
    "emits [BestSellerLoading, BestSellerSuccess] on initial fetch",
    build: () {
      when(() => mockUseCase(pageIndex: 1, pageSize: 10)).thenAnswer(
        (_) async => const ApiSuccess(
          PaginatedProductsEntity(
            pageSize: 10,
            count: 20,
            pageIndex: 1,
            items: [product1],
          ),
        ),
      );
      return BestSellerCubit(mockUseCase);
    },
    act: (cubit) => cubit.getBestSellerProducts(),
    expect: () => const [
      BestSellerLoading(),
      BestSellerSuccess(products: [product1], pageIndex: 1, hasMore: true),
    ],
  );

  blocTest<BestSellerCubit, BestSellerState>(
    "appends next page when loadMoreProducts succeeds",
    build: () {
      when(() => mockUseCase(pageIndex: 2, pageSize: 10)).thenAnswer(
        (_) async => const ApiSuccess(
          PaginatedProductsEntity(
            pageSize: 10,
            count: 20,
            pageIndex: 2,
            items: [product2],
          ),
        ),
      );
      return BestSellerCubit(mockUseCase);
    },
    seed: () => const BestSellerSuccess(
      products: [product1],
      pageIndex: 1,
      hasMore: true,
    ),
    act: (cubit) => cubit.loadMoreProducts(),
    expect: () => const [
      BestSellerSuccess(
        products: [product1],
        pageIndex: 1,
        hasMore: true,
        isLoadingMore: true,
      ),
      BestSellerSuccess(
        products: [product1, product2],
        pageIndex: 2,
        hasMore: false,
        isLoadingMore: false,
      ),
    ],
  );

  blocTest<BestSellerCubit, BestSellerState>(
    "emits [BestSellerLoading, BestSellerError] when fetch fails",
    build: () {
      when(() => mockUseCase(pageIndex: 1, pageSize: 10)).thenAnswer(
        (_) async => const ApiFailure(ServerFailure("Server error")),
      );
      return BestSellerCubit(mockUseCase);
    },
    act: (cubit) => cubit.getBestSellerProducts(),
    expect: () => const [BestSellerLoading(), BestSellerError("Server error")],
  );
}
