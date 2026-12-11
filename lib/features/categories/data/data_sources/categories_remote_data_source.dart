import "package:dio/dio.dart";
import "package:gharsa/core/networking/remote/api_constants.dart";
import "package:gharsa/features/categories/data/models/category_item_model.dart";
import "package:gharsa/features/home/data/models/product_model.dart";

abstract class CategoriesRemoteDataSource {
  Future<List<CategoryItemModel>> getCategories();

  Future<PaginatedProductsModel> getProductsByCategory({
    required int categoryId,
    int pageIndex = 1,
    int pageSize = 10,
  });
}

class CategoriesRemoteDataSourceImpl implements CategoriesRemoteDataSource {
  const CategoriesRemoteDataSourceImpl(this._dio);

  final Dio _dio;

  @override
  Future<List<CategoryItemModel>> getCategories() async {
    final response = await _dio.get<List<dynamic>>(ApiConstants.categories);
    final rawList = response.data ?? const [];
    return rawList
        .whereType<Map<String, dynamic>>()
        .map(CategoryItemModel.fromJson)
        .toList();
  }

  @override
  Future<PaginatedProductsModel> getProductsByCategory({
    required int categoryId,
    int pageIndex = 1,
    int pageSize = 10,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      ApiConstants.products,
      queryParameters: {
        "categoryId": categoryId,
        "pageIndex": pageIndex,
        "pageSize": pageSize,
      },
    );
    final data = response.data;
    if (data == null) {
      throw DioException(
        requestOptions: response.requestOptions,
        message: "Empty response from server",
      );
    }
    return PaginatedProductsModel.fromJson(data);
  }
}
