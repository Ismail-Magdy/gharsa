import "package:gharsa/core/networking/remote/api_error_handler.dart";
import "package:gharsa/core/networking/remote/api_result.dart";
import "package:gharsa/features/home/domain/entities/product_entity.dart";
import "package:gharsa/features/search/data/data_sources/search_remote_data_source.dart";
import "package:gharsa/features/search/domain/repositories/search_repository.dart";

class SearchRepositoryImpl implements SearchRepository {
  const SearchRepositoryImpl(this._remoteDataSource);

  final SearchRemoteDataSource _remoteDataSource;

  @override
  Future<ApiResult<PaginatedProductsEntity>> searchProducts({
    required String query,
    int pageIndex = 1,
    int pageSize = 15,
  }) async {
    try {
      final model = await _remoteDataSource.searchProducts(
        query: query,
        pageIndex: pageIndex,
        pageSize: pageSize,
      );
      return ApiSuccess(model.toEntity());
    } on Object catch (error) {
      return ApiFailure(ApiErrorHandler.handle(error));
    }
  }
}
