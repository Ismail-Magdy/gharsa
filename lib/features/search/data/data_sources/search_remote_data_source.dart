import "package:dio/dio.dart";
import "package:gharsa/core/networking/remote/api_constants.dart";
import "package:gharsa/features/home/data/models/product_model.dart";

abstract class SearchRemoteDataSource {
  Future<PaginatedProductsModel> searchProducts({
    required String query,
    int pageIndex = 1,
    int pageSize = 15,
  });
}

class SearchRemoteDataSourceImpl implements SearchRemoteDataSource {
  const SearchRemoteDataSourceImpl(this._dio);

  final Dio _dio;

  @override
  Future<PaginatedProductsModel> searchProducts({
    required String query,
    int pageIndex = 1,
    int pageSize = 15,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      ApiConstants.products,
      queryParameters: {
        "search": query,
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
