import "package:gharsa/core/networking/remote/api_result.dart";
import "package:gharsa/features/home/domain/entities/product_entity.dart";

abstract class ProductDetailsRepository {
  Future<ApiResult<ProductEntity>> getProductDetails(int productId);
}
