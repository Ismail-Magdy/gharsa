import "package:gharsa/features/home/domain/entities/product_entity.dart";
import "package:gharsa/core/networking/remote/api_error_handler.dart";
import "package:gharsa/core/networking/remote/api_result.dart";
import "package:gharsa/features/home/data/data_sources/home_remote_data_source.dart";
import "package:gharsa/features/home/domain/entities/category_entity.dart";
import "package:gharsa/features/home/domain/repositories/home_repository.dart";

class HomeRepositoryImpl implements HomeRepository {
  const HomeRepositoryImpl(this._remoteDataSource);

  final HomeRemoteDataSource _remoteDataSource;

  @override
  Future<ApiResult<List<CategoryEntity>>> getCategories() async {
    try {
      final models = await _remoteDataSource.getCategories();
      return ApiSuccess(models.map((m) => m.toEntity()).toList());
    } on Object catch (error) {
      return ApiFailure(ApiErrorHandler.handle(error));
    }
  }

  @override
  Future<ApiResult<PaginatedProductsEntity>> getProducts({
    int pageIndex = 1,
    int pageSize = 10,
  }) async {
    try {
      final model = await _remoteDataSource.getProducts(
        pageIndex: pageIndex,
        pageSize: pageSize,
      );
      return ApiSuccess(model.toEntity());
    } on Object catch (error) {
      return ApiFailure(ApiErrorHandler.handle(error));
    }
  }
}
