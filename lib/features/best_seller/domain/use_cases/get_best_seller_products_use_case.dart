import "package:gharsa/features/home/domain/entities/product_entity.dart";
import "package:gharsa/core/networking/remote/api_result.dart";
import "package:gharsa/features/best_seller/domain/repositories/best_seller_repository.dart";

class GetBestSellerProductsUseCase {
  const GetBestSellerProductsUseCase(this._repository);

  final BestSellerRepository _repository;

  Future<ApiResult<PaginatedProductsEntity>> call({
    int pageIndex = 1,
    int pageSize = 10,
  }) {
    return _repository.getBestSellerProducts(
      pageIndex: pageIndex,
      pageSize: pageSize,
    );
  }
}
