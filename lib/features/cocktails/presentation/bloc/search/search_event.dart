import 'package:equatable/equatable.dart';

/// Base class for all search events
abstract class SearchEvent extends Equatable {
  const SearchEvent();

  @override
  List<Object> get props => [];
}

/// Event triggered when the search query changes
///
/// This event is fired on every keystroke in the search field
/// The BLoC will debounce these events to avoid excessive API calls
class SearchQueryChanged extends SearchEvent {
  const SearchQueryChanged(this.query);

  /// The search query string entered by the user
  final String query;

  @override
  List<Object> get props => [query];
}

/// Event triggered when the search query is cleared
///
/// This event resets the search state to initial
class SearchQueryCleared extends SearchEvent {
  const SearchQueryCleared();
}
