import "package:flutter_bloc/flutter_bloc.dart";
import "package:gharsa/core/networking/remote/api_result.dart";
import "package:gharsa/features/categories/domain/use_cases/get_category_products_use_case.dart";
import "package:gharsa/features/categories/presentation/cubit/category_products_state.dart";
import "package:gharsa/features/home/domain/entities/product_entity.dart";

class CategoryProductsCubit extends Cubit<CategoryProductsState> {
  CategoryProductsCubit(this._getCategoryProductsUseCase)
    : super(const CategoryProductsInitial());

  static const int _pageSize = 10;

  final GetCategoryProductsUseCase _getCategoryProductsUseCase;

  Future<void> getCategoryProducts(int categoryId) async {
    emit(const CategoryProductsLoading());

    final result = await _getCategoryProductsUseCase(
      categoryId: categoryId,
      pageIndex: 1,
      pageSize: _pageSize,
    );

    if (isClosed) return;

    switch (result) {
      case ApiSuccess(:final data):
        emit(
          CategoryProductsSuccess(
            products: data.items,
            pageIndex: data.pageIndex,
            hasMore: data.hasMore,
          ),
        );
      case ApiFailure(:final failure):
        emit(CategoryProductsError(failure.message));
    }
  }

  Future<void> loadMoreProducts(int categoryId) async {
    final current = state;
    if (current is! CategoryProductsSuccess ||
        !current.hasMore ||
        current.isLoadingMore) {
      return;
    }

    emit(current.copyWith(isLoadingMore: true));

    final nextPage = current.pageIndex + 1;
    final result = await _getCategoryProductsUseCase(
      categoryId: categoryId,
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
    if (current is! CategoryProductsSuccess) return;

    final updated = Set<int>.from(current.favoriteIds);
    if (!updated.add(productId)) {
      updated.remove(productId);
    }
    emit(current.copyWith(favoriteIds: updated));
  }
}
