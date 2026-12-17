import "dart:convert";

import "package:gharsa/core/helpers/constants/storage_keys.dart";
import "package:gharsa/core/helpers/shared_reference_helpers/shared_pref_helper.dart";
import "package:gharsa/features/cart/data/models/cart_item_model.dart";

abstract class CartLocalDataSource {
  Future<List<CartItemModel>> getCartItems();

  Future<void> saveCartItems(List<CartItemModel> items);
}

class CartLocalDataSourceImpl implements CartLocalDataSource {
  const CartLocalDataSourceImpl();

  @override
  Future<List<CartItemModel>> getCartItems() async {
    final raw = SharedPrefHelper.getString(StorageKeys.cartItems);
    if (raw.trim().isEmpty) return const [];

    final decoded = jsonDecode(raw);
    if (decoded is! List) return const [];

    return decoded
        .whereType<Map<String, dynamic>>()
        .map(CartItemModel.fromJson)
        .toList();
  }

  @override
  Future<void> saveCartItems(List<CartItemModel> items) async {
    final encoded = jsonEncode(items.map((item) => item.toJson()).toList());
    await SharedPrefHelper.setData(StorageKeys.cartItems, encoded);
  }
}
