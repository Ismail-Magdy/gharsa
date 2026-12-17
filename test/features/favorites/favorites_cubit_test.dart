import "package:bloc_test/bloc_test.dart";
import "package:flutter_test/flutter_test.dart";
import "package:gharsa/core/networking/remote/api_result.dart";
import "package:gharsa/core/networking/remote/failure.dart";
import "package:gharsa/features/favorites/domain/use_cases/get_favorites_use_case.dart";
import "package:gharsa/features/favorites/domain/use_cases/toggle_favorite_use_case.dart";
import "package:gharsa/features/favorites/presentation/cubit/favorites_cubit.dart";
import "package:gharsa/features/favorites/presentation/cubit/favorites_state.dart";
import "package:gharsa/features/home/domain/entities/product_entity.dart";
import "package:mocktail/mocktail.dart";

class MockGetFavoritesUseCase extends Mock implements GetFavoritesUseCase {}

class MockToggleFavoriteUseCase extends Mock implements ToggleFavoriteUseCase {}

void main() {
  late MockGetFavoritesUseCase mockGetFavoritesUseCase;
  late MockToggleFavoriteUseCase mockToggleFavoriteUseCase;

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

  setUp(() {
    mockGetFavoritesUseCase = MockGetFavoritesUseCase();
    mockToggleFavoriteUseCase = MockToggleFavoriteUseCase();
  });

  blocTest<FavoritesCubit, FavoritesState>(
    "emits [FavoritesLoading, FavoritesLoaded] when loadFavorites succeeds",
    build: () {
      when(
        () => mockGetFavoritesUseCase(),
      ).thenAnswer((_) async => const ApiSuccess([product1]));
      return FavoritesCubit(mockGetFavoritesUseCase, mockToggleFavoriteUseCase);
    },
    act: (cubit) => cubit.loadFavorites(),
    expect: () => [
      const FavoritesLoading(),
      FavoritesLoaded(favorites: const [product1]),
    ],
  );

  blocTest<FavoritesCubit, FavoritesState>(
    "emits [FavoritesLoading, FavoritesError] when loadFavorites fails",
    build: () {
      when(
        () => mockGetFavoritesUseCase(),
      ).thenAnswer((_) async => const ApiFailure(UnknownFailure("Disk error")));
      return FavoritesCubit(mockGetFavoritesUseCase, mockToggleFavoriteUseCase);
    },
    act: (cubit) => cubit.loadFavorites(),
    expect: () => const [
      FavoritesLoading(),
      FavoritesError("Disk error"),
    ],
  );

  blocTest<FavoritesCubit, FavoritesState>(
    "adds and persists favorite when toggleFavorite is called for non-favorite",
    build: () {
      when(
        () => mockToggleFavoriteUseCase(product1),
      ).thenAnswer((_) async => const ApiSuccess([product1]));
      return FavoritesCubit(mockGetFavoritesUseCase, mockToggleFavoriteUseCase);
    },
    seed: () => FavoritesLoaded(favorites: const []),
    act: (cubit) => cubit.toggleFavorite(product1),
    expect: () => [
      FavoritesLoaded(favorites: const [product1]),
    ],
    verify: (_) {
      verify(() => mockToggleFavoriteUseCase(product1)).called(1);
    },
  );
}
