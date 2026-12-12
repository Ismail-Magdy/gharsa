import "dart:async";

import "package:flutter_bloc/flutter_bloc.dart";
import "package:gharsa/core/networking/remote/api_result.dart";
import "package:gharsa/features/search/domain/use_cases/search_products_use_case.dart";
import "package:gharsa/features/search/presentation/cubit/search_state.dart";

class SearchCubit extends Cubit<SearchState> {
  SearchCubit(this._searchProductsUseCase) : super(const SearchInitial());

  static const Duration debounceDuration = Duration(milliseconds: 550);

  final SearchProductsUseCase _searchProductsUseCase;
  Timer? _debounceTimer;
  int _requestCounter = 0;

  void onQueryChanged(String query) {
    _debounceTimer?.cancel();
    final trimmed = query.trim();
    if (trimmed.isEmpty) {
      _requestCounter++;
      emit(const SearchInitial());
      return;
    }

    _debounceTimer = Timer(debounceDuration, () {
      _performSearch(trimmed);
    });
  }

  Future<void> searchImmediately(String query) async {
    _debounceTimer?.cancel();
    final trimmed = query.trim();
    if (trimmed.isEmpty) {
      _requestCounter++;
      emit(const SearchInitial());
      return;
    }
    await _performSearch(trimmed);
  }

  Future<void> _performSearch(String query) async {
    final requestId = ++_requestCounter;
    emit(const SearchLoading());

    final result = await _searchProductsUseCase(
      query: query,
      pageIndex: 1,
      pageSize: 15,
    );

    if (isClosed || requestId != _requestCounter) return;

    switch (result) {
      case ApiSuccess(:final data):
        emit(SearchSuccess(products: data.items));
      case ApiFailure(:final failure):
        emit(SearchError(failure.message));
    }
  }

  void toggleFavorite(int productId) {
    final current = state;
    if (current is! SearchSuccess) return;

    final updated = Set<int>.from(current.favoriteIds);
    if (!updated.add(productId)) {
      updated.remove(productId);
    }
    emit(current.copyWith(favoriteIds: updated));
  }

  @override
  Future<void> close() {
    _debounceTimer?.cancel();
    return super.close();
  }
}
