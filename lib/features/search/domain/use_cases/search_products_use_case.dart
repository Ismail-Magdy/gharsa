import "package:gharsa/core/networking/remote/api_result.dart";
import "package:gharsa/features/home/domain/entities/product_entity.dart";
import "package:gharsa/features/search/domain/repositories/search_repository.dart";

class SearchProductsUseCase {
  const SearchProductsUseCase(this._repository);

  final SearchRepository _repository;

  Future<ApiResult<PaginatedProductsEntity>> call({
    required String query,
    int pageIndex = 1,
    int pageSize = 15,
  }) {
    return _repository.searchProducts(
      query: query,
      pageIndex: pageIndex,
      pageSize: pageSize,
    );
  }
}
