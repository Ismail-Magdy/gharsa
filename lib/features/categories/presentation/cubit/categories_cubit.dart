import "package:flutter_bloc/flutter_bloc.dart";
import "package:gharsa/core/networking/remote/api_result.dart";
import "package:gharsa/features/categories/domain/use_cases/get_all_categories_use_case.dart";
import "package:gharsa/features/categories/presentation/cubit/categories_state.dart";

class CategoriesCubit extends Cubit<CategoriesState> {
  CategoriesCubit(this._getAllCategoriesUseCase)
    : super(const CategoriesInitial());

  final GetAllCategoriesUseCase _getAllCategoriesUseCase;

  Future<void> getCategories() async {
    emit(const CategoriesLoading());

    final result = await _getAllCategoriesUseCase();

    if (isClosed) return;

    switch (result) {
      case ApiSuccess(:final data):
        emit(CategoriesSuccess(data));
      case ApiFailure(:final failure):
        emit(CategoriesError(failure.message));
    }
  }
}
