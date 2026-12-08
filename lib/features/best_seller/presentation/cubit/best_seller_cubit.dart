import "package:flutter_bloc/flutter_bloc.dart";
import "package:gharsa/features/home/domain/entities/product_entity.dart";
import "package:gharsa/core/networking/remote/api_result.dart";
import "package:gharsa/features/best_seller/domain/use_cases/get_best_seller_products_use_case.dart";
import "package:gharsa/features/best_seller/presentation/cubit/best_seller_state.dart";

class BestSellerCubit extends Cubit<BestSellerState> {
  BestSellerCubit(this._getBestSellerProductsUseCase)
    : super(const BestSellerInitial());

  static const int _pageSize = 10;

  final GetBestSellerProductsUseCase _getBestSellerProductsUseCase;

  Future<void> getBestSellerProducts() async {
    emit(const BestSellerLoading());

    final result = await _getBestSellerProductsUseCase(
      pageIndex: 1,
      pageSize: _pageSize,
    );

    if (isClosed) return;

    switch (result) {
      case ApiSuccess(:final data):
        emit(
          BestSellerSuccess(
            products: data.items,
            pageIndex: data.pageIndex,
            hasMore: data.hasMore,
          ),
        );
      case ApiFailure(:final failure):
        emit(BestSellerError(failure.message));
    }
  }

  Future<void> loadMoreProducts() async {
    final current = state;
    if (current is! BestSellerSuccess ||
        !current.hasMore ||
        current.isLoadingMore) {
      return;
    }

    emit(current.copyWith(isLoadingMore: true));

    final nextPage = current.pageIndex + 1;
    final result = await _getBestSellerProductsUseCase(
      pageIndex: nextPage,
      pageSize: _pageSize,
    );

    if (isClosed) return;

    switch (result) {
      case ApiSuccess(:final data):
        final existingIds = current.products.map((p) => p.id).toSet();
        final newItems = data.items
            .where((p) => !existingIds.contains(p.id))
            .toList();
        emit(
          current.copyWith(
            products: List<ProductEntity>.from(current.products)
              ..addAll(newItems),
            pageIndex: data.pageIndex,
            hasMore: data.hasMore,
            isLoadingMore: false,
          ),
        );
      case ApiFailure():
        emit(current.copyWith(isLoadingMore: false));
    }
  }

  void toggleFavorite(int productId) {
    final current = state;
    if (current is! BestSellerSuccess) return;

    final updated = Set<int>.from(current.favoriteIds);
    if (!updated.add(productId)) {
      updated.remove(productId);
    }
    emit(current.copyWith(favoriteIds: updated));
  }
}
