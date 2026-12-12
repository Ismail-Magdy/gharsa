import "package:flutter_bloc/flutter_bloc.dart";
import "package:gharsa/core/networking/remote/api_result.dart";
import "package:gharsa/features/product_details/domain/use_cases/get_product_details_use_case.dart";
import "package:gharsa/features/product_details/presentation/cubit/product_details_state.dart";

class ProductDetailsCubit extends Cubit<ProductDetailsState> {
  ProductDetailsCubit(this._getProductDetailsUseCase)
    : super(const ProductDetailsInitial());

  final GetProductDetailsUseCase _getProductDetailsUseCase;

  Future<void> getProductDetails(int productId) async {
    emit(const ProductDetailsLoading());

    final result = await _getProductDetailsUseCase(productId);

    if (isClosed) return;

    switch (result) {
      case ApiSuccess(:final data):
        emit(ProductDetailsSuccess(product: data));
      case ApiFailure(:final failure):
        emit(ProductDetailsError(failure.message));
    }
  }

  void toggleFavorite() {
    final current = state;
    if (current is! ProductDetailsSuccess) return;
    emit(current.copyWith(isFavorite: !current.isFavorite));
  }
}
