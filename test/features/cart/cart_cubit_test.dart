import "package:bloc_test/bloc_test.dart";
import "package:flutter_test/flutter_test.dart";
import "package:gharsa/core/networking/remote/api_result.dart";
import "package:gharsa/core/networking/remote/failure.dart";
import "package:gharsa/features/cart/domain/entities/cart_item_entity.dart";
import "package:gharsa/features/cart/domain/use_cases/get_cart_items_use_case.dart";
import "package:gharsa/features/cart/domain/use_cases/save_cart_items_use_case.dart";
import "package:gharsa/features/cart/presentation/cubit/cart_cubit.dart";
import "package:gharsa/features/cart/presentation/cubit/cart_state.dart";
import "package:gharsa/features/home/domain/entities/product_entity.dart";
import "package:mocktail/mocktail.dart";

class MockGetCartItemsUseCase extends Mock implements GetCartItemsUseCase {}

class MockSaveCartItemsUseCase extends Mock implements SaveCartItemsUseCase {}

void main() {
  late MockGetCartItemsUseCase mockGetCartItemsUseCase;
  late MockSaveCartItemsUseCase mockSaveCartItemsUseCase;

  const product1 = ProductEntity(
    id: 1,
    name: "سلة خضروات متنوعة",
    discount: 0,
    description: "",
    categoryName: "خضار",
    categoryId: 7,
    price: 36.0,
    quantity: 10,
    imageCover: "",
    isActive: true,
    orderedDate: "",
    harvestDate: "",
    traderName: "",
  );

  setUp(() {
    mockGetCartItemsUseCase = MockGetCartItemsUseCase();
    mockSaveCartItemsUseCase = MockSaveCartItemsUseCase();
    when(
      () => mockSaveCartItemsUseCase(any()),
    ).thenAnswer((_) async => const ApiSuccess(null));
  });

  blocTest<CartCubit, CartState>(
    "emits [CartLoading, CartLoaded] when loadCart succeeds",
    build: () {
      when(() => mockGetCartItemsUseCase()).thenAnswer(
        (_) async => const ApiSuccess([CartItemEntity(product: product1)]),
      );
      return CartCubit(mockGetCartItemsUseCase, mockSaveCartItemsUseCase);
    },
    act: (cubit) => cubit.loadCart(),
    expect: () => [
      const CartLoading(),
      CartLoaded(items: const [CartItemEntity(product: product1)]),
    ],
  );

  blocTest<CartCubit, CartState>(
    "emits [CartLoading, CartError] when loadCart fails",
    build: () {
      when(
        () => mockGetCartItemsUseCase(),
      ).thenAnswer((_) async => const ApiFailure(UnknownFailure("Disk error")));
      return CartCubit(mockGetCartItemsUseCase, mockSaveCartItemsUseCase);
    },
    act: (cubit) => cubit.loadCart(),
    expect: () => const [CartLoading(), CartError("Disk error")],
  );

  blocTest<CartCubit, CartState>(
    "increments and decrements quantity with minimum 1",
    build: () => CartCubit(mockGetCartItemsUseCase, mockSaveCartItemsUseCase),
    seed: () => CartLoaded(items: const [CartItemEntity(product: product1)]),
    act: (cubit) async {
      await cubit.incrementQuantity(1);
      await cubit.decrementQuantity(1);
      await cubit.decrementQuantity(1);
    },
    expect: () => [
      CartLoaded(
        items: const [CartItemEntity(product: product1, quantity: 2)],
      ),
      CartLoaded(
        items: const [CartItemEntity(product: product1, quantity: 1)],
      ),
    ],
  );

  blocTest<CartCubit, CartState>(
    "clears all items on clearCart",
    build: () => CartCubit(mockGetCartItemsUseCase, mockSaveCartItemsUseCase),
    seed: () => CartLoaded(items: const [CartItemEntity(product: product1)]),
    act: (cubit) => cubit.clearCart(),
    expect: () => [CartLoaded(items: const [])],
    verify: (_) {
      verify(() => mockSaveCartItemsUseCase(const [])).called(1);
    },
  );
}
