import "package:equatable/equatable.dart";
import "package:gharsa/features/categories/domain/entities/category_item_entity.dart";

sealed class CategoriesState extends Equatable {
  const CategoriesState();

  @override
  List<Object?> get props => [];
}

final class CategoriesInitial extends CategoriesState {
  const CategoriesInitial();
}

final class CategoriesLoading extends CategoriesState {
  const CategoriesLoading();
}

final class CategoriesSuccess extends CategoriesState {
  const CategoriesSuccess(this.categories);

  final List<CategoryItemEntity> categories;

  @override
  List<Object?> get props => [categories];
}

final class CategoriesError extends CategoriesState {
  const CategoriesError(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
