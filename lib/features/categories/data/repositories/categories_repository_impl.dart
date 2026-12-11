import "package:gharsa/core/networking/remote/api_error_handler.dart";
import "package:gharsa/core/networking/remote/api_result.dart";
import "package:gharsa/features/categories/data/data_sources/categories_remote_data_source.dart";
import "package:gharsa/features/categories/domain/entities/category_item_entity.dart";
import "package:gharsa/features/categories/domain/repositories/categories_repository.dart";
import "package:gharsa/features/home/domain/entities/product_entity.dart";

class CategoriesRepositoryImpl implements CategoriesRepository {
  const CategoriesRepositoryImpl(this._remoteDataSource);

  final CategoriesRemoteDataSource _remoteDataSource;

  @override
  Future<ApiResult<List<CategoryItemEntity>>> getCategories() async {
    try {
      final models = await _remoteDataSource.getCategories();
      return ApiSuccess(models.map((m) => m.toEntity()).toList());
    } on Object catch (error) {
      return ApiFailure(ApiErrorHandler.handle(error));
    }
  }

  @override
  Future<ApiResult<PaginatedProductsEntity>> getProductsByCategory({
    required int categoryId,
    int pageIndex = 1,
    int pageSize = 10,
  }) async {
    try {
      final model = await _remoteDataSource.getProductsByCategory(
        categoryId: categoryId,
        pageIndex: pageIndex,
        pageSize: pageSize,
      );
      return ApiSuccess(model.toEntity());
    } on Object catch (error) {
      return ApiFailure(ApiErrorHandler.handle(error));
    }
  }
}
