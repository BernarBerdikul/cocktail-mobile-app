import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cocktail_viewer_app/core/utils/failure_mapper.dart';
import 'package:cocktail_viewer_app/core/usecases/usecase.dart';
import 'package:cocktail_viewer_app/features/cocktails/domain/usecases/get_cocktails.dart';
import 'package:cocktail_viewer_app/features/cocktails/domain/usecases/filter_cocktails_by_category.dart';
import 'package:cocktail_viewer_app/features/cocktails/domain/usecases/filter_cocktails_by_alcoholic.dart';
import 'cocktail_list_event.dart';
import 'cocktail_list_state.dart';

class CocktailListBloc extends Bloc<CocktailListEvent, CocktailListState> {
  CocktailListBloc({
    required this.getCocktails,
    required this.filterByCategory,
    required this.filterByAlcoholic,
  }) : super(const CocktailListInitial()) {
    on<LoadCocktails>(_onLoad);
    on<RefreshCocktails>(_onRefresh);
    on<FilterCocktailsByCategoryEvent>(_onFilterByCategory);
    on<FilterCocktailsByAlcoholicEvent>(_onFilterByAlcoholic);
    on<ClearFilters>(_onClearFilters);
  }

  final GetCocktails getCocktails;
  final FilterCocktailsByCategory filterByCategory;
  final FilterCocktailsByAlcoholic filterByAlcoholic;

  Future<void> _onLoad(
    LoadCocktails event,
    Emitter<CocktailListState> emit,
  ) async {
    emit(const CocktailListLoading());
    await _fetchAndEmit(() => getCocktails(NoParams()), emit);
  }

  Future<void> _onRefresh(
    RefreshCocktails event,
    Emitter<CocktailListState> emit,
  ) async {
    final result = await getCocktails(NoParams());
    result.fold(
      (failure) => emit(CocktailListError(mapFailureToMessage(failure))),
      (cocktails) => emit(CocktailListLoaded(cocktails: cocktails)),
    );
  }

  Future<void> _onFilterByCategory(
    FilterCocktailsByCategoryEvent event,
    Emitter<CocktailListState> emit,
  ) async {
    emit(const CocktailListLoading());
    await _fetchAndEmit(
      () => filterByCategory(CategoryParams(category: event.category)),
      emit,
    );
  }

  Future<void> _onFilterByAlcoholic(
    FilterCocktailsByAlcoholicEvent event,
    Emitter<CocktailListState> emit,
  ) async {
    emit(const CocktailListLoading());
    await _fetchAndEmit(
      () => filterByAlcoholic(AlcoholicParams(alcoholic: event.alcoholic)),
      emit,
    );
  }

  Future<void> _onClearFilters(
    ClearFilters event,
    Emitter<CocktailListState> emit,
  ) async {
    emit(const CocktailListLoading());
    await _fetchAndEmit(() => getCocktails(NoParams()), emit);
  }

  /// Shared fetch logic with minimum 300ms loading time.
  Future<void> _fetchAndEmit(
    Future<dynamic> Function() fetch,
    Emitter<CocktailListState> emit,
  ) async {
    final startTime = DateTime.now();
    final result = await fetch();

    final elapsed = DateTime.now().difference(startTime);
    if (elapsed.inMilliseconds < 300) {
      await Future.delayed(
        Duration(milliseconds: 300 - elapsed.inMilliseconds),
      );
    }

    result.fold(
      (failure) => emit(CocktailListError(mapFailureToMessage(failure))),
      (cocktails) => emit(CocktailListLoaded(cocktails: cocktails)),
    );
  }
}
