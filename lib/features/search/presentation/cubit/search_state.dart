import "package:equatable/equatable.dart";
import "package:gharsa/features/home/domain/entities/product_entity.dart";

sealed class SearchState extends Equatable {
  const SearchState();

  @override
  List<Object?> get props => [];
}

final class SearchInitial extends SearchState {
  const SearchInitial();
}

final class SearchLoading extends SearchState {
  const SearchLoading();
}

final class SearchSuccess extends SearchState {
  const SearchSuccess({
    required this.products,
    this.favoriteIds = const {},
  });

  final List<ProductEntity> products;
  final Set<int> favoriteIds;

  SearchSuccess copyWith({
    List<ProductEntity>? products,
    Set<int>? favoriteIds,
  }) {
    return SearchSuccess(
      products: products ?? this.products,
      favoriteIds: favoriteIds ?? this.favoriteIds,
    );
  }

  @override
  List<Object?> get props => [products, favoriteIds];
}

final class SearchError extends SearchState {
  const SearchError(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
