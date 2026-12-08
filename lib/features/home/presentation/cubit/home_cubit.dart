import "package:flutter_bloc/flutter_bloc.dart";
import "package:gharsa/core/entities/product_entity.dart";
import "package:gharsa/core/networking/remote/api_result.dart";
import "package:gharsa/features/home/domain/entities/category_entity.dart";
import "package:gharsa/features/home/domain/use_cases/get_categories_use_case.dart";
import "package:gharsa/features/home/domain/use_cases/get_home_products_use_case.dart";
import "package:gharsa/features/home/presentation/cubit/home_state.dart";

class HomeCubit extends Cubit<HomeState> {
  HomeCubit(this._getCategoriesUseCase, this._getHomeProductsUseCase)
    : super(const HomeInitial());

  final GetCategoriesUseCase _getCategoriesUseCase;
  final GetHomeProductsUseCase _getHomeProductsUseCase;

  Future<void> loadHomeData() async {
    emit(const HomeLoading());

    final results = await Future.wait([
      _getCategoriesUseCase(),
      _getHomeProductsUseCase(pageIndex: 1, pageSize: 10),
    ]);

    if (isClosed) return;

    final categoriesResult = results[0] as ApiResult<List<CategoryEntity>>;
    final productsResult = results[1] as ApiResult<PaginatedProductsEntity>;

    switch ((categoriesResult, productsResult)) {
      case (
        ApiSuccess(:final data),
        ApiSuccess(data: final paginatedProducts),
      ):
        emit(HomeSuccess(categories: data, products: paginatedProducts.items));
      case (ApiFailure(:final failure), _):
        emit(HomeError(failure.message));
      case (_, ApiFailure(:final failure)):
        emit(HomeError(failure.message));
    }
  }

  void toggleFavorite(int productId) {
    final current = state;
    if (current is! HomeSuccess) return;

    final updated = Set<int>.from(current.favoriteIds);
    if (!updated.add(productId)) {
      updated.remove(productId);
    }
    emit(current.copyWith(favoriteIds: updated));
  }
}
