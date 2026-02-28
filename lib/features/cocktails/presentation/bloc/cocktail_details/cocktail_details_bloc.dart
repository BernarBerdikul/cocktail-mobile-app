import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cocktail_viewer_app/core/utils/failure_mapper.dart';
import 'package:cocktail_viewer_app/features/cocktails/domain/usecases/get_cocktail_details.dart';
import 'cocktail_details_event.dart';
import 'cocktail_details_state.dart';

class CocktailDetailsBloc
    extends Bloc<CocktailDetailsEvent, CocktailDetailsState> {
  CocktailDetailsBloc({required this.getCocktailDetails})
      : super(const CocktailDetailsInitial()) {
    on<LoadCocktailDetails>(_onLoad);
  }

  final GetCocktailDetails getCocktailDetails;

  Future<void> _onLoad(
    LoadCocktailDetails event,
    Emitter<CocktailDetailsState> emit,
  ) async {
    emit(const CocktailDetailsLoading());

    final startTime = DateTime.now();
    final result = await getCocktailDetails(
      CocktailDetailsParams(id: event.cocktailId),
    );

    final elapsed = DateTime.now().difference(startTime);
    if (elapsed.inMilliseconds < 300) {
      await Future.delayed(
        Duration(milliseconds: 300 - elapsed.inMilliseconds),
      );
    }

    result.fold(
      (failure) => emit(CocktailDetailsError(mapFailureToMessage(failure))),
      (cocktail) => emit(CocktailDetailsLoaded(cocktail: cocktail)),
    );
  }
}
