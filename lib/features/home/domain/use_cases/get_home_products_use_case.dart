import "package:gharsa/features/home/domain/entities/product_entity.dart";
import "package:gharsa/core/networking/remote/api_result.dart";
import "package:gharsa/features/home/domain/repositories/home_repository.dart";

class GetHomeProductsUseCase {
  const GetHomeProductsUseCase(this._repository);

  final HomeRepository _repository;

  Future<ApiResult<PaginatedProductsEntity>> call({
    int pageIndex = 1,
    int pageSize = 10,
  }) {
    return _repository.getProducts(pageIndex: pageIndex, pageSize: pageSize);
  }
}
