import "dart:convert";

import "package:gharsa/core/helpers/constants/storage_keys.dart";
import "package:gharsa/core/helpers/shared_reference_helpers/shared_pref_helper.dart";
import "package:gharsa/features/home/data/models/product_model.dart";

abstract class FavoritesLocalDataSource {
  Future<List<ProductModel>> getFavorites();

  Future<void> saveFavorites(List<ProductModel> favorites);
}

class FavoritesLocalDataSourceImpl implements FavoritesLocalDataSource {
  const FavoritesLocalDataSourceImpl();

  @override
  Future<List<ProductModel>> getFavorites() async {
    final raw = SharedPrefHelper.getString(StorageKeys.favorites);
    if (raw.trim().isEmpty) return const [];

    final decoded = jsonDecode(raw);
    if (decoded is! List) return const [];

    return decoded
        .whereType<Map<String, dynamic>>()
        .map(ProductModel.fromJson)
        .toList();
  }

  @override
  Future<void> saveFavorites(List<ProductModel> favorites) async {
    final encoded = jsonEncode(favorites.map((item) => item.toJson()).toList());
    await SharedPrefHelper.setData(StorageKeys.favorites, encoded);
  }
}
