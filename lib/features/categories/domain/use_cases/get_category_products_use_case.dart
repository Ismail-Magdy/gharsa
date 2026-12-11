import "package:gharsa/core/networking/remote/api_result.dart";
import "package:gharsa/features/categories/domain/repositories/categories_repository.dart";
import "package:gharsa/features/home/domain/entities/product_entity.dart";

class GetCategoryProductsUseCase {
  const GetCategoryProductsUseCase(this._repository);

  final CategoriesRepository _repository;

  Future<ApiResult<PaginatedProductsEntity>> call({
    required int categoryId,
    int pageIndex = 1,
    int pageSize = 10,
  }) {
    return _repository.getProductsByCategory(
      categoryId: categoryId,
      pageIndex: pageIndex,
      pageSize: pageSize,
    );
  }
}
