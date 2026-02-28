import 'package:equatable/equatable.dart';
import 'package:cocktail_viewer_app/features/cocktails/domain/entities/cocktail.dart';

/// Base class for all search states
abstract class SearchState extends Equatable {
  const SearchState();

  @override
  List<Object> get props => [];
}

/// Initial state before any search is performed
///
/// This is the default state when the search page is opened
/// or when the search query is cleared
class SearchInitial extends SearchState {
  const SearchInitial();
}

/// State indicating that a search is in progress
///
/// Displayed while waiting for search results from the API
class SearchLoading extends SearchState {
  const SearchLoading();
}

/// State containing successful search results
///
/// Contains the list of cocktails matching the search query
class SearchLoaded extends SearchState {
  const SearchLoaded({required this.cocktails});

  /// List of cocktails matching the search query
  final List<Cocktail> cocktails;

  @override
  List<Object> get props => [cocktails];
}

/// State indicating that the search returned no results
///
/// Displayed when the API returns an empty list for the search query
class SearchEmpty extends SearchState {
  const SearchEmpty();
}

/// State indicating that an error occurred during search
///
/// Contains an error message to display to the user
class SearchError extends SearchState {
  const SearchError(this.message);

  /// User-friendly error message in Russian
  final String message;

  @override
  List<Object> get props => [message];
}
