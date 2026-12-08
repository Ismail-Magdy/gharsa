import "package:gharsa/features/home/domain/entities/product_entity.dart";
import "package:gharsa/core/networking/remote/api_result.dart";
import "package:gharsa/features/home/domain/entities/category_entity.dart";

abstract class HomeRepository {
  Future<ApiResult<List<CategoryEntity>>> getCategories();

  Future<ApiResult<PaginatedProductsEntity>> getProducts({
    int pageIndex = 1,
    int pageSize = 10,
  });
}
