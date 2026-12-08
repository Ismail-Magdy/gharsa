import "package:equatable/equatable.dart";
import "package:gharsa/features/home/domain/entities/product_entity.dart";

sealed class BestSellerState extends Equatable {
  const BestSellerState();

  @override
  List<Object?> get props => [];
}

final class BestSellerInitial extends BestSellerState {
  const BestSellerInitial();
}

final class BestSellerLoading extends BestSellerState {
  const BestSellerLoading();
}

final class BestSellerSuccess extends BestSellerState {
  const BestSellerSuccess({
    required this.products,
    required this.pageIndex,
    required this.hasMore,
    this.isLoadingMore = false,
    this.favoriteIds = const {},
  });

  final List<ProductEntity> products;
  final int pageIndex;
  final bool hasMore;
  final bool isLoadingMore;
  final Set<int> favoriteIds;

  BestSellerSuccess copyWith({
    List<ProductEntity>? products,
    int? pageIndex,
    bool? hasMore,
    bool? isLoadingMore,
    Set<int>? favoriteIds,
  }) {
    return BestSellerSuccess(
      products: products ?? this.products,
      pageIndex: pageIndex ?? this.pageIndex,
      hasMore: hasMore ?? this.hasMore,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      favoriteIds: favoriteIds ?? this.favoriteIds,
    );
  }

  @override
  List<Object?> get props => [
    products,
    pageIndex,
    hasMore,
    isLoadingMore,
    favoriteIds,
  ];
}

final class BestSellerError extends BestSellerState {
  const BestSellerError(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
