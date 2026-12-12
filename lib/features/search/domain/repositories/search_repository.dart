import "package:gharsa/core/networking/remote/api_result.dart";
import "package:gharsa/features/home/domain/entities/product_entity.dart";

abstract class SearchRepository {
  Future<ApiResult<PaginatedProductsEntity>> searchProducts({
    required String query,
    int pageIndex = 1,
    int pageSize = 15,
  });
}
