import "package:gharsa/core/networking/remote/api_result.dart";
import "package:gharsa/features/home/domain/entities/category_entity.dart";
import "package:gharsa/features/home/domain/repositories/home_repository.dart";

class GetCategoriesUseCase {
  const GetCategoriesUseCase(this._repository);

  final HomeRepository _repository;

  Future<ApiResult<List<CategoryEntity>>> call() {
    return _repository.getCategories();
  }
}
