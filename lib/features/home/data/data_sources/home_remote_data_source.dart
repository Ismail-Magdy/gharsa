import "package:dio/dio.dart";
import "package:gharsa/features/home/data/models/product_model.dart";
import "package:gharsa/core/networking/remote/api_constants.dart";
import "package:gharsa/features/home/data/models/category_model.dart";

abstract class HomeRemoteDataSource {
  Future<List<CategoryModel>> getCategories();

  Future<PaginatedProductsModel> getProducts({
    int pageIndex = 1,
    int pageSize = 10,
  });
}

class HomeRemoteDataSourceImpl implements HomeRemoteDataSource {
  const HomeRemoteDataSourceImpl(this._dio);

  final Dio _dio;

  @override
  Future<List<CategoryModel>> getCategories() async {
    final response = await _dio.get<List<dynamic>>(ApiConstants.categories);
    final rawList = response.data ?? const [];
    return rawList
        .whereType<Map<String, dynamic>>()
        .map(CategoryModel.fromJson)
        .toList();
  }

  @override
  Future<PaginatedProductsModel> getProducts({
    int pageIndex = 1,
    int pageSize = 10,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      ApiConstants.products,
      queryParameters: {"pageIndex": pageIndex, "pageSize": pageSize},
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
