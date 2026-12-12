import "package:equatable/equatable.dart";
import "package:gharsa/features/home/domain/entities/product_entity.dart";

sealed class ProductDetailsState extends Equatable {
  const ProductDetailsState();

  @override
  List<Object?> get props => [];
}

final class ProductDetailsInitial extends ProductDetailsState {
  const ProductDetailsInitial();
}

final class ProductDetailsLoading extends ProductDetailsState {
  const ProductDetailsLoading();
}

final class ProductDetailsSuccess extends ProductDetailsState {
  const ProductDetailsSuccess({required this.product, this.isFavorite = false});

  final ProductEntity product;
  final bool isFavorite;

  ProductDetailsSuccess copyWith({ProductEntity? product, bool? isFavorite}) {
    return ProductDetailsSuccess(
      product: product ?? this.product,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }

  @override
  List<Object?> get props => [product, isFavorite];
}

final class ProductDetailsError extends ProductDetailsState {
  const ProductDetailsError(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
