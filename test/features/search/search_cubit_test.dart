import "package:bloc_test/bloc_test.dart";
import "package:flutter_test/flutter_test.dart";
import "package:gharsa/core/networking/remote/api_result.dart";
import "package:gharsa/core/networking/remote/failure.dart";
import "package:gharsa/features/home/domain/entities/product_entity.dart";
import "package:gharsa/features/search/domain/use_cases/search_products_use_case.dart";
import "package:gharsa/features/search/presentation/cubit/search_cubit.dart";
import "package:gharsa/features/search/presentation/cubit/search_state.dart";
import "package:mocktail/mocktail.dart";

class MockSearchProductsUseCase extends Mock implements SearchProductsUseCase {}

void main() {
  late MockSearchProductsUseCase mockUseCase;

  const product = ProductEntity(
    id: 10,
    name: "كرز أحمر",
    discount: 5.0,
    description: "وصف",
    categoryName: "فواكة",
    categoryId: 4,
    price: 65.0,
    quantity: 10,
    imageCover: "",
    isActive: true,
    orderedDate: "",
    harvestDate: "",
    traderName: "أحمد",
  );

  setUp(() {
    mockUseCase = MockSearchProductsUseCase();
  });

  blocTest<SearchCubit, SearchState>(
    "debounces rapid onQueryChanged calls and searches only for the final query",
    build: () {
      when(
        () => mockUseCase(query: "كرز", pageIndex: 1, pageSize: 15),
      ).thenAnswer(
        (_) async => const ApiSuccess(
          PaginatedProductsEntity(
            pageSize: 15,
            count: 1,
            pageIndex: 1,
            items: [product],
          ),
        ),
      );
      return SearchCubit(mockUseCase);
    },
    act: (cubit) {
      cubit
        ..onQueryChanged("ك")
        ..onQueryChanged("كر")
        ..onQueryChanged("كرز");
    },
    wait: const Duration(milliseconds: 650),
    expect: () => const [
      SearchLoading(),
      SearchSuccess(products: [product]),
    ],
    verify: (_) {
      verify(
        () => mockUseCase(query: "كرز", pageIndex: 1, pageSize: 15),
      ).called(1);
      verifyNever(() => mockUseCase(query: "ك", pageIndex: 1, pageSize: 15));
      verifyNever(() => mockUseCase(query: "كر", pageIndex: 1, pageSize: 15));
    },
  );

  blocTest<SearchCubit, SearchState>(
    "emits SearchInitial when query is cleared",
    build: () => SearchCubit(mockUseCase),
    seed: () => const SearchSuccess(products: [product]),
    act: (cubit) => cubit.onQueryChanged("   "),
    expect: () => const [SearchInitial()],
  );

  blocTest<SearchCubit, SearchState>(
    "emits [SearchLoading, SearchError] when search fails",
    build: () {
      when(
        () => mockUseCase(query: "موز", pageIndex: 1, pageSize: 15),
      ).thenAnswer(
        (_) async => const ApiFailure(ServerFailure("Search failed")),
      );
      return SearchCubit(mockUseCase);
    },
    act: (cubit) => cubit.searchImmediately("موز"),
    expect: () => const [SearchLoading(), SearchError("Search failed")],
  );
}
