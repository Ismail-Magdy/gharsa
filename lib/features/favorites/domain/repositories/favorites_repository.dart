import "package:gharsa/core/networking/remote/api_result.dart";
import "package:gharsa/features/home/domain/entities/product_entity.dart";

abstract class FavoritesRepository {
  Future<ApiResult<List<ProductEntity>>> getFavorites();

  Future<ApiResult<List<ProductEntity>>> toggleFavorite(ProductEntity product);
}
