import "package:flutter_bloc/flutter_bloc.dart";
import "package:gharsa/core/networking/remote/api_result.dart";
import "package:gharsa/features/favorites/domain/use_cases/get_favorites_use_case.dart";
import "package:gharsa/features/favorites/domain/use_cases/toggle_favorite_use_case.dart";
import "package:gharsa/features/favorites/presentation/cubit/favorites_state.dart";
import "package:gharsa/features/home/domain/entities/product_entity.dart";

class FavoritesCubit extends Cubit<FavoritesState> {
  FavoritesCubit(this._getFavoritesUseCase, this._toggleFavoriteUseCase)
    : super(const FavoritesInitial());

  final GetFavoritesUseCase _getFavoritesUseCase;
  final ToggleFavoriteUseCase _toggleFavoriteUseCase;

  Future<void> loadFavorites() async {
    emit(const FavoritesLoading());

    final result = await _getFavoritesUseCase();
    if (isClosed) return;

    switch (result) {
      case ApiSuccess(:final data):
        emit(FavoritesLoaded(favorites: data));
      case ApiFailure(:final failure):
        emit(FavoritesError(failure.message));
    }
  }

  Future<void> toggleFavorite(ProductEntity product) async {
    final currentState = state;
    if (currentState is FavoritesLoaded) {
      final optimistic = List<ProductEntity>.from(currentState.favorites);
      final existingIndex = optimistic.indexWhere((p) => p.id == product.id);
      if (existingIndex >= 0) {
        optimistic.removeAt(existingIndex);
      } else {
        optimistic.insert(0, product);
      }
      emit(FavoritesLoaded(favorites: optimistic));
    }

    final result = await _toggleFavoriteUseCase(product);
    if (isClosed) return;

    switch (result) {
      case ApiSuccess(:final data):
        emit(FavoritesLoaded(favorites: data));
      case ApiFailure(:final failure):
        emit(FavoritesError(failure.message));
    }
  }

  bool isFavorite(int productId) {
    final currentState = state;
    if (currentState is FavoritesLoaded) {
      return currentState.favoriteIds.contains(productId);
    }
    return false;
  }
}
