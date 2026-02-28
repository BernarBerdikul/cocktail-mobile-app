import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cocktail_viewer_app/core/utils/failure_mapper.dart';
import 'package:cocktail_viewer_app/features/cocktails/domain/usecases/search_cocktails.dart';
import 'search_event.dart';
import 'search_state.dart';

/// BLoC for managing search state with debounce.
class SearchBloc extends Bloc<SearchEvent, SearchState> {
  SearchBloc({required this.searchCocktails}) : super(const SearchInitial()) {
    on<SearchQueryChanged>(
      _onSearchQueryChanged,
      transformer: (events, mapper) => events.asyncExpand(mapper),
    );
    on<SearchQueryCleared>(_onSearchQueryCleared);
  }

  final SearchCocktails searchCocktails;
  String? _pendingQuery;

  Future<void> _onSearchQueryChanged(
    SearchQueryChanged event,
    Emitter<SearchState> emit,
  ) async {
    if (event.query.length < 2) {
      _pendingQuery = null;
      emit(const SearchInitial());
      return;
    }

    _pendingQuery = event.query;
    emit(const SearchLoading());

    await Future.delayed(const Duration(milliseconds: 500));
    if (_pendingQuery != event.query) return;

    final result = await searchCocktails(SearchParams(query: event.query));
    if (_pendingQuery != event.query) return;

    result.fold(
      (failure) => emit(SearchError(mapFailureToMessage(failure))),
      (cocktails) {
        if (cocktails.isEmpty) {
          emit(const SearchEmpty());
        } else {
          emit(SearchLoaded(cocktails: cocktails));
        }
      },
    );
  }

  Future<void> _onSearchQueryCleared(
    SearchQueryCleared event,
    Emitter<SearchState> emit,
  ) async {
    _pendingQuery = null;
    emit(const SearchInitial());
  }
}
