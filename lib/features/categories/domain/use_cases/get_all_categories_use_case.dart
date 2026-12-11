import "package:gharsa/core/networking/remote/api_result.dart";
import "package:gharsa/features/categories/domain/entities/category_item_entity.dart";
import "package:gharsa/features/categories/domain/repositories/categories_repository.dart";

class GetAllCategoriesUseCase {
  const GetAllCategoriesUseCase(this._repository);

  final CategoriesRepository _repository;

  Future<ApiResult<List<CategoryItemEntity>>> call() {
    return _repository.getCategories();
  }
}
