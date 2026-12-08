import "package:equatable/equatable.dart";
import "package:gharsa/features/home/domain/entities/product_entity.dart";
import "package:gharsa/features/home/domain/entities/category_entity.dart";

sealed class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object?> get props => [];
}

final class HomeInitial extends HomeState {
  const HomeInitial();
}

final class HomeLoading extends HomeState {
  const HomeLoading();
}

final class HomeSuccess extends HomeState {
  const HomeSuccess({
    required this.categories,
    required this.products,
    this.favoriteIds = const {},
  });

  final List<CategoryEntity> categories;
  final List<ProductEntity> products;
  final Set<int> favoriteIds;

  HomeSuccess copyWith({
    List<CategoryEntity>? categories,
    List<ProductEntity>? products,
    Set<int>? favoriteIds,
  }) {
    return HomeSuccess(
      categories: categories ?? this.categories,
      products: products ?? this.products,
      favoriteIds: favoriteIds ?? this.favoriteIds,
    );
  }

  @override
  List<Object?> get props => [categories, products, favoriteIds];
}

final class HomeError extends HomeState {
  const HomeError(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
