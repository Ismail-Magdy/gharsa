import "package:gharsa/core/networking/remote/api_result.dart";
import "package:gharsa/core/networking/remote/failure.dart";
import "package:gharsa/features/favorites/data/data_sources/favorites_local_data_source.dart";
import "package:gharsa/features/favorites/domain/repositories/favorites_repository.dart";
import "package:gharsa/features/home/data/models/product_model.dart";
import "package:gharsa/features/home/domain/entities/product_entity.dart";

class FavoritesRepositoryImpl implements FavoritesRepository {
  const FavoritesRepositoryImpl(this._localDataSource);

  final FavoritesLocalDataSource _localDataSource;

  @override
  Future<ApiResult<List<ProductEntity>>> getFavorites() async {
    try {
      final models = await _localDataSource.getFavorites();
      return ApiSuccess(models.map((m) => m.toEntity()).toList());
    } on Object catch (error) {
      return ApiFailure(UnknownFailure(error.toString()));
    }
  }

  @override
  Future<ApiResult<List<ProductEntity>>> toggleFavorite(
    ProductEntity product,
  ) async {
    try {
      final currentModels = await _localDataSource.getFavorites();
      final updated = List<ProductModel>.from(currentModels);
      final existingIndex = updated.indexWhere((m) => m.id == product.id);
      if (existingIndex >= 0) {
        updated.removeAt(existingIndex);
      } else {
        updated.insert(0, ProductModel.fromEntity(product));
      }
      await _localDataSource.saveFavorites(updated);
      return ApiSuccess(updated.map((m) => m.toEntity()).toList());
    } on Object catch (error) {
      return ApiFailure(UnknownFailure(error.toString()));
    }
  }
}
