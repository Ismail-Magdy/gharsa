import "package:gharsa/core/networking/remote/api_result.dart";
import "package:gharsa/features/favorites/domain/repositories/favorites_repository.dart";
import "package:gharsa/features/home/domain/entities/product_entity.dart";

class GetFavoritesUseCase {
  const GetFavoritesUseCase(this._repository);

  final FavoritesRepository _repository;

  Future<ApiResult<List<ProductEntity>>> call() {
    return _repository.getFavorites();
  }
}
