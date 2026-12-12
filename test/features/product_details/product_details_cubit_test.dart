import "package:bloc_test/bloc_test.dart";
import "package:flutter_test/flutter_test.dart";
import "package:gharsa/core/networking/remote/api_result.dart";
import "package:gharsa/core/networking/remote/failure.dart";
import "package:gharsa/features/home/domain/entities/product_entity.dart";
import "package:gharsa/features/product_details/domain/use_cases/get_product_details_use_case.dart";
import "package:gharsa/features/product_details/presentation/cubit/product_details_cubit.dart";
import "package:gharsa/features/product_details/presentation/cubit/product_details_state.dart";
import "package:mocktail/mocktail.dart";

class MockGetProductDetailsUseCase extends Mock
    implements GetProductDetailsUseCase {}

void main() {
  late MockGetProductDetailsUseCase mockUseCase;

  const product = ProductEntity(
    id: 100,
    name: "كرز أحمر",
    discount: 10.0,
    description: "وصف المنتج",
    categoryName: "فواكة",
    categoryId: 4,
    price: 65.0,
    quantity: 76,
    imageCover: "https://example.com/cherry.jpg",
    isActive: true,
    orderedDate: "2025-06-19",
    harvestDate: "2025-03-06",
    traderName: "Ahmed Assen",
  );

  setUp(() {
    mockUseCase = MockGetProductDetailsUseCase();
  });

  blocTest<ProductDetailsCubit, ProductDetailsState>(
    "emits [ProductDetailsLoading, ProductDetailsSuccess] when fetch succeeds",
    build: () {
      when(
        () => mockUseCase(100),
      ).thenAnswer((_) async => const ApiSuccess(product));
      return ProductDetailsCubit(mockUseCase);
    },
    act: (cubit) => cubit.getProductDetails(100),
    expect: () => const [
      ProductDetailsLoading(),
      ProductDetailsSuccess(product: product),
    ],
  );

  blocTest<ProductDetailsCubit, ProductDetailsState>(
    "emits [ProductDetailsLoading, ProductDetailsError] when fetch fails",
    build: () {
      when(() => mockUseCase(100)).thenAnswer(
        (_) async => const ApiFailure(ServerFailure("Product not found")),
      );
      return ProductDetailsCubit(mockUseCase);
    },
    act: (cubit) => cubit.getProductDetails(100),
    expect: () => const [
      ProductDetailsLoading(),
      ProductDetailsError("Product not found"),
    ],
  );
}
