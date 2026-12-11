import "package:gharsa/core/networking/remote/api_result.dart";
import "package:gharsa/features/categories/domain/entities/category_item_entity.dart";
import "package:gharsa/features/home/domain/entities/product_entity.dart";

abstract class CategoriesRepository {
  Future<ApiResult<List<CategoryItemEntity>>> getCategories();

  Future<ApiResult<PaginatedProductsEntity>> getProductsByCategory({
    required int categoryId,
    int pageIndex = 1,
    int pageSize = 10,
  });
}
