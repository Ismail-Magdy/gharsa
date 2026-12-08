import "package:gharsa/features/home/domain/entities/product_entity.dart";
import "package:gharsa/core/networking/remote/api_result.dart";

abstract class BestSellerRepository {
  Future<ApiResult<PaginatedProductsEntity>> getBestSellerProducts({
    int pageIndex = 1,
    int pageSize = 10,
  });
}
