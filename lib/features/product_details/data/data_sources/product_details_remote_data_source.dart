import "package:dio/dio.dart";
import "package:gharsa/core/networking/remote/api_constants.dart";
import "package:gharsa/features/home/data/models/product_model.dart";

abstract class ProductDetailsRemoteDataSource {
  Future<ProductModel> getProductDetails(int productId);
}

class ProductDetailsRemoteDataSourceImpl
    implements ProductDetailsRemoteDataSource {
  const ProductDetailsRemoteDataSourceImpl(this._dio);

  final Dio _dio;

  @override
  Future<ProductModel> getProductDetails(int productId) async {
    final response = await _dio.get<Map<String, dynamic>>(
      "${ApiConstants.products}/$productId",
    );
    final raw = response.data;
    if (raw == null) {
      throw DioException(
        requestOptions: response.requestOptions,
        message: "Empty response from server",
      );
    }
    final productJson = raw["data"] as Map<String, dynamic>? ?? raw;
    return ProductModel.fromJson(productJson);
  }
}
