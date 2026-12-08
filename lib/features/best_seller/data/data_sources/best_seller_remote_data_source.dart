import "package:dio/dio.dart";
import "package:gharsa/features/home/data/models/product_model.dart";
import "package:gharsa/core/networking/remote/api_constants.dart";

abstract class BestSellerRemoteDataSource {
  Future<PaginatedProductsModel> getBestSellerProducts({
    int pageIndex = 1,
    int pageSize = 10,
  });
}

class BestSellerRemoteDataSourceImpl implements BestSellerRemoteDataSource {
  const BestSellerRemoteDataSourceImpl(this._dio);

  final Dio _dio;

  @override
  Future<PaginatedProductsModel> getBestSellerProducts({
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
