import "package:gharsa/core/networking/remote/api_result.dart";
import "package:gharsa/features/home/domain/entities/product_entity.dart";
import "package:gharsa/features/product_details/domain/repositories/product_details_repository.dart";

class GetProductDetailsUseCase {
  const GetProductDetailsUseCase(this._repository);

  final ProductDetailsRepository _repository;

  Future<ApiResult<ProductEntity>> call(int productId) {
    return _repository.getProductDetails(productId);
  }
}
