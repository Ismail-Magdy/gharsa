import "package:equatable/equatable.dart";
import "package:gharsa/features/home/domain/entities/product_entity.dart";

sealed class CategoryProductsState extends Equatable {
  const CategoryProductsState();

  @override
  List<Object?> get props => [];
}

final class CategoryProductsInitial extends CategoryProductsState {
  const CategoryProductsInitial();
}

final class CategoryProductsLoading extends CategoryProductsState {
  const CategoryProductsLoading();
}

final class CategoryProductsSuccess extends CategoryProductsState {
  const CategoryProductsSuccess({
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

  CategoryProductsSuccess copyWith({
    List<ProductEntity>? products,
    int? pageIndex,
    bool? hasMore,
    bool? isLoadingMore,
    Set<int>? favoriteIds,
  }) {
    return CategoryProductsSuccess(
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

final class CategoryProductsError extends CategoryProductsState {
  const CategoryProductsError(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
